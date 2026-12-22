// Pure row cleaning for imports (no database access; unit-tested).
import { parseFitments, type Fitment } from "./vehicles";
import { buildSearchText, cleanMultiline, cleanString, normalizeOem, toWesternDigits } from "./text";

/** Row after the admin mapped the file's columns (done in the browser). */
export type MappedRow = {
  row: number; // row number in the file, for error messages
  supplierSku?: unknown;
  oemNumber?: unknown;
  nameAr?: unknown;
  nameEn?: unknown;
  brand?: unknown;
  category?: unknown;
  cost?: unknown;
  sellPrice?: unknown; // optional fixed selling price (VAT inclusive)
  stock?: unknown;
  descriptionAr?: unknown;
  descriptionEn?: unknown;
  imageUrl?: unknown;
  fits?: unknown; // "هوندا أكورد 2018-2022", several separated by ; or new lines
  carMake?: unknown;
  carModel?: unknown;
  carYears?: unknown;
};

export type CleanRow = {
  supplierSku: string;
  oemNumber: string;
  oemNormalized: string;
  nameAr: string;
  nameEn: string | null;
  brand: string | null;
  category: string | null;
  cost: number;
  sellPrice: number | null;
  stock: number | null;
  descriptionAr: string | null;
  descriptionEn: string | null;
  imageUrl: string | null;
  searchText: string;
  fitments: Fitment[] | null; // null: the file says nothing about cars, keep what is stored
  unknownCars: string[];
};

export type RowError = { row: number; message: string };

export function parseNumber(v: unknown): number | null {
  if (v === null || v === undefined || v === "") return null;
  if (typeof v === "number") return Number.isFinite(v) ? v : null;
  let s = toWesternDigits(String(v)).replace(/[٬،\s]|SAR|ر\.?س|ريال/gi, "").replace("٫", ".");
  // "1,234.50" -> "1234.50"; "1.234,50" -> "1234.50"
  if (/^\d{1,3}(\.\d{3})+,\d+$/.test(s)) s = s.replace(/\./g, "").replace(",", ".");
  else s = s.replace(/,/g, "");
  const n = Number(s);
  return Number.isFinite(n) ? n : null;
}

export function cleanRow(r: MappedRow): { ok: true; row: CleanRow } | { ok: false; error: RowError } {
  const oemNumber = cleanString(r.oemNumber).slice(0, 80);
  const nameArRaw = cleanString(r.nameAr).slice(0, 300);
  const nameEn = cleanString(r.nameEn).slice(0, 300) || null;
  const nameAr = nameArRaw || nameEn || "";
  // An empty cost is allowed: the part is added hidden until it gets a price.
  const cost = cleanString(r.cost) === "" ? 0 : parseNumber(r.cost);
  const oemNormalized = normalizeOem(oemNumber);

  if (!oemNormalized) return { ok: false, error: { row: r.row, message: "رقم القطعة فاضي" } };
  if (!nameAr) return { ok: false, error: { row: r.row, message: "اسم القطعة فاضي" } };
  if (cost === null || cost < 0 || (cost === 0 && cleanString(r.cost) !== "")) return { ok: false, error: { row: r.row, message: "سعر التكلفة غير صالح" } };
  if (cost > 10_000_000) return { ok: false, error: { row: r.row, message: "سعر التكلفة كبير جداً" } };

  const stockNum = parseNumber(r.stock);
  const stock = stockNum === null ? null : Math.max(0, Math.floor(stockNum));
  const supplierSku = cleanString(r.supplierSku).slice(0, 120) || oemNumber;
  const brand = cleanString(r.brand).slice(0, 80) || null;
  const sell = parseNumber(r.sellPrice);
  if (sell !== null && (sell <= 0 || sell > 10_000_000)) return { ok: false, error: { row: r.row, message: "سعر البيع غير صالح" } };
  const descriptionAr = cleanMultiline(r.descriptionAr).slice(0, 5000) || null;
  const descriptionEn = cleanMultiline(r.descriptionEn).slice(0, 5000) || null;
  const single = [r.carMake, r.carModel, r.carYears].map(cleanString).filter(Boolean).join(" ");
  const fitsRaw = [cleanMultiline(r.fits), cleanString(r.carModel) ? single : ""].filter(Boolean).join("\n").slice(0, 5000);
  const cars = fitsRaw ? parseFitments(fitsRaw) : null;
  const imageRaw = cleanString(r.imageUrl);
  const imageUrl = /^https?:\/\/\S+$/i.test(imageRaw) ? imageRaw.slice(0, 1000) : null;

  return {
    ok: true,
    row: {
      supplierSku,
      oemNumber,
      oemNormalized,
      nameAr,
      nameEn,
      brand,
      category: cleanString(r.category).slice(0, 80) || null,
      cost: Math.round(cost * 100) / 100,
      sellPrice: sell === null ? null : Math.round(sell * 100) / 100,
      stock,
      descriptionAr,
      descriptionEn,
      imageUrl,
      fitments: cars && cars.fitments.length ? cars.fitments : null,
      unknownCars: cars?.unknown ?? [],
      searchText: buildSearchText({
        oemNumber,
        supplierSku,
        nameAr,
        nameEn,
        brand,
        descriptionAr,
        descriptionEn,
      }),
    },
  };
}

