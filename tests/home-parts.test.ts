import { existsSync } from "node:fs";
import { describe, expect, it } from "vitest";
import { SENTENCE_PARTS, categoryPhoto } from "@/lib/home-parts";

const inPublic = (path: string) => existsSync(`public${path}`);

describe("home page parts", () => {
  it("every part in the sentence has a photo, and words in both languages", () => {
    for (const p of SENTENCE_PARTS) {
      expect(inPublic(p.photo), p.photo).toBe(true);
      expect(p.label.ar && p.label.en, p.id).toBeTruthy();
      expect(!p.q.ar, p.id).toBe(!p.q.en);
    }
    expect(new Set(SENTENCE_PARTS.map((p) => p.id)).size).toBe(SENTENCE_PARTS.length);
  });

  it("knows the catalogue's categories and has no photo for new ones", () => {
    for (const slug of ["شمعات-واسطبات", "فرامل", "كهرباء-واشعال", "تعليق-ومحاور", "مساحات", "زيوت-وسوايل"]) {
      const photo = categoryPhoto(slug);
      expect(photo && inPublic(photo), slug).toBe(true);
    }
    expect(categoryPhoto("قسم-جديد")).toBeNull();
  });
});
