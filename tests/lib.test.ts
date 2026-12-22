import { describe, expect, it } from "vitest";
import { buildSearchText, cleanMultiline, expandYearRanges, normalizeArabic, normalizeOem, normalizeSearch, slugify, toWesternDigits } from "@/lib/text";
import { computePrice, computeTotals, isAvailable, priceSqlExpression, toHalalas } from "@/lib/pricing";
import { displayPhone, normalizeSaudiMobile, whatsappLink } from "@/lib/phone";
import { orderCode, parseOrderCode } from "@/lib/format";
import { cleanRow, parseNumber } from "@/lib/import-rows";
import { autoMap } from "@/app/admin/(panel)/import/columns";

describe("text", () => {
  it("makes every model year in a range searchable", () => {
    expect(expandYearRanges("أكورد 2008 إلى 2010")).toBe("2008 2009 2010");
    expect(expandYearRanges("Accord 2018-2020")).toBe("2018 2019 2020");
    expect(expandYearRanges("45022-1998 part 2012-2008")).toBe("");
  });
  it("only indexes the first line of a description", () => {
    const st = buildSearchText({
      oemNumber: "45251-T2F-A51",
      nameAr: "هوب فرامل أمامي 2013 إلى 2022",
      descriptionAr: "هوب فرامل، ديسك\n\nيتغيّر مع الفحمات",
    });
    expect(st).toContain("ديسك");
    expect(st).toContain("2017");
    expect(st).not.toContain("فحمات");
  });
  it("keeps line breaks in descriptions", () => {
    expect(cleanMultiline(" سطر  أول \r\n\r\n\r\n• ثاني ")).toBe("سطر أول\n\n• ثاني");
  });
  it("builds WhatsApp links for Saudi mobiles only", () => {
    expect(whatsappLink("0501234567", "مرحبا")).toBe("https://wa.me/966501234567?text=%D9%85%D8%B1%D8%AD%D8%A8%D8%A7");
    expect(whatsappLink("0112345678")).toBeNull();
  });
  it("normalizes part numbers", () => {
    expect(normalizeOem("04152-YZZA1")).toBe("04152YZZA1");
    expect(normalizeOem(" 90915 yzzd4 ")).toBe("90915YZZD4");
    expect(normalizeOem("٠٤١٥٢-yzza1")).toBe("04152YZZA1");
  });
  it("folds Arabic variants", () => {
    expect(normalizeArabic("إطار أمامي")).toBe("اطار امامي");
    expect(normalizeArabic("فِلْتَر")).toBe("فلتر");
    expect(normalizeArabic("بطارية")).toBe("بطاريه");
    expect(toWesternDigits("١٢٣")).toBe("123");
  });
  it("builds search text that matches with and without dashes", () => {
    const s = buildSearchText({ oemNumber: "04152-YZZA1", nameAr: "فلتر زيت", nameEn: "Oil Filter", brand: "TOYOTA" });
    expect(s).toContain("04152yzza1");
    expect(s).toContain("04152-yzza1");
    expect(s).toContain(normalizeSearch("فلتر زيت"));
    expect(s).toContain("oil filter");
  });
  it("slugifies", () => {
    expect(slugify("Brake Pads")).toBe("brake-pads");
    expect(slugify("فلاتر")).toBe("فلاتر");
    expect(slugify("  ")).toBe("item");
  });
});

describe("pricing", () => {
  const base = { markupPercent: 25, costIncludesVat: false, vatPercent: 15, roundPrices: false };
  it("adds markup and VAT", () => {
    expect(computePrice(100, base)).toBe(143.75);
    expect(computePrice(100, { ...base, costIncludesVat: true })).toBe(125);
  });
  it("rounds up to whole riyals", () => {
    expect(computePrice(100, { ...base, roundPrices: true })).toBe(144);
    expect(computePrice(80, { ...base, roundPrices: true, costIncludesVat: true })).toBe(100);
  });
  it("rejects bad costs", () => {
    expect(() => computePrice(-1, base)).toThrow();
  });
  it("SQL expression uses the same factor", () => {
    expect(priceSqlExpression("cost", base)).toContain("1.43750000");
  });
  it("computes totals with free shipping and VAT share", () => {
    const t = computeTotals([{ unitPrice: 100, quantity: 2 }], { shippingFee: 35, freeShippingThreshold: 300 }, 15);
    expect(t).toMatchObject({ subtotal: 200, shippingFee: 35, total: 235, freeShipping: false });
    expect(t.vatAmount).toBeCloseTo(30.65, 2);
    const f = computeTotals([{ unitPrice: 150, quantity: 2 }], { shippingFee: 35, freeShippingThreshold: 300 }, 15);
    expect(f).toMatchObject({ shippingFee: 0, total: 300, freeShipping: true });
    expect(computeTotals([], { shippingFee: 35, freeShippingThreshold: null }, 15).total).toBe(0);
  });
  it("converts to halalas without float errors", () => {
    expect(toHalalas(143.75)).toBe(14375);
    expect(toHalalas(0.1 + 0.2)).toBe(30);
  });
});

