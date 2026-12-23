import type { Locale } from "./i18n";

export function formatSar(amount: number | string | { toString(): string }, locale: Locale): string {
  const n = typeof amount === "number" ? amount : Number(amount.toString());
  const formatted = new Intl.NumberFormat(locale === "ar" ? "ar-SA-u-nu-latn" : "en-SA", {
    minimumFractionDigits: Number.isInteger(n) ? 0 : 2,
    maximumFractionDigits: 2,
  }).format(n);
  return locale === "ar" ? `${formatted} ر.س` : `SAR ${formatted}`;
}

export function formatDate(d: Date, locale: Locale, withTime = false): string {
  return new Intl.DateTimeFormat(locale === "ar" ? "ar-SA-u-ca-gregory-nu-latn" : "en-GB", {
    dateStyle: "medium",
    ...(withTime ? { timeStyle: "short" } : {}),
    timeZone: "Asia/Riyadh",
  }).format(d);
}

export const orderCode = (n: number) => `SW-${n}`;

/** "SW-1005" / "1005" -> 1005 */
export function parseOrderCode(code: string): number | null {
  const m = code.trim().toUpperCase().match(/^(?:SW-?)?(\d{1,9})$/);
  return m ? Number(m[1]) : null;
}

/** Request-time clock for server components (kept out of render for lint purity). */
export function msSince(d: Date): number {
  return Date.now() - d.getTime();
}

export function daysAgo(days: number): Date {
  return new Date(Date.now() - days * 86400000);
}

export function requestTime(): Date {
  return new Date();
}
