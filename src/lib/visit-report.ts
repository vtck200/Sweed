import "server-only";
import { Prisma } from "@/generated/prisma/client";
import { prisma } from "./db";
import { DAY_MS, VISIT_GAP_MS, riyadhDayStart, riyadhWeekStart, type Outcome } from "./visit-info";

export const PERIODS = [
  { key: "today", label: "اليوم", days: 1, bucketMs: 3600000 },
  { key: "7", label: "آخر 7 أيام", days: 7, bucketMs: DAY_MS },
  { key: "30", label: "آخر 30 يوم", days: 30, bucketMs: DAY_MS },
  { key: "91", label: "آخر 3 شهور", days: 91, bucketMs: 7 * DAY_MS },
  { key: "182", label: "آخر 6 شهور", days: 182, bucketMs: 7 * DAY_MS },
] as const;
export type Period = (typeof PERIODS)[number];

export const periodStart = (p: Period, now: Date) => riyadhDayStart(now, p.days - 1);
const openSince = (now: Date) => new Date(now.getTime() - VISIT_GAP_MS);

/** Different visitors now, today, this week, and in the day and week before. */
export async function visitorCounts(now: Date) {
  const today = riyadhDayStart(now);
  const yesterday = riyadhDayStart(now, 1);
  const week = riyadhWeekStart(now);
  const lastWeek = riyadhWeekStart(now, 1);
  const [row] = await prisma.$queryRaw<
    Record<"now" | "today" | "todayVisits" | "yesterday" | "week" | "weekVisits" | "lastWeek", number>[]
  >`
    SELECT
      COUNT(DISTINCT "visitorId") FILTER (WHERE "lastAt" >= ${new Date(now.getTime() - 5 * 60000)})::int AS "now",
      COUNT(DISTINCT "visitorId") FILTER (WHERE "startedAt" >= ${today})::int AS "today",
      COUNT(*) FILTER (WHERE "startedAt" >= ${today})::int AS "todayVisits",
      COUNT(DISTINCT "visitorId") FILTER (WHERE "startedAt" >= ${yesterday} AND "startedAt" < ${today})::int AS "yesterday",
      COUNT(DISTINCT "visitorId") FILTER (WHERE "startedAt" >= ${week})::int AS "week",
      COUNT(*) FILTER (WHERE "startedAt" >= ${week})::int AS "weekVisits",
      COUNT(DISTINCT "visitorId") FILTER (WHERE "startedAt" >= ${lastWeek} AND "startedAt" < ${week})::int AS "lastWeek"
    FROM "Visit" WHERE "startedAt" >= ${new Date(lastWeek.getTime() - DAY_MS)}`;
  return row;
}

type PartRow = { id: string; name: string; oem: string; viewers: number; carted: number; ordered: number; abandoned: number };

