import { existsSync } from "node:fs";
import { expect, it } from "vitest";
import { PAYMENTS, SHIPPING } from "@/lib/footer";

it("every footer logo has its file", () => {
  expect([...SHIPPING, ...PAYMENTS].filter((b) => !existsSync(`public/brands/${b.file}`)).map((b) => b.file)).toEqual([]);
});
