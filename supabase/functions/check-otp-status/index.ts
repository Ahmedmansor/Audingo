import "jsr:@supabase/functions-js/edge-runtime.d.ts";
import { createClient } from "jsr:@supabase/supabase-js@2";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type, X-Client-Info",
  "Access-Control-Allow-Methods": "POST, GET, OPTIONS, PUT, DELETE",
};


interface CheckOtpStatusRequest {
  email: string;
  user_id?: string;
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

    const body: CheckOtpStatusRequest = await req.json();
    const email = body.email?.trim().toLowerCase();
    const userId = body.user_id;

    if (!email) {
      return new Response(
        JSON.stringify({ error: "Email is required" }),
        {
          status: 400,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        }
      );
    }

    // 1. Fetch latest OTP code for this email
    const { data: records, error } = await supabase
      .from("otp_codes")
      .select("*")
      .eq("email", email)
      .order("created_at", { ascending: false })
      .limit(1);

    if (error) {
      throw error;
    }

    const now = new Date();
    let isCodeActive = false;
    let remainingSeconds = 0;
    let cooldownSeconds = 0;
    let isVerified = false;


    if (records && records.length > 0) {
      const record = records[0];
      isVerified = record.verified === true;
      const expiresAt = new Date(record.expires_at);
      const isExpired = expiresAt <= now || record.expired;
      const isExhausted = (record.attempts ?? 0) >= (record.max_attempts ?? 5);

      const created = new Date(record.created_at).getTime();
      const diffSeconds = (now.getTime() - created) / 1000;
      cooldownSeconds = Math.max(0, Math.ceil(60 - diffSeconds));

      if (!isExpired && !isExhausted && !isVerified) {
        isCodeActive = true;
        remainingSeconds = Math.max(
          0,
          Math.floor((expiresAt.getTime() - now.getTime()) / 1000)
        );
      }
    }

    if (isCodeActive) {
      return new Response(
        JSON.stringify({
          status: "ready_to_verify",
          is_active: true,
          is_verified: isVerified,
          remaining_seconds: remainingSeconds,
          cooldown_seconds: cooldownSeconds,
          attempts: records[0].attempts ?? 0,
          max_attempts: records[0].max_attempts ?? 5,
        }),
        {
          status: 200,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        }
      );
    } else {
      return new Response(
        JSON.stringify({
          status: isVerified ? "already_verified" : "expired",
          is_active: false,
          is_verified: isVerified,
          remaining_seconds: 0,
          cooldown_seconds: cooldownSeconds,
        }),
        {
          status: 200,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        }
      );
    }

  } catch (error) {

    console.error("check-otp-status error:", error);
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
