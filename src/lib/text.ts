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

/**
 * The searchable part of a description: its first line (part, model years, other names).
 * The rest is advice that mentions other parts ("check the discs too") and would pollute results.
 */
export function searchableDescription(value?: string | null): string {
  return (value ?? "").trim().split(/\r?\n/, 1)[0].slice(0, 600);
}

/** "2018 إلى 2022" / "2018-2022" -> "2018 2019 2020 2021 2022", so any model year finds the part. */
export function expandYearRanges(value: string): string {
  const years = new Set<number>();
  for (const m of value.matchAll(/\b((?:19|20)\d{2})\s*(?:-|–|إلى|الى|to)\s*((?:19|20)\d{2})\b/g)) {
    const [from, to] = [Number(m[1]), Number(m[2])];
    if (to >= from && to - from <= 40) for (let y = from; y <= to; y++) years.add(y);
  }
  return [...years].join(" ");
}

export function buildSearchText(p: {
  oemNumber: string;
  supplierSku?: string | null;
  nameAr: string;
  nameEn?: string | null;
  brand?: string | null;
  descriptionAr?: string | null;
  descriptionEn?: string | null;
}): string {
  const extra = [searchableDescription(p.descriptionAr), searchableDescription(p.descriptionEn)];
  const parts = [
    normalizeOem(p.oemNumber),
    p.oemNumber,
    p.supplierSku ? normalizeOem(p.supplierSku) : "",
    p.nameAr,
    p.nameEn ?? "",
    p.brand ?? "",
    ...extra,
    expandYearRanges([p.nameAr, p.nameEn ?? "", ...extra].join(" | ")),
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

/** Like cleanString but keeps line breaks (at most one blank line in a row): used for descriptions. */
export function cleanMultiline(value: unknown): string {
  if (value === null || value === undefined) return "";
  return String(value)
    .replace(/\r\n?/g, "\n")
    .split("\n")
    .map((l) => l.replace(/[^\S\n]+/g, " ").trim())
    .join("\n")
    .replace(/\n{3,}/g, "\n\n")
    .trim();
}
