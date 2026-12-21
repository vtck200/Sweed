// Text helpers shared by search, import and product forms.

/** Part numbers: keep only letters/digits, uppercase. "04152-YZZA1" -> "04152YZZA1" */
export function normalizeOem(value: string): string {
  return toWesternDigits(value).toUpperCase().replace(/[^A-Z0-9]/g, "");
}

/** Arabic-Indic and Persian digits to 0-9. */
export function toWesternDigits(value: string): string {
  return value
    .replace(/[\u0660-\u0669]/g, (d) => String(d.charCodeAt(0) - 0x0660))
    .replace(/[\u06f0-\u06f9]/g, (d) => String(d.charCodeAt(0) - 0x06f0));
}

/** Folds Arabic letter variants and diacritics so "فلتر زيت" matches "فِلتَر الزيت"-style input. */
export function normalizeArabic(value: string): string {
  return toWesternDigits(value)
    .replace(/[\u064B-\u065F\u0670\u0640]/g, "") // harakat + tatweel
    .replace(/[أإآٱ]/g, "ا")
    .replace(/ة/g, "ه")
    .replace(/ى/g, "ي")
    .replace(/ؤ/g, "و")
    .replace(/ئ/g, "ي");
}

/** Lowercased, folded, single-spaced text used for ILIKE/trigram search. */
export function normalizeSearch(value: string): string {
  return normalizeArabic(value).toLowerCase().replace(/\s+/g, " ").trim();
}

export function buildSearchText(p: {
  oemNumber: string;
  supplierSku?: string | null;
  nameAr: string;
  nameEn?: string | null;
  brand?: string | null;
  extra?: string | null; // descriptions: fitment years etc.
}): string {
  const parts = [
    normalizeOem(p.oemNumber),
    p.oemNumber,
    p.supplierSku ? normalizeOem(p.supplierSku) : "",
    p.nameAr,
    p.nameEn ?? "",
    p.brand ?? "",
    (p.extra ?? "").slice(0, 600),
  ];
  return normalizeSearch(parts.filter(Boolean).join(" "));
}

export function slugify(value: string): string {
  const s = normalizeArabic(value)
    .toLowerCase()
    .trim()
    .replace(/[^\p{L}\p{N}]+/gu, "-")
    .replace(/^-+|-+$/g, "");
  return s || "item";
}

export function cleanString(value: unknown): string {
  if (value === null || value === undefined) return "";
  return String(value).replace(/\s+/g, " ").trim();
}
