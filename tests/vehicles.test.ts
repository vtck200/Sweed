import { describe, expect, it } from "vitest";
import { MAKES, POPULAR, findMake, fitmentLabel, fitmentSearchText, modelYears, parseFitment, parseFitments, splitPartName } from "@/lib/vehicles";
import { cleanRow } from "@/lib/import-rows";

describe("vehicles", () => {
  it("every model has unique slug, names, valid years and parses back in both languages", () => {
    const bad: string[] = [];
    for (const m of MAKES) {
      const seen = new Set<string>();
      for (const x of m.models) {
        if (!x.slug || !x.ar || seen.has(x.slug) || modelYears(x).length < 1) bad.push(`${m.slug}/${x.slug}`);
        seen.add(x.slug);
        const f = { make: m.slug, model: x.slug, yearFrom: x.from, yearTo: x.to ?? 2020 };
        if (f.yearTo < f.yearFrom) f.yearTo = f.yearFrom;
        for (const l of ["ar", "en"] as const) if (JSON.stringify(parseFitment(fitmentLabel(l, f))) !== JSON.stringify(f)) bad.push(fitmentLabel(l, f));
      }
    }
    expect(bad).toEqual([]);
    expect(POPULAR.every((s) => findMake(s))).toBe(true);
  });
  it("understands how suppliers write cars", () => {
    const s = (q: string) => { const f = parseFitment(q); return f && `${f.make}/${f.model}/${f.yearFrom}-${f.yearTo}`; };
    expect(s("هوندا اكورد 2018-2022")).toBe("honda/accord/2018-2022");
    expect(s("كامري ٢٠١٥")).toBe("toyota/camry/2015-2015");
    expect(s("فورد اف 150 2016")).toBe("ford/f-150/2016-2016");
    expect(s("Ford F150 2016")).toBe("ford/f-150/2016-2016");
    expect(s("بيجو 2008 2015")).toBe("peugeot/2008/2015-2015");
    expect(s("GMC Hummer EV 2022")).toBe("gmc/hummer-ev/2022-2022");
    expect(s("شي غريب 2010")).toBeNull();
    expect(parseFitments("تيوتا هايلكس 2010; شي غريب").unknown).toEqual(["شي غريب"]);
    expect(fitmentSearchText([parseFitment("كامري 2014-2015")!])).toContain("كامري toyota camry 2014 2015");
  });
  it("reads cars from import rows", () => {
    const base = { row: 1, oemNumber: "X-1", nameAr: "فلتر", cost: 5 };
    const a = cleanRow({ ...base, carMake: "نيسان", carModel: "باترول", carYears: "2010-2015" });
    expect(a.ok && a.row.fitments).toEqual([{ make: "nissan", model: "patrol", yearFrom: 2010, yearTo: 2015 }]);
    const b = cleanRow(base);
    expect(b.ok && b.row.fitments).toBeNull();
  });
});

describe("splitPartName", () => {
  it("puts the car and years apart from the part", () => {
    expect(splitPartName("ar", "فحمات فرامل أمامية تويوتا لاندكروزر 200 2019 إلى 2021 - أصلي")).toEqual({
      part: "فحمات فرامل أمامية - أصلي",
      car: "تويوتا لاندكروزر 200 2019 إلى 2021",
    });
    expect(splitPartName("en", "Toyota Camry 2012-2017 Rear Bumper Reinforcement (Genuine)")).toEqual({
      part: "Rear Bumper Reinforcement (Genuine)",
      car: "Toyota Camry 2012-2017",
    });
  });
  it("keeps a name with no known car whole and uses the fitments", () => {
    const fits = [{ make: "toyota", model: "camry", yearFrom: 2018, yearTo: 2020 }];
    expect(splitPartName("ar", "زيت تويوتا 5W30", fits)).toEqual({ part: "زيت تويوتا 5W30", car: "تويوتا كامري 2018 إلى 2020" });
    expect(splitPartName("ar", "فلتر زيت")).toEqual({ part: "فلتر زيت", car: null });
  });
});
