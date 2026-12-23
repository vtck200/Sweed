import { existsSync } from "node:fs";
import { expect, it } from "vitest";
import { MAKES } from "@/lib/vehicles";

it("every car make has a logo", () => {
  expect(MAKES.filter((m) => !existsSync(`public/makes/${m.slug}.webp`)).map((m) => m.slug)).toEqual([]);
});
