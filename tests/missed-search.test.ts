import { describe, expect, it } from "vitest";
import { missedSearchKey } from "@/lib/missed-search-key";

const key = (q: string, more = {}) => missedSearchKey({ q, ...more })?.key;

describe("missed searches", () => {
  it("groups the same request written in different ways", () => {
    expect(key("04465-60280")).toBe(key("٠٤٤٦٥ 60280"));
    expect(key("فِلتر  أكورد ")).toBe(key("فلتر اكورد"));
    expect(key("فلتر")).not.toBe(key("فلتر", { car: { make: "kia" } }));
  });
  it("keeps what the customer typed, and the car", () => {
    expect(missedSearchKey({ q: " مساعدات ", car: { make: "kia", model: "cerato", year: 2019 } })).toMatchObject({ q: "مساعدات", make: "kia", model: "cerato", year: 2019 });
    expect(missedSearchKey({ q: "", car: { make: "kia" } })).toMatchObject({ q: "", make: "kia", model: null });
  });
  it("skips empty, one-letter, filtered and later-page searches", () => {
    for (const s of [{ q: "" }, { q: "ف" }, { q: "فلتر", category: "x" }, { q: "فلتر", brand: "TOYOTA" }, { q: "فلتر", inStock: true }, { q: "فلتر", page: 2 }]) expect(missedSearchKey(s)).toBeNull();
  });
});
