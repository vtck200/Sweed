import { describe, expect, it } from "vitest";
import { outcomeOf, productIdOf, riyadhDayStart, riyadhWeekStart, storePath, visitSource } from "@/lib/visit-info";

describe("visits", () => {
  it("starts days at midnight in Riyadh and weeks on Sunday", () => {
    // 22:30 UTC on Wednesday is already Thursday 01:30 in Riyadh.
    const now = new Date("2026-12-23T22:30:00Z");
    expect(riyadhDayStart(now).toISOString()).toBe("2026-12-23T21:00:00.000Z");
    expect(riyadhDayStart(now, 1).toISOString()).toBe("2026-12-22T21:00:00.000Z");
    expect(riyadhWeekStart(now).toISOString()).toBe("2026-12-19T21:00:00.000Z");
    expect(riyadhWeekStart(new Date("2026-12-19T21:00:00Z")).toISOString()).toBe("2026-12-19T21:00:00.000Z");
    expect(riyadhWeekStart(now, 1).toISOString()).toBe("2026-12-12T21:00:00.000Z");
  });
  it("finds where a visit came from", () => {
    const from = (referrer: string, utm = "") => visitSource(referrer, utm, "sweed.sa");
    expect(from("https://www.google.com.sa/")).toBe("google");
    expect(from("android-app://com.google.android.googlequicksearchbox/")).toBe("google");
    expect(from("https://t.co/abc")).toBe("x");
    expect(from("https://l.instagram.com/")).toBe("instagram");
    expect(from("", "snapchat")).toBe("snapchat");
    expect(from("https://www.sweed.sa/ar")).toBe("direct");
    expect(from("https://checkout.moyasar.com/x")).toBe("direct");
    expect(from("", "<script>")).toBe("direct");
    expect(from("not a url")).toBe("direct");
    expect(from("https://forum.example.com/a")).toBe("forum.example.com");
  });
  it("accepts store pages only", () => {
    expect(storePath("/ar")).toBe("/");
    expect(storePath("/en/p/abc")).toBe("/p/abc");
    expect(storePath("/admin")).toBeNull();
    expect(storePath("/arabic")).toBeNull();
    expect(storePath(5)).toBeNull();
    expect(productIdOf("/p/abc")).toBe("abc");
    expect(productIdOf("/search")).toBeNull();
  });
  it("says how a visit ended", () => {
    const now = new Date("2026-12-23T12:00:00Z");
    const old = new Date("2026-12-23T11:30:00Z");
    const v = { orderedAt: null, cartAt: null, cartCount: 0, lastAt: old };
    expect(outcomeOf(v, now)).toBe("none");
    expect(outcomeOf({ ...v, cartAt: old }, now)).toBe("emptied");
    expect(outcomeOf({ ...v, cartAt: old, cartCount: 2 }, now)).toBe("cart");
    expect(outcomeOf({ ...v, lastAt: new Date("2026-12-23T11:31:00Z") }, now)).toBe("live");
    expect(outcomeOf({ ...v, orderedAt: old, cartCount: 2 }, now)).toBe("ordered");
  });
});