describe("phone", () => {
  it("accepts common Saudi formats", () => {
    for (const p of ["0501234567", "501234567", "+966501234567", "00966501234567", "966 50 123 4567", "٠٥٠١٢٣٤٥٦٧"]) {
      expect(normalizeSaudiMobile(p)).toBe("966501234567");
    }
  });
  it("rejects invalid numbers", () => {
    for (const p of ["0401234567", "05012345", "12345678901", "", "abc"]) expect(normalizeSaudiMobile(p)).toBeNull();
  });
  it("displays local format", () => expect(displayPhone("966501234567")).toBe("0501234567"));
});

describe("order codes", () => {
  it("round-trips", () => {
    expect(orderCode(1001)).toBe("SW-1001");
    expect(parseOrderCode("sw-1001")).toBe(1001);
    expect(parseOrderCode("1001")).toBe(1001);
    expect(parseOrderCode("abc")).toBeNull();
  });
});

describe("import rows", () => {
  it("parses prices in many formats", () => {
    expect(parseNumber("1,234.50")).toBe(1234.5);
    expect(parseNumber("1.234,50")).toBe(1234.5);
    expect(parseNumber("١٢٣٫٥")).toBe(123.5);
    expect(parseNumber("45 ر.س")).toBe(45);
    expect(parseNumber("SAR 99")).toBe(99);
    expect(parseNumber(12)).toBe(12);
    expect(parseNumber("")).toBeNull();
    expect(parseNumber("abc")).toBeNull();
  });
  it("cleans a valid row", () => {
    const r = cleanRow({ row: 2, oemNumber: " 04152-YZZA1 ", nameAr: "فلتر زيت", cost: "18.5", stock: "3.7", brand: "TOYOTA", imageUrl: "javascript:alert(1)" });
    expect(r.ok).toBe(true);
    if (r.ok) {
      expect(r.row).toMatchObject({ oemNumber: "04152-YZZA1", oemNormalized: "04152YZZA1", supplierSku: "04152-YZZA1", cost: 18.5, stock: 3, imageUrl: null });
    }
  });
  it("falls back to the English name", () => {
    const r = cleanRow({ row: 3, oemNumber: "X1", nameEn: "Spark plug", cost: 10 });
    expect(r.ok && r.row.nameAr).toBe("Spark plug");
  });
  it("reports errors with row numbers", () => {
    expect(cleanRow({ row: 4, oemNumber: "", nameAr: "x", cost: 1 })).toEqual({ ok: false, error: { row: 4, message: "رقم القطعة فاضي" } });
    expect(cleanRow({ row: 5, oemNumber: "A1", nameAr: "x", cost: 0 }).ok).toBe(false);
    expect(cleanRow({ row: 6, oemNumber: "A1", cost: 5 }).ok).toBe(false);
  });
});

describe("column auto-mapping", () => {
  it("maps Arabic headers", () => {
    const m = autoMap(["رقم القطعة", "اسم القطعة", "الماركة", "سعر التكلفة", "الكمية", "القسم"], [["1", "فلتر", "TOYOTA", "10", "2", "فلاتر"]]);
    expect(m).toEqual({ oemNumber: 0, nameAr: 1, brand: 2, cost: 3, stock: 4, category: 5 });
  });
  it("maps English headers and detects an Arabic name column", () => {
    const m = autoMap(["Part No", "Name", "Brand", "Price", "Qty"], [["1", "فلتر زيت", "DENSO", "10", "1"], ["2", "شمعة", "NGK", "5", "1"]]);
    expect(m).toMatchObject({ oemNumber: 0, nameAr: 1, brand: 2, cost: 3, stock: 4 });
    expect(m.nameEn).toBeUndefined();
  });
});

describe("selling price column", () => {
  it("keeps an optional fixed selling price", () => {
    const r = cleanRow({ row: 2, oemNumber: "15400-PLM-A02", nameAr: "فلتر زيت", cost: "18", sellPrice: "26" });
    expect(r.ok && r.row.sellPrice).toBe(26);
    const n = cleanRow({ row: 3, oemNumber: "15400-PLM-A02", nameAr: "فلتر زيت", cost: "18" });
    expect(n.ok && n.row.sellPrice).toBeNull();
    expect(cleanRow({ row: 4, oemNumber: "X", nameAr: "x", cost: 5, sellPrice: "-3" }).ok).toBe(false);
  });
  it("puts fitment years from the description into search text", () => {
    const r = cleanRow({ row: 2, oemNumber: "A1", nameAr: "فلتر هواء", cost: 5, descriptionAr: "متوافق مع: 2013، 2014، 2015" });
    expect(r.ok && r.row.searchText).toContain("2015");
  });
  it("maps cost and selling price headers separately", () => {
    const m = autoMap(["رقم القطعة", "اسم القطعة", "سعر التكلفة", "سعر البيع"], [["1", "فلتر", "10", "15"]]);
    expect(m).toMatchObject({ oemNumber: 0, nameAr: 1, cost: 2, sellPrice: 3 });
  });
});

describe("isAvailable", () => {
  it("never sells a part without a price", () => {
    expect(isAvailable({ price: 0, stock: null })).toBe(false);
    expect(isAvailable({ price: "0.00", stock: 5 })).toBe(false);
    expect(isAvailable({ price: 10, stock: null })).toBe(true);
    expect(isAvailable({ price: 10, stock: 0 })).toBe(false);
  });
});
