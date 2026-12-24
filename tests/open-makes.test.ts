import { describe, expect, it } from "vitest";
import { OPEN_MAKES, POPULAR, findMake, isOpenMake } from "@/lib/vehicles";

describe("open makes", () => {
  it("are makes we know, and come first on the home page", () => {
    for (const m of OPEN_MAKES) expect(findMake(m)?.slug).toBe(m);
    expect(POPULAR.slice(0, OPEN_MAKES.length)).toEqual(OPEN_MAKES);
    expect(isOpenMake("bmw")).toBe(false);
  });
});
