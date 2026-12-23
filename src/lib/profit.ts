import "server-only";
import { Prisma } from "@/generated/prisma/client";
import { prisma } from "./db";
import { getSettings } from "./settings";
import { toProfit, type Profit, type ProfitSums } from "./profit-math";

type Row = ProfitSums & { id: string | null; name: string | null; oem: string | null; brand: string | null };
export type ProfitRow = Profit & Pick<Row, "id" | "name" | "oem" | "brand">;

/**
 * Sales and profit of paid, not cancelled orders, from the prices and costs saved on each order.
 * Sales are net of the VAT that was charged on the order; shipping is not included.
 */
export async function profitReport(since: Date | null) {
  const { costIncludesVat, vatPercent } = await getSettings();
  const costFactor = costIncludesVat ? 100 / (100 + vatPercent) : 1;
  const from = Prisma.sql`
    FROM "OrderItem" i
    JOIN "Order" o ON o."id" = i."orderId"
    LEFT JOIN "Supplier" s ON s."id" = i."supplierId"
    WHERE o."paidAt" IS NOT NULL AND o."status" <> 'CANCELLED' ${since ? Prisma.sql`AND o."paidAt" >= ${since}` : Prisma.empty}`;
  const net = Prisma.sql`i."unitPrice" * i."quantity" * (1 - o."vatAmount" / NULLIF(o."total", 0))`;
  const sums = Prisma.sql`
    COUNT(DISTINCT o."id")::int AS "orders",
    SUM(i."quantity")::int AS "quantity",
    SUM(i."unitPrice" * i."quantity")::float AS "gross",
    COALESCE(SUM(${net}), 0)::float AS "net",
    COALESCE(SUM(${net}) FILTER (WHERE i."unitCost" > 0), 0)::float AS "netWithCost",
    (SUM(i."unitCost" * i."quantity") * ${costFactor}::float)::float AS "cost",
    COALESCE(SUM(i."quantity") FILTER (WHERE i."unitCost" <= 0), 0)::int AS "withoutCost"`;

  const [suppliers, parts, total] = await Promise.all([
    prisma.$queryRaw<Row[]>`
      SELECT i."supplierId" AS "id", s."name" AS "name", NULL AS "oem", NULL AS "brand", ${sums}
      ${from} GROUP BY i."supplierId", s."name"`,
    prisma.$queryRaw<Row[]>`
      SELECT MAX(i."productId") AS "id", MAX(i."nameAr") AS "name", i."oemNumber" AS "oem", i."brand" AS "brand", ${sums}
      ${from} GROUP BY i."oemNumber", i."brand"`,
    prisma.$queryRaw<ProfitSums[]>`SELECT ${sums} ${from}`,
  ]);
  const rows = (list: Row[]): ProfitRow[] =>
    list.map((r) => ({ id: r.id, name: r.name, oem: r.oem, brand: r.brand, ...toProfit(r) })).sort((a, b) => b.profit - a.profit || b.net - a.net);
  return { suppliers: rows(suppliers), parts: rows(parts), total: toProfit(total[0]) };
}
