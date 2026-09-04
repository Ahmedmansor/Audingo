import "jsr:@supabase/functions-js/edge-runtime.d.ts";
import { createClient } from "jsr:@supabase/supabase-js@2";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type, X-Client-Info",
  "Access-Control-Allow-Methods": "POST, GET, OPTIONS, PUT, DELETE",
};


interface SendOtpRequest {
  email: string;
  user_id?: string;
  type?: "signup" | "recovery" | "verification";
}

Deno.serve(async (req: Request) => {
  // 1. Handle CORS preflight
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  try {
    const supabaseUrl = Deno.env.get("SUPABASE_URL") ?? "";
    const supabaseServiceRoleKey =
      Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "";
    const brevoApiKey =
      Deno.env.get("Alaudingo_Brevo_Email_Auth_Api") ??
      Deno.env.get("Alaudingo_Brevo_Email") ??
      Deno.env.get("BREVO_API_KEY") ??
      "";


    const senderEmail =
      Deno.env.get("BREVO_SENDER_EMAIL") ?? "ahmedmansour70000@gmail.com";
    const senderName = Deno.env.get("BREVO_SENDER_NAME") ?? "Audingo";

    if (!brevoApiKey) {
      throw new Error(
        "Brevo API key is not configured. Please set Alaudingo_Brevo_Email_Auth_Api in Supabase secrets."
      );
    }

    const supabase = createClient(supabaseUrl, supabaseServiceRoleKey);

    // 2. Parse request payload
    const body: SendOtpRequest = await req.json();
    const email = body.email?.trim().toLowerCase();
    const userId = body.user_id;
    const type = body.type ?? "verification";

    if (!email || !email.includes("@")) {
      return new Response(
        JSON.stringify({ error: "A valid email address is required" }),
        {
          status: 400,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        }
      );
    }

    // 3. Rate limiting check (cooldown: 60 seconds)
    const { data: recentCodes } = await supabase
      .from("otp_codes")
      .select("created_at")
      .eq("email", email)
      .order("created_at", { ascending: false })
      .limit(1);

    if (recentCodes && recentCodes.length > 0) {
      const lastCreated = new Date(recentCodes[0].created_at).getTime();
      const now = Date.now();
      const diffSeconds = (now - lastCreated) / 1000;

      if (diffSeconds < 60) {
        const waitSeconds = Math.ceil(60 - diffSeconds);
        return new Response(
          JSON.stringify({
            error: `Please wait ${waitSeconds} seconds before requesting a new code.`,
            wait_seconds: waitSeconds,
          }),
          {
            status: 429,
            headers: { ...corsHeaders, "Content-Type": "application/json" },
          }
        );
      }
    }

    // 4. Resolve user_id if not explicitly provided
    let finalUserId = userId;
    if (!finalUserId) {
      try {
        const { data: usersData } = await supabase.auth.admin.listUsers();
        const matched = usersData?.users?.find(
          (u) => u.email?.toLowerCase() === email
        );
        if (matched) {
          finalUserId = matched.id;
        }
      } catch (err) {
        console.warn("Could not find user in auth.users:", err);
      }
    }

    // 5. Generate secure 6-digit code
    const otpCode = Math.floor(100000 + Math.random() * 900000).toString();
    const expiresAt = new Date(Date.now() + 15 * 60 * 1000).toISOString(); // 15 minutes

    // 6. Upsert single record in otp_codes (1 row per email)
    const { data: otpRecord, error: dbError } = await supabase
      .from("otp_codes")
      .upsert(
        {
          email,
          user_id: finalUserId ?? null,
          code: otpCode,
          attempts: 0,
          max_attempts: 5,
          expires_at: expiresAt,
          expired: false,
          verified: false,
          created_at: new Date().toISOString(),
        },
        { onConflict: "email" }
      )
      .select("id")
      .single();

    if (dbError) {
      console.error("Database upsert error:", dbError);
      throw new Error(`Failed to store OTP code: ${dbError.message}`);
    }


    // 7. Render Premium HTML Email
    const htmlEmailContent = `
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Your Audingo Verification Code</title>
</head>
<body style="margin: 0; padding: 0; background-color: #19120a; font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif; color: #efe0d2;">
  <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="background-color: #19120a; padding: 40px 10px;">
    <tr>
      <td align="center">
        <table role="presentation" width="100%" style="max-width: 520px; background-color: #221a12; border-radius: 16px; border: 1px solid #3c332a; overflow: hidden; box-shadow: 0 10px 30px rgba(0,0,0,0.5);">
          <!-- Header -->
          <tr>
            <td style="padding: 36px 30px 20px 30px; text-align: center; background: linear-gradient(180deg, #2a1e14 0%, #221a12 100%);">
              <div style="display: inline-block; width: 64px; height: 64px; line-height: 64px; border-radius: 50%; background-color: rgba(255, 139, 0, 0.15); border: 2px solid rgba(255, 139, 0, 0.4); text-align: center; margin-bottom: 12px;">
                <span style="font-size: 32px;">🎧</span>
              </div>
              <h1 style="margin: 0; color: #ffcd94; font-size: 26px; font-weight: 800; letter-spacing: -0.5px;">Audingo</h1>
              <p style="margin: 6px 0 0 0; color: #878787; font-size: 14px;">Your premier English audio learning experience</p>
            </td>
          </tr>
          <!-- Body -->
          <tr>
            <td style="padding: 24px 32px 32px 32px;">
              <h2 style="margin: 0 0 12px 0; color: #ffffff; font-size: 20px; font-weight: 700; text-align: center;">Verification Code</h2>
              <p style="margin: 0 0 24px 0; color: #d8c3ae; font-size: 14px; line-height: 1.5; text-align: center;">
                Use the following 6-digit code to complete your verification. This code is valid for <strong>15 minutes</strong>.
              </p>
              
              <!-- OTP Box -->
              <div style="background-color: #19120a; border: 2px dashed #ff8b00; border-radius: 12px; padding: 18px 24px; text-align: center; margin: 0 auto 24px auto; max-width: 280px;">
                <span style="font-family: 'Courier New', Courier, monospace; font-size: 36px; font-weight: 800; letter-spacing: 8px; color: #ffa726;">${otpCode}</span>
              </div>

              <!-- Security Notice -->
              <div style="background-color: rgba(255, 139, 0, 0.08); border-left: 3px solid #ff8b00; padding: 12px 16px; border-radius: 6px; margin-bottom: 24px;">
                <p style="margin: 0; color: #d8c3ae; font-size: 12px; line-height: 1.4;">
                  ⚠️ <strong>Security Tip:</strong> Never share this code with anyone. Audingo will never ask you for your verification code.
                </p>
              </div>

              <p style="margin: 0; color: #878787; font-size: 12px; text-align: center;">
                If you did not request this verification code, please ignore this email.
              </p>
            </td>
          </tr>
          <!-- Footer -->
          <tr>
            <td style="padding: 20px 32px; background-color: #1a140e; border-top: 1px solid #312820; text-align: center;">
              <p style="margin: 0; color: #6a6a6a; font-size: 11px;">
                © 2026 Audingo App. All rights reserved.
              </p>
            </td>
          </tr>
        </table>
      </td>
    </tr>
  </table>
</body>
</html>
`;

    // 8. Send transactional email via Brevo REST API
    const brevoResponse = await fetch("https://api.brevo.com/v3/smtp/email", {
      method: "POST",
      headers: {
        "api-key": brevoApiKey,
        "Content-Type": "application/json",
        accept: "application/json",
      },
      body: JSON.stringify({
        sender: {
          name: senderName,
          email: senderEmail,
        },
        to: [
          {
            email: email,
          },
        ],
        subject: `Your Audingo Verification Code: ${otpCode}`,
        htmlContent: htmlEmailContent,
      }),
    });

    const brevoResponseBody = await brevoResponse.json().catch(() => ({}));

    // 9. Log response
    await supabase.from("email_logs").insert({
      user_id: finalUserId ?? null,
      email: email,
      email_type: type,
      status: brevoResponse.ok ? "sent" : "failed",
      error_message: brevoResponse.ok
        ? null
        : JSON.stringify(brevoResponseBody),
      resend_attempt: 1,
      resend_max: 3,
    });

    await supabase.from("resend_logs").insert({
      user_id: finalUserId ?? null,
      email: email,
      otp_id: otpRecord?.id ?? null,
      response_status: brevoResponse.status,
      response_body: brevoResponseBody,
      retry_attempt: 1,
      success: brevoResponse.ok,
    });


    if (!brevoResponse.ok) {
      console.error("Brevo API error:", brevoResponseBody);
      return new Response(
        JSON.stringify({
          error: "Failed to send email via Brevo. Please verify Brevo configuration.",
          details: brevoResponseBody,
        }),
        {
          status: brevoResponse.status,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        }
      );
    }

    return new Response(
      JSON.stringify({
        status: "success",
        message: "Verification code sent to your email",
        remaining_seconds: 900,
        email: email,
      }),
      {
        status: 200,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      }
    );
  } catch (error) {
    console.error("send-otp unhandled error:", error);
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
