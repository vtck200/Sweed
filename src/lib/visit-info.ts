/** Pure helpers for visits: no database, so they can be tested and used anywhere. */

/** A visit is over after this long without activity. */
export const VISIT_GAP_MS = 30 * 60000;
export const DAY_MS = 86400000;
const RIYADH_MS = 3 * 3600000; // Saudi Arabia has no daylight saving time

/** Midnight in Riyadh, `back` days before the day of `now`. */
export function riyadhDayStart(now: Date, back = 0): Date {
  const day = Math.floor((now.getTime() + RIYADH_MS) / DAY_MS) - back;
  return new Date(day * DAY_MS - RIYADH_MS);
}

/** Start of the Saudi week (Sunday), `back` weeks before the week of `now`. */
export function riyadhWeekStart(now: Date, back = 0): Date {
  const weekday = new Date(now.getTime() + RIYADH_MS).getUTCDay();
  return riyadhDayStart(now, weekday + back * 7);
}

const SOURCES: [key: string, label: string, match: RegExp][] = [
  ["google", "قوقل", /(^|\.)google\./],
  ["snapchat", "سناب شات", /snapchat|^snap$/],
  ["tiktok", "تيك توك", /tiktok/],
  ["instagram", "انستقرام", /instagram|^ig$/],
  ["x", "إكس (تويتر)", /twitter|(^|\.)x\.com$|^x$|^t\.co$/],
  ["whatsapp", "واتساب", /whatsapp|^wa\.me$/],
  ["facebook", "فيسبوك", /facebook|^fb$/],
  ["youtube", "يوتيوب", /youtube|^youtu\.be$/],
  ["haraj", "حراج", /haraj/],
];

/** Where a visit came from: utm_source first, then the referring site. "direct" when unknown. */
export function visitSource(referrer: string, utm: string, ownHost: string): string {
  let host = "";
  try {
    // Android apps send android-app://com.google.android.googlequicksearchbox
    host = new URL(referrer).hostname.toLowerCase().replace(/^www\./, "");
  } catch {
    /* no referrer */
  }
  const own = ownHost.toLowerCase().replace(/^www\./, "").replace(/:\d+$/, "");
  if (host === own || /(^|\.)moyasar\.com$/.test(host)) host = "";
  const tag = utm.trim().toLowerCase();
  const name = /^[a-z0-9._-]{1,40}$/.test(tag) ? tag : host;
  if (!name) return "direct";
  const known = SOURCES.find(([key, , match]) => name === key || match.test(name) || (key === "google" && /^com\.google\./.test(name)));
  return known ? known[0] : name.slice(0, 80);
}

export function sourceLabel(source: string): string {
  if (source === "direct") return "دخول مباشر";
  return SOURCES.find(([key]) => key === source)?.[1] ?? source;
}

export const DEVICE_LABEL: Record<string, string> = { mobile: "جوال", tablet: "تابلت", desktop: "كمبيوتر" };

/** Store path without the language, or null when it is not a store page. */
export function storePath(path: unknown): string | null {
  if (typeof path !== "string") return null;
  const m = path.match(/^\/(?:ar|en)(\/[^?#]*)?$/);
  return m ? (m[1] || "/").slice(0, 200) : null;
}

export const productIdOf = (path: string) => path.match(/^\/p\/([A-Za-z0-9_-]{1,40})$/)?.[1] ?? null;

export function pageLabel(path: string): string {
  if (path === "/") return "الرئيسية";
  const first = path.split("/")[1];
  const labels: Record<string, string> = {
    p: "صفحة قطعة",
    search: "البحث",
    cars: "السيارات",
    cart: "السلة",
    login: "تسجيل الدخول",
    checkout: "الدفع",
    orders: "صفحة الطلب",
    account: "حسابي",
    policies: "السياسات",
  };
  return labels[first] ?? path;
}

export type Outcome = "live" | "ordered" | "cart" | "emptied" | "none";
export const OUTCOME_LABEL: Record<Outcome, string> = {
  ordered: "طلب",
  cart: "طلع والسلة فيها قطع",
  emptied: "حط بالسلة ثم شالها",
  none: "طلع بدون ما يحط بالسلة",
  live: "زيارة جارية",
};

export function outcomeOf(v: { orderedAt: Date | null; cartAt: Date | null; cartCount: number; lastAt: Date }, now: Date): Outcome {
  if (v.orderedAt) return "ordered";
  if (now.getTime() - v.lastAt.getTime() < VISIT_GAP_MS) return "live";
  if (v.cartCount > 0) return "cart";
  return v.cartAt ? "emptied" : "none";
}

export function durationLabel(ms: number): string {
  const min = Math.round(ms / 60000);
  if (min < 1) return "أقل من دقيقة";
  if (min === 1) return "دقيقة";
  if (min === 2) return "دقيقتين";
  return `${min} ${min <= 10 ? "دقايق" : "دقيقة"}`;
}
