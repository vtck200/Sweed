import { prisma } from "@/lib/db";
import { normalizeSaudiMobile } from "@/lib/phone";
import { verifyOtp } from "@/lib/otp";
import { clientIp, hitLimit, sameOrigin } from "@/lib/rate-limit";
import { setCustomerSession } from "@/lib/session";

export async function POST(req: Request) {
  if (!(await sameOrigin(req))) return Response.json({ ok: false, error: "generic" }, { status: 403 });
  const body = await req.json().catch(() => null);
  const phone = normalizeSaudiMobile(String(body?.phone || ""));
  const code = String(body?.code || "").replace(/\D/g, "");
  if (!phone) return Response.json({ ok: false, error: "invalid_phone" }, { status: 400 });
  if (code.length !== 6) return Response.json({ ok: false, error: "invalid_code" }, { status: 400 });
  if (await hitLimit(`otp-verify:${await clientIp()}`, 30, 60 * 60 * 1000)) {
    return Response.json({ ok: false, error: "too_many" }, { status: 429 });
  }
  const res = await verifyOtp(phone, code);
  if (!res.ok) return Response.json(res, { status: 400 });
  const customer = await prisma.customer.upsert({ where: { phone }, create: { phone }, update: {} });
  await setCustomerSession(customer.id);
  return Response.json({ ok: true });
}
