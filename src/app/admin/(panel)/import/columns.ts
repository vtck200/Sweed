import { normalizeArabic } from "@/lib/text";

export const FIELDS = [
  { key: "oemNumber", label: "رقم القطعة (OEM)", required: true },
  { key: "nameAr", label: "اسم القطعة بالعربي", required: false },
  { key: "nameEn", label: "اسم القطعة بالإنجليزي", required: false },
  { key: "cost", label: "سعر التكلفة", required: false },
  { key: "sellPrice", label: "سعر البيع (اختياري)", required: false },
  { key: "brand", label: "الماركة", required: false },
  { key: "category", label: "القسم", required: false },
  { key: "fits", label: "السيارات المناسبة (هوندا أكورد 2018-2022)", required: false },
  { key: "carMake", label: "شركة السيارة", required: false },
  { key: "carModel", label: "موديل السيارة", required: false },
  { key: "carYears", label: "سنة الصنع", required: false },
  { key: "stock", label: "الكمية / المخزون", required: false },
  { key: "supplierSku", label: "كود المورد (SKU)", required: false },
  { key: "imageUrl", label: "رابط الصورة", required: false },
  { key: "descriptionAr", label: "الوصف بالعربي", required: false },
  { key: "descriptionEn", label: "الوصف بالإنجليزي", required: false },
] as const;

export type FieldKey = (typeof FIELDS)[number]["key"];

const SYNONYMS: Record<FieldKey, string[]> = {
  oemNumber: ["oem", "oem no", "oem number", "part number", "part no", "partno", "part #", "pn", "p/n", "item number", "رقم القطعه", "رقم القطعة", "رقم الصنف", "الرقم الاصلي", "رقم القطعه الاصلي", "رقم"],
  supplierSku: ["sku", "code", "item code", "item no", "كود", "الكود", "رمز", "رمز الصنف", "كود المورد", "كود الصنف"],
  nameAr: ["الاسم", "اسم", "اسم القطعه", "اسم الصنف", "الصنف", "البيان", "الوصف عربي", "name ar", "arabic name", "name_ar"],
  nameEn: ["name", "name en", "english name", "part name", "item name", "item", "description", "desc", "name_en", "الاسم بالانجليزي", "الاسم انجليزي"],
  brand: ["brand", "make", "manufacturer", "maker", "الماركه", "الماركة", "الشركه", "الشركة", "الصانع", "المصنع", "بلد الصنع"],
  fits: ["السيارات المناسبه", "السيارات", "fits", "fitment", "fitments", "vehicles", "التوافق", "متوافق مع"],
  carMake: ["شركه السياره", "car make", "vehicle make", "car brand"],
  carModel: ["موديل السياره", "نوع المركبه", "نوع السياره", "المركبه", "السياره", "car model", "vehicle model", "model", "الموديل"],
  carYears: ["سنه الصنع", "سنه الموديل", "السنه", "السنوات", "year", "years", "model year"],
  category: ["category", "group", "type", "القسم", "الفئه", "التصنيف", "المجموعه", "النوع"],
  cost: ["cost", "price", "unit price", "net price", "wholesale", "dealer price", "سعر", "السعر", "التكلفه", "سعر التكلفه", "سعر الجمله", "سعر الوحده"],
  sellPrice: ["سعر البيع", "selling price", "sell price", "retail price", "retail", "سعر المستهلك", "سعر التجزئه"],
  stock: ["stock", "qty", "quantity", "available", "on hand", "الكميه", "المخزون", "الرصيد", "المتوفر"],
  imageUrl: ["image", "image url", "img", "photo", "picture", "صوره", "الصوره", "رابط الصوره"],
  descriptionAr: ["الوصف", "وصف", "description ar", "التفاصيل"],
  descriptionEn: ["description en", "details", "long description"],
};

const norm = (s: string) => normalizeArabic(String(s)).toLowerCase().replace(/[_\-.:]+/g, " ").replace(/\s+/g, " ").trim();

export function autoMap(headers: string[], sample: unknown[][]): Partial<Record<FieldKey, number>> {
  const nh = headers.map(norm);
  const map: Partial<Record<FieldKey, number>> = {};
  const used = new Set<number>();
  // Pass 1: exact matches, pass 2: "contains" matches.
  for (const pass of [0, 1]) {
    for (const f of FIELDS) {
      if (map[f.key] !== undefined) continue;
      const syns = SYNONYMS[f.key].map(norm);
      const idx = nh.findIndex(
        (h, i) => !used.has(i) && h && syns.some((s) => (pass === 0 ? h === s : h.includes(s) && s.length >= 3)),
      );
      if (idx >= 0) {
        map[f.key] = idx;
        used.add(idx);
      }
    }
  }
  // A "name" column full of Arabic text is the Arabic name.
  const isArabic = (col: number) =>
    sample.filter((r) => /[\u0600-\u06FF]/.test(String(r[col] ?? ""))).length > sample.length / 2;
  if (map.nameAr === undefined && map.nameEn !== undefined && isArabic(map.nameEn)) {
    map.nameAr = map.nameEn;
    delete map.nameEn;
  }
  return map;
}

export const TEMPLATE_HEADERS = ["رقم القطعة", "اسم القطعة", "الاسم بالانجليزي", "الماركة", "القسم", "سعر التكلفة", "الكمية", "كود المورد", "رابط الصورة", "الوصف", "السيارات المناسبة"];
export const TEMPLATE_ROWS = [
  ["04152-YZZA1", "فلتر زيت تويوتا", "Toyota Oil Filter", "TOYOTA", "فلاتر", "18.50", "40", "TY-04152", "", "فلتر زيت أصلي لمحركات تويوتا 2.0-3.5", "تويوتا كامري 2007-2011; تويوتا راف فور 2006-2012"],
  ["04465-0K240", "فحمات فرامل أمامية هايلكس", "Front Brake Pads Hilux", "TOYOTA", "فرامل", "145", "12", "TY-04465", "", "", "تويوتا هايلكس 2005-2015"],
];
