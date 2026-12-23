import { round2 } from "./pricing";

/** Added up from order lines. `net` is without VAT; `netWithCost` counts only lines whose cost is known. */
export type ProfitSums = {
  orders: number;
  quantity: number;
  gross: number;
  net: number;
  netWithCost: number;
  cost: number;
  withoutCost: number; // pieces sold with no cost recorded
};

export type Profit = {
  orders: number;
  quantity: number;
  gross: number;
  net: number;
  vat: number;
  cost: number;
  profit: number;
  margin: number | null; // percent of net sales
  withoutCost: number;
};

/** Pieces with no recorded cost are left out of the profit: otherwise their whole price would look like profit. */
export function toProfit(s?: Partial<ProfitSums> | null): Profit {
  const n = (v?: number | null) => Number(v ?? 0);
  const profit = round2(n(s?.netWithCost) - n(s?.cost));
  return {
    orders: n(s?.orders),
    quantity: n(s?.quantity),
    gross: round2(n(s?.gross)),
    net: round2(n(s?.net)),
    vat: round2(n(s?.gross) - n(s?.net)),
    cost: round2(n(s?.cost)),
    profit,
    margin: n(s?.netWithCost) > 0 ? Math.round((profit / n(s?.netWithCost)) * 1000) / 10 : null,
    withoutCost: n(s?.withoutCost),
  };
}
