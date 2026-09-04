import "jsr:@supabase/functions-js/edge-runtime.d.ts";
import { createClient } from "jsr:@supabase/supabase-js@2";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type, X-Client-Info",
  "Access-Control-Allow-Methods": "POST, GET, OPTIONS, PUT, DELETE",
};


interface VerifyOtpRequest {
  email: string;
  code: string;
  type?: "signup" | "recovery" | "verification";
}

Deno.serve(async (req: Request) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  try {
    const supabaseUrl = Deno.env.get("SUPABASE_URL") ?? "";
    const supabaseServiceRoleKey =
      Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "";
    const supabase = createClient(supabaseUrl, supabaseServiceRoleKey);

    const body: VerifyOtpRequest = await req.json();
    const email = body.email?.trim().toLowerCase();
    const code = body.code?.trim();
    const type = body.type ?? "verification";

    if (!email || !code || code.length !== 6) {
      return new Response(
        JSON.stringify({
          error: "A valid email and 6-digit code are required",
        }),
        {
          status: 400,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        }
      );
    }

    // 1. Fetch latest active OTP code
    const { data: records, error } = await supabase
      .from("otp_codes")
      .select("*")
      .eq("email", email)
      .eq("verified", false)
      .eq("expired", false)
      .order("created_at", { ascending: false })
      .limit(1);

    if (error) {
      throw error;
    }

    if (!records || records.length === 0) {
      return new Response(
        JSON.stringify({
          valid: false,
          error: "No active verification code found. Please request a new code.",
          status: "expired",
        }),
        {
          status: 400,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        }
      );
    }

    const record = records[0];
    const now = new Date();
    const expiresAt = new Date(record.expires_at);

    // Resolve target user id if not in record
    let targetUserId = record.user_id;
    if (!targetUserId) {
      try {
        const { data: usersData } = await supabase.auth.admin.listUsers();
        const matched = usersData?.users?.find(
          (u) => u.email?.toLowerCase() === email.toLowerCase()
        );
        if (matched) {
          targetUserId = matched.id;
        }
      } catch (err) {
        console.warn("Could not find user in auth.users:", err);
      }
    }

    // 2. Check expiration
    if (expiresAt <= now) {
      await supabase
        .from("otp_codes")
        .update({ expired: true })
        .eq("id", record.id);

      return new Response(
        JSON.stringify({
          valid: false,
          error: "Verification code has expired. Please request a new code.",
          status: "expired",
        }),
        {
          status: 400,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        }
      );
    }

    // 3. Check attempts count
    const currentAttempts = (record.attempts ?? 0) + 1;
    const maxAttempts = record.max_attempts ?? 5;

    if (record.code !== code) {
      const isExhausted = currentAttempts >= maxAttempts;
      await supabase
        .from("otp_codes")
        .update({
          attempts: currentAttempts,
          expired: isExhausted,
        })
        .eq("id", record.id);

      await supabase.from("verification_logs").insert({
        user_id: targetUserId ?? null,
        action: `verify_${type}`,
        status: "failed",
        details: {
          email,
          attempt: currentAttempts,
          max_attempts: maxAttempts,
          reason: isExhausted ? "max_attempts_exceeded" : "wrong_code",
        },
      });

      return new Response(
        JSON.stringify({
          valid: false,
          error: isExhausted
            ? "Maximum attempts exceeded. Please request a new code."
            : `Incorrect verification code. ${maxAttempts - currentAttempts} attempts remaining.`,
          attempts_left: Math.max(0, maxAttempts - currentAttempts),
          status: isExhausted ? "max_attempts_exceeded" : "invalid_code",
        }),
        {
          status: 400,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        }
      );
    }

    // 4. Code is correct! Mark as verified
    await supabase
      .from("otp_codes")
      .update({
        verified: true,
        attempts: currentAttempts,
      })
      .eq("id", record.id);

    // Update user in auth.users
    try {
      if (targetUserId) {
        await supabase.auth.admin.updateUserById(targetUserId, {
          email_confirm: true,
          user_metadata: { is_email_verified: true, email_verified: true },
        });
      }
    } catch (adminErr) {
      console.error("Error updating user auth status:", adminErr);
    }

    // 5. Log audit trail
    await supabase.from("verification_logs").insert({
      user_id: targetUserId ?? null,
      action: `verify_${type}`,
      status: "success",
      details: { email, verified_at: now.toISOString() },
    });


    return new Response(
      JSON.stringify({
        valid: true,
        status: "verified",
        message: "Email verified successfully",
      }),
      {
        status: 200,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      }
    );
  } catch (error) {
    console.error("verify-otp error:", error);
    return new Response(
      JSON.stringify({
        error: error instanceof Error ? error.message : "Internal server error",
      }),
      {
        status: 500,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      }
    );
  }
});
