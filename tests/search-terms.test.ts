import { describe, expect, it } from "vitest";
import { buildVocabulary, correctSpelling, hasPartNumber, namePattern, queryWords, wordPattern, wordWeight } from "@/lib/search-terms";
import { buildSearchText } from "@/lib/text";

const catalog = [
  { oemNumber: "15400-PLM-A02", nameAr: "فلتر زيت هوندا أكورد 1998 إلى 2025", nameEn: "Honda Accord 1998-2025 Oil Filter" },
  { oemNumber: "52119-03908", nameAr: "صدام أمامي تويوتا كورولا 2016 إلى 2019", nameEn: "Toyota Corolla 2016-2019 Front Bumper Cover" },
  { oemNumber: "52119-06904", nameAr: "صدام أمامي تويوتا كامري 2014 إلى 2017", nameEn: "Toyota Camry 2014-2017 Front Bumper Cover" },
  { oemNumber: "81110-06470", nameAr: "شمعة أمامية يمين تويوتا كامري 2015", nameEn: "Toyota Camry 2015 Headlight, Right" },
  { oemNumber: "45251-TVC-A00", nameAr: "هوب فرامل أمامي هوندا أكورد 2018 إلى 2022", nameEn: "Honda Accord 2018-2022 Front Brake Disc" },
  { oemNumber: "04465-60280", nameAr: "فحمات أمامية تويوتا لاندكروزر 200", nameEn: "Toyota Land Cruiser 200 Front Brake Pads" },
  { oemNumber: "31100-P8C-A02", nameAr: "دينمو (مولد كهرباء) هوندا أكورد 1998 إلى 2002", nameEn: "Honda Accord 1998-2002 Alternator" },
  { oemNumber: "43022-XXX-A01", nameAr: "فحمات سيراميك خلفية هوندا أكورد 2003", nameEn: "Honda Accord 2003 Rear Ceramic Brake Pads" },
].map((p) => ({ ...p, searchText: buildSearchText(p) }));
const vocabulary = buildVocabulary(catalog);

/** The Arabic names of the products that have every word of the query. */
const find = (q: string) =>
  catalog.filter((p) => queryWords(q).every((w) => new RegExp(wordPattern(w)).test(p.searchText))).map((p) => p.nameAr.split(" ").slice(0, 2).join(" "));
const fix = (q: string, guess = false) => correctSpelling(q, vocabulary, guess);

describe("search words", () => {
  it("drops punctuation and the words people add around what they want", () => {
    expect(queryWords("ابي سعر فلتر زيت لو سمحت؟")).toEqual(["فلتر", "زيت"]);
    expect(queryWords("قطع غيار كامري")).toEqual(["كامري"]);
    expect(queryWords("قطع غيار")).toEqual(["قطع", "غيار"]);
    expect(queryWords("جيب لاندكروزر")).toEqual(["لاندكروزر"]);
  });
  it("separates years and reads phrases as the catalog's name", () => {
    expect(queryWords("كامري2015")).toEqual(["كامري", "2015"]);
    expect(queryWords("صدام كامري 2018-2022")).toEqual(["صدام", "كامري", "2018", "2022"]);
    expect(queryWords("غطاء المكينة كامري")).toEqual(["كبوت", "كامري"]);
    expect(queryWords("هيد لايت كامري")).toEqual(["شمعة", "كامري"]);
  });
  it("tells part numbers from cars and years", () => {
    for (const q of ["15400-PLM-A02", "15400 plm a02", "04465-60280", "MR984204", "فلتر 15400plma02"]) expect(hasPartNumber(q)).toBe(true);
    for (const q of ["camry 2015", "كامري 2018-2022", "land cruiser 200", "f150", "فلتر زيت"]) expect(hasPartNumber(q)).toBe(false);
  });
});

describe("matching", () => {
  it("finds a part by its other names, plurals and with ال", () => {
    for (const q of ["هوبات", "الديسكات", "rotor"]) expect(find(q)).toEqual(["هوب فرامل"]);
    for (const q of ["سفايف لاندكروزر", "فرامل لاندكروزر", "قماشات للاندكروزر"]) expect(find(q)).toEqual(["فحمات أمامية"]);
    expect(find("بمبر لكامري")).toEqual(["صدام أمامي"]);
    expect(find("تيوتا قدام")).toHaveLength(4);
  });
  it("finds part numbers with or without dashes", () => {
    for (const q of ["15400-PLM-A02", "15400plma02", "15400"]) expect(find(q)).toEqual(["فلتر زيت"]);
  });
  it("does not mistake short words for parts of longer ones", () => {
    expect(find("سير")).toEqual([]); // سيراميك
    expect(find("لاندكروزر 20")).toEqual([]); // 200
  });
  it("puts parts named after the search first", () => {
    const pattern = new RegExp(namePattern(queryWords("الصدام الامامي"))!);
    expect(pattern.test("صدام امامي")).toBe(true);
    expect(pattern.test("شبك الصدام")).toBe(false);
    expect(namePattern(queryWords("كامري 2015"))).toBeNull();
  });
  it("counts the part more than the car, and the car more than a place or year", () => {
    expect(queryWords("فحمات كامري أمامي 2015").map(wordWeight)).toEqual([2, 1, 0.5, 0.5]);
  });
});

describe("spelling", () => {
  it("fixes misspelled parts and cars, and writes them properly", () => {
    expect(fix("كمري")).toBe("كامري");
    expect(fix("صدام كاريلا")).toBe("صدام كورولا");
    expect(fix("شمغة كمري")).toBe("شمعة كامري");
    expect(fix("oil filtr")).toBe("oil filter");
  });
  it("separates words written as one", () => {
    expect(fix("فلترزيت")).toBe("فلتر زيت");
    expect(fix("صدامكمري")).toBe("صدام كامري");
    expect(fix("landcruser")).toBe("Land Cruiser");
  });
  it("is less strict next to a known word, or when guessing", () => {
    expect(fix("فتر")).toBeNull();
    expect(fix("فتر", true)).toBe("فلتر");
    expect(fix("فتر زيت")).toBe("فلتر زيت");
  });
  it("leaves correct words alone", () => {
    for (const q of ["فلتر زيت كامري", "الدينمو", "شمعات"]) expect(fix(q)).toBeNull();
  });
  it("never turns a car or part we don't sell into another one", () => {
    for (const q of ["صدام سوناتا", "صدام باترول", "كادينزا", "كورولا كروس", "camaro", "كفرات", "سلف", "مقصات"]) {
      expect(fix(q)).toBeNull();
      expect(fix(q, true)).toBeNull();
    }
  });
  it("leaves numbers and unrelated words alone", () => {
    for (const q of ["2019", "زرافة", "قهوة", "؟؟"]) expect(fix(q)).toBeNull();
  });
  it("stays fast on very long words", () => {
    for (const q of ["فلتر".repeat(25), "a".repeat(100)]) expect(fix(q)).toBeNull();
  });
});
