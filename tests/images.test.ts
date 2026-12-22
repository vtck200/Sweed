import { describe, expect, it } from "vitest";
import { imageKey, isDrawing } from "@/lib/image-match";
import { cleanRow } from "@/lib/import-rows";

describe("bulk images", () => {
  it("finds part numbers in file names", () => {
    expect(imageKey("كامري/52119-0x938 (2).JPG")).toContain("521190X938");
    expect(imageKey("صدام أمامي 52119 06975.png")).toContain("5211906975");
  });
  it("recognises drawings", () => {
    expect(isDrawing("52119-60904 رسمة.png")).toBe(true);
    expect(isDrawing("52119-60904_diagram.png")).toBe(true);
    expect(isDrawing("52119-60904.png")).toBe(false);
  });
  it("accepts rows without a price as drafts, but not wrong prices", () => {
    const r = { row: 2, oemNumber: "52119-60904", nameAr: "صدام" };
    const a = cleanRow({ ...r, cost: "" });
    expect(a.ok && a.row.cost).toBe(0);
    expect(cleanRow({ ...r, cost: "abc" }).ok).toBe(false);
    expect(cleanRow({ ...r, cost: 0 }).ok).toBe(false);
  });
});
