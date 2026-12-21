import { ar, type Dict } from "./ar";
import { en } from "./en";

export const locales = ["ar", "en"] as const;
export type Locale = (typeof locales)[number];
export const defaultLocale: Locale = "ar";
export type { Dict };

export const isLocale = (v: string): v is Locale => (locales as readonly string[]).includes(v);
export const getDict = (locale: Locale): Dict => (locale === "en" ? en : ar);
export const dirOf = (locale: Locale) => (locale === "ar" ? "rtl" : "ltr");

/** "{n} parts" + {n: 3} -> "3 parts" */
export function t(template: string, vars: Record<string, string | number> = {}): string {
  return template.replace(/\{(\w+)\}/g, (_, k) => (k in vars ? String(vars[k]) : `{${k}}`));
}

/** Pick the localized field with Arabic fallback. */
export function pick(locale: Locale, ar: string, en?: string | null): string {
  return locale === "en" && en ? en : ar;
}
