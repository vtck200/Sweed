import { describe, expect, it } from "vitest";
import { toProfit } from "@/lib/profit-math";

describe("profit", () => {
  it("takes VAT and cost out of the sales", () => {
    // Cost 100, markup 25%, VAT 15%: sold at 143.75, of which 18.75 is VAT.
    const p = toProfit({ orders: 1, quantity: 1, gross: 143.75, net: 125, netWithCost: 125, cost: 100, withoutCost: 0 });
    expect(p).toMatchObject({ vat: 18.75, profit: 25, margin: 20 });
  });
  it("leaves pieces without a cost out of the profit", () => {
    const p = toProfit({ orders: 2, quantity: 2, gross: 230, net: 200, netWithCost: 100, cost: 80, withoutCost: 1 });
    expect(p).toMatchObject({ net: 200, profit: 20, margin: 20, withoutCost: 1 });
    expect(toProfit({ quantity: 1, gross: 115, net: 100, netWithCost: 0, cost: 0, withoutCost: 1 })).toMatchObject({ profit: 0, margin: null });
  });
  it("is empty when nothing was sold, and can be a loss", () => {
    expect(toProfit(null)).toMatchObject({ net: 0, profit: 0, margin: null });
    expect(toProfit({ net: 50, netWithCost: 50, cost: 60 }).profit).toBe(-10);
  });
});
