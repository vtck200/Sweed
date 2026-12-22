import { toWesternDigits } from "./text";

/**
 * Normalizes Saudi mobile numbers to 9665XXXXXXXX.
 * Accepts 05XXXXXXXX, 5XXXXXXXX, +9665XXXXXXXX, 009665XXXXXXXX, 9665XXXXXXXX.
 * Returns null when the number is not a valid Saudi mobile.
 */
export function normalizeSaudiMobile(input: string): string | null {
  let d = toWesternDigits(input).replace(/[^\d+]/g, "");
  if (d.startsWith("+")) d = d.slice(1);
  if (d.startsWith("00")) d = d.slice(2);
  if (d.startsWith("966")) d = d.slice(3);
  if (d.startsWith("0")) d = d.slice(1);
  if (!/^5\d{8}$/.test(d)) return null;
  return `966${d}`;
}

/** 966501234567 -> 0501234567 */
export function displayPhone(normalized: string): string {
  return normalized.startsWith("966") ? `0${normalized.slice(3)}` : normalized;
}

/** WhatsApp chat link for a Saudi mobile, or null when the number isn't one. */
export function whatsappLink(phone: string, message?: string): string | null {
  const n = normalizeSaudiMobile(phone);
  if (!n) return null;
  return `https://wa.me/${n}${message ? `?text=${encodeURIComponent(message)}` : ""}`;
}
