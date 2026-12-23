import { describe, expect, it } from "vitest";
import { orderProgress } from "@/lib/order-steps";

describe("order steps", () => {
  it("ticks nothing before the payment is confirmed", () => {
    for (const s of ["PENDING_PAYMENT", "AWAITING_TRANSFER", "TRANSFER_SUBMITTED"] as const) {
      expect(orderProgress(s)).toEqual({ done: 0, current: null });
    }
  });
  it("moves from payment to delivery", () => {
    expect(orderProgress("PAID")).toEqual({ done: 1, current: 1 });
    expect(orderProgress("PROCESSING")).toEqual({ done: 1, current: 1 });
    expect(orderProgress("SHIPPED")).toEqual({ done: 2, current: 2 });
    expect(orderProgress("DELIVERED")).toEqual({ done: 4, current: null });
  });
  it("has no line for a cancelled order", () => expect(orderProgress("CANCELLED")).toBeNull());
});
