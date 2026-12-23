import { describe, expect, it } from "vitest";
import { buildVocabulary, correctSpelling, expandWord } from "@/lib/search-terms";

const vocabulary = buildVocabulary([
  "15400plma02 فلتر زيت هوندا اكورد honda accord oil filter",
  "5211960904 صدام امامي تويوتا كورولا toyota corolla front bumper",
  "5211960905 صدام امامي تويوتا كامري toyota camry front bumper",
  "31100p8ca02 دينمو (مولد كهرباء) هوندا اكورد honda accord alternator",
]);
const fix = (q: string) => correctSpelling(q, vocabulary);
const all = (w: string) => Object.values(expandWord(w)).flat();

describe("other names for a part", () => {
  it("links names of the same part", () => {
    expect(all("هوبات")).toContain("هوب");
    expect(all("ديسكات")).toContain("هوب");
    expect(all("فلاتر")).toContain("فلتر");
    expect(all("سفايف")).toContain("فحمات");
    expect(all("تيوتا")).toContain("تويوتا");
    expect(all("انوار")).toEqual(expect.arrayContaining(["شمعه", "اسطب", "كشاف"]));
  });
  it("ignores ال and لل, but not inside car names", () => {
    expect(all("الزيت")).toContain("زيت");
    expect(all("للكامري")).toContain("كامري");
    expect(all("بالينو")).toEqual(["بالينو"]);
  });
  it("does not confuse petrol with Benz", () => expect(all("بنزين")).not.toContain("بنز"));
});

describe("spelling", () => {
  it("fixes misspelled parts and cars", () => {
    expect(fix("كمري")).toBe("كامري");
    expect(fix("صدام كرولا")).toBe("صدام كورولا");
    expect(fix("فلطر زيت")).toBe("فلتر زيت");
    expect(fix("صدام للكمري")).toBe("صدام كامري");
    expect(fix("oil filtr")).toBe("oil filter");
  });
  it("leaves correct words alone", () => {
    expect(fix("فلتر زيت كامري")).toBeNull();
    expect(fix("الدينمو")).toBeNull();
  });
  it("never turns a car we have no parts for into another car", () => {
    for (const q of ["صدام سوناتا", "صدام باترول", "كادينزا", "كورولا كروس", "camaro"]) expect(fix(q)).toBeNull();
  });
  it("leaves numbers and unknown words alone", () => {
    for (const q of ["15400-PLM-A03", "2019", "كفرات", "زرافة", "؟؟"]) expect(fix(q)).toBeNull();
  });
});
