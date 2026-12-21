import "server-only";
import { createHmac, randomInt, timingSafeEqual } from "node:crypto";
import { prisma } from "./db";
import { sendSms, smsProvider } from "./sms";

const CODE_TTL_MS = 5 * 60 * 1000;
const RESEND_AFTER_MS = 60 * 1000;
const MAX_PER_HOUR_PHONE = 5;
const MAX_PER_HOUR_IP = 20;
const MAX_ATTEMPTS = 5;

function hashCode(phone: string, code: string) {
  return createHmac("sha256", process.env.AUTH_SECRET || "dev").update(`${phone}:${code}`).digest("hex");
}

/**
 * Test mode: the login code is shown on screen instead of being sent by SMS.
 * On automatically while no SMS provider is configured (SMS_PROVIDER=console),
 * and switches off by itself once Taqnyat/Unifonic is set up.
 * OTP_DEV_SHOW_CODE=true forces it on, OTP_DEV_SHOW_CODE=false forces it off.
 */
export function otpDevMode() {
  const flag = process.env.OTP_DEV_SHOW_CODE;
  if (flag === "true") return true;
  if (flag === "false") return false;
  return smsProvider() === "console";
}

export type RequestOtpResult =
  | { ok: true; devCode?: string }
  | { ok: false; error: "wait" | "too_many" | "sms_failed" };

export async function requestOtp(phone: string, ip: string, locale: "ar" | "en"): Promise<RequestOtpResult> {
  const hourAgo = new Date(Date.now() - 3600_000);
  const [last, phoneCount, ipCount] = await Promise.all([
    prisma.otpCode.findFirst({ where: { phone }, orderBy: { createdAt: "desc" } }),
    prisma.otpCode.count({ where: { phone, createdAt: { gte: hourAgo } } }),
    prisma.otpCode.count({ where: { ip, createdAt: { gte: hourAgo } } }),
  ]);
  if (last && Date.now() - last.createdAt.getTime() < RESEND_AFTER_MS) return { ok: false, error: "wait" };
  if (phoneCount >= MAX_PER_HOUR_PHONE || ipCount >= MAX_PER_HOUR_IP) return { ok: false, error: "too_many" };

  const code = String(randomInt(0, 1_000_000)).padStart(6, "0");
  await prisma.otpCode.create({
    data: { phone, ip, codeHash: hashCode(phone, code), expiresAt: new Date(Date.now() + CODE_TTL_MS) },
  });
  const body =
    locale === "en"
      ? `Your Sweed verification code: ${code}`
      : `رمز التحقق لمتجر سويد: ${code}`;
  const sent = await sendSms(phone, body);
  if (!sent.ok) {
    console.error("[otp] sms failed", sent.error);
    return { ok: false, error: "sms_failed" };
  }
  return otpDevMode() ? { ok: true, devCode: code } : { ok: true };
}

export type VerifyOtpResult = { ok: true } | { ok: false; error: "invalid_code" | "expired" | "too_many" };

export async function verifyOtp(phone: string, code: string): Promise<VerifyOtpResult> {
  const otp = await prisma.otpCode.findFirst({
    where: { phone, consumedAt: null },
    orderBy: { createdAt: "desc" },
  });
  if (!otp) return { ok: false, error: "expired" };
  if (otp.expiresAt.getTime() < Date.now()) return { ok: false, error: "expired" };
  if (otp.attempts >= MAX_ATTEMPTS) return { ok: false, error: "too_many" };

  const expected = Buffer.from(otp.codeHash, "hex");
  const actual = Buffer.from(hashCode(phone, code.trim()), "hex");
  if (!timingSafeEqual(expected, actual)) {
    await prisma.otpCode.update({ where: { id: otp.id }, data: { attempts: { increment: 1 } } });
    return { ok: false, error: otp.attempts + 1 >= MAX_ATTEMPTS ? "too_many" : "invalid_code" };
  }
  // Atomic consume: only one request can use the code
  const consumed = await prisma.otpCode.updateMany({
    where: { id: otp.id, consumedAt: null },
    data: { consumedAt: new Date() },
  });
  if (consumed.count !== 1) return { ok: false, error: "expired" };
  return { ok: true };
}