export async function visitReport(period: Period, now: Date) {
  const since = periodStart(period, now);
  const open = openSince(now);
  const inPeriod = Prisma.sql`"startedAt" >= ${since}`;
  const parts = (order: Prisma.Sql, having: Prisma.Sql) => prisma.$queryRaw<PartRow[]>`
    WITH seen AS (
      SELECT p."productId", v."visitorId",
        BOOL_OR(p."views" > 0) AS viewed,
        BOOL_OR(p."cartedAt" IS NOT NULL) AS carted,
        BOOL_OR(p."orderedAt" IS NOT NULL) AS ordered,
        BOOL_OR(v."lastAt" >= ${open}) AS live
      FROM "VisitPart" p JOIN "Visit" v ON v."id" = p."visitId"
      WHERE v."startedAt" >= ${since}
      GROUP BY p."productId", v."visitorId"
    ), sums AS (
      SELECT "productId",
        COUNT(*) FILTER (WHERE viewed)::int AS viewers,
        COUNT(*) FILTER (WHERE carted)::int AS carted,
        COUNT(*) FILTER (WHERE ordered)::int AS ordered,
        COUNT(*) FILTER (WHERE carted AND NOT ordered AND NOT live)::int AS abandoned
      FROM seen GROUP BY "productId"
    )
    SELECT s."productId" AS "id", pr."nameAr" AS "name", pr."oemNumber" AS "oem", s.viewers, s.carted, s.ordered, s.abandoned
    FROM sums s JOIN "Product" pr ON pr."id" = s."productId"
    WHERE ${having} ORDER BY ${order}, pr."nameAr" LIMIT 10`;

  const [totals, buckets, sources, devices, mostViewed, abandoned, first, stored] = await Promise.all([
    prisma.$queryRaw<
      Record<"visits" | "visitors" | "product" | "cart" | "checkout" | "ordered" | "live" | "leftCart" | "emptied" | "leftNone", number>[]
    >`
      SELECT COUNT(*)::int AS "visits", COUNT(DISTINCT "visitorId")::int AS "visitors",
        COUNT(*) FILTER (WHERE "orderedAt" IS NOT NULL OR "checkoutAt" IS NOT NULL OR "cartAt" IS NOT NULL
          OR EXISTS (SELECT 1 FROM "VisitPart" p WHERE p."visitId" = v."id" AND p."views" > 0))::int AS "product",
        COUNT(*) FILTER (WHERE "orderedAt" IS NOT NULL OR "checkoutAt" IS NOT NULL OR "cartAt" IS NOT NULL)::int AS "cart",
        COUNT(*) FILTER (WHERE "orderedAt" IS NOT NULL OR "checkoutAt" IS NOT NULL)::int AS "checkout",
        COUNT(*) FILTER (WHERE "orderedAt" IS NOT NULL)::int AS "ordered",
        COUNT(*) FILTER (WHERE "orderedAt" IS NULL AND "lastAt" >= ${open})::int AS "live",
        COUNT(*) FILTER (WHERE "orderedAt" IS NULL AND "lastAt" < ${open} AND "cartCount" > 0)::int AS "leftCart",
        COUNT(*) FILTER (WHERE "orderedAt" IS NULL AND "lastAt" < ${open} AND "cartCount" = 0 AND "cartAt" IS NOT NULL)::int AS "emptied",
        COUNT(*) FILTER (WHERE "orderedAt" IS NULL AND "lastAt" < ${open} AND "cartCount" = 0 AND "cartAt" IS NULL)::int AS "leftNone"
      FROM "Visit" v WHERE ${inPeriod}`,
    prisma.$queryRaw<{ i: number; visitors: number }[]>`
      SELECT FLOOR((EXTRACT(EPOCH FROM "startedAt") - ${since.getTime() / 1000}::float8) / ${period.bucketMs / 1000}::float8)::int AS "i",
        COUNT(DISTINCT "visitorId")::int AS "visitors"
      FROM "Visit" WHERE ${inPeriod} GROUP BY 1`,
    prisma.$queryRaw<{ key: string; visits: number; ordered: number }[]>`
      SELECT "source" AS "key", COUNT(*)::int AS "visits", COUNT("orderedAt")::int AS "ordered"
      FROM "Visit" WHERE ${inPeriod} GROUP BY 1 ORDER BY 2 DESC, 1 LIMIT 8`,
    prisma.$queryRaw<{ key: string; visits: number; ordered: number }[]>`
      SELECT "device" AS "key", COUNT(*)::int AS "visits", COUNT("orderedAt")::int AS "ordered"
      FROM "Visit" WHERE ${inPeriod} GROUP BY 1 ORDER BY 2 DESC, 1`,
    parts(Prisma.sql`s.viewers DESC`, Prisma.sql`s.viewers > 0`),
    parts(Prisma.sql`s.abandoned DESC`, Prisma.sql`s.abandoned > 0`),
    prisma.visit.findFirst({ orderBy: { startedAt: "asc" }, select: { startedAt: true } }),
    prisma.visit.count(),
  ]);

  const byIndex = new Map(buckets.map((b) => [b.i, b.visitors]));
  const series = Array.from({ length: (period.days * DAY_MS) / period.bucketMs }, (_, i) => ({
    at: new Date(since.getTime() + i * period.bucketMs),
    visitors: byIndex.get(i) ?? 0,
  }));
  return { totals: totals[0], series, sources, devices, mostViewed, abandoned, firstAt: first?.startedAt ?? null, stored };
}

function outcomeWhere(outcome: Outcome | null, now: Date): Prisma.VisitWhereInput {
  const left = { orderedAt: null, lastAt: { lt: openSince(now) } };
  switch (outcome) {
    case "ordered": return { orderedAt: { not: null } };
    case "live": return { orderedAt: null, lastAt: { gte: openSince(now) } };
    case "cart": return { ...left, cartCount: { gt: 0 } };
    case "emptied": return { ...left, cartCount: 0, cartAt: { not: null } };
    case "none": return { ...left, cartCount: 0, cartAt: null };
    default: return {};
  }
}

export async function visitList(period: Period, outcome: Outcome | null, wantedPage: number, size: number, now: Date) {
  const where = { startedAt: { gte: periodStart(period, now) }, ...outcomeWhere(outcome, now) };
  const total = await prisma.visit.count({ where });
  const pages = Math.max(1, Math.ceil(total / size));
  const page = Math.min(pages, Math.max(1, Math.floor(wantedPage) || 1));
  const rows = await prisma.visit.findMany({
    where,
    orderBy: [{ startedAt: "desc" }, { id: "asc" }],
    skip: (page - 1) * size,
    take: size,
    include: {
      order: { select: { id: true, number: true, status: true } },
      parts: { include: { product: { select: { nameAr: true } } } },
    },
  });
  // Which visit this is for the same visitor: 1 is their first.
  const nth = rows.length
    ? await prisma.$queryRaw<{ id: string; n: number }[]>`
        SELECT v."id", (SELECT COUNT(*) FROM "Visit" o WHERE o."visitorId" = v."visitorId" AND o."startedAt" <= v."startedAt")::int AS "n"
        FROM "Visit" v WHERE v."id" IN (${Prisma.join(rows.map((r) => r.id))})`
    : [];
  const nthById = new Map(nth.map((r) => [r.id, r.n]));
  return { total, pages, page, rows: rows.map((r) => ({ ...r, nth: nthById.get(r.id) ?? 1 })) };
}
