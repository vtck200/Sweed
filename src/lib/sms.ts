import "server-only";

// SMS providers. Choose with SMS_PROVIDER = taqnyat | unifonic | console.
// "console" only logs the message (for local development / testing).

export type SmsResult = { ok: true } | { ok: false; error: string };

export function smsProvider(): "taqnyat" | "unifonic" | "console" {
  const p = (process.env.SMS_PROVIDER || "console").toLowerCase();
  return p === "taqnyat" || p === "unifonic" ? p : "console";
}

export async function sendSms(to: string, body: string): Promise<SmsResult> {
  const provider = smsProvider();
  try {
    if (provider === "taqnyat") {
      const res = await fetch("https://api.taqnyat.sa/v1/messages", {
        method: "POST",
        headers: {
          Authorization: `Bearer ${process.env.TAQNYAT_API_KEY}`,
          "Content-Type": "application/json",
        },
        body: JSON.stringify({ recipients: [to], body, sender: process.env.SMS_SENDER_NAME }),
        signal: AbortSignal.timeout(10000),
      });
      if (!res.ok) return { ok: false, error: `taqnyat ${res.status}: ${await res.text()}` };
      return { ok: true };
    }
    if (provider === "unifonic") {
      const form = new URLSearchParams({
        AppSid: process.env.UNIFONIC_APP_SID || "",
        SenderID: process.env.SMS_SENDER_NAME || "",
        Body: body,
        Recipient: to,
      });
      const res = await fetch("https://el.cloud.unifonic.com/rest/SMS/messages", {
        method: "POST",
        headers: { "Content-Type": "application/x-www-form-urlencoded" },
        body: form,
        signal: AbortSignal.timeout(10000),
      });
      const json = (await res.json().catch(() => null)) as { success?: boolean | string } | null;
      if (!res.ok || !json || String(json.success) !== "true") {
        return { ok: false, error: `unifonic ${res.status}: ${JSON.stringify(json)}` };
      }
      return { ok: true };
    }
    console.info(`[sms:console] to=${to} body=${body}`);
    return { ok: true };
  } catch (e) {
    return { ok: false, error: e instanceof Error ? e.message : String(e) };
  }
}
