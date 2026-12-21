import { normalizeSaudiMobile } from "@/lib/phone";
import { requestOtp } from "@/lib/otp";
import { clientIp, sameOrigin } from "@/lib/rate-limit";

export async function POST(req: Request) {
  if (!(await sameOrigin(req))) return Response.json({ ok: false, error: "generic" }, { status: 403 });
  const body = await req.json().catch(() => null);
  const phone = normalizeSaudiMobile(String(body?.phone || ""));
  if (!phone) return Response.json({ ok: false, error: "invalid_phone" }, { status: 400 });
  const locale = body?.locale === "en" ? "en" : "ar";
  const res = await requestOtp(phone, await clientIp(), locale);
  return Response.json(res, { status: res.ok ? 200 : 429 });
}
