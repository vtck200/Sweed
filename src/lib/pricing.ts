// Pricing rules. All money values are numbers in SAR with 2 decimals.
// Displayed prices always INCLUDE VAT.

export type PricingSettings = {
  markupPercent: number;
  costIncludesVat: boolean;
  vatPercent: number;
  roundPrices: boolean;
};

export function round2(n: number): number {
  return Math.round((n + Number.EPSILON) * 100) / 100;
}

/** Selling price (VAT inclusive) from supplier cost. */
export function computePrice(cost: number, s: PricingSettings): number {
  if (!Number.isFinite(cost) || cost < 0) throw new Error("Invalid cost");
  let price = cost * (1 + s.markupPercent / 100);
  if (!s.costIncludesVat) price *= 1 + s.vatPercent / 100;
  price = round2(price);
  return s.roundPrices ? Math.ceil(price - 0.000001) : price;
}

/** SQL expression equivalent of computePrice, used for bulk re-pricing and imports. */
export function priceSqlExpression(costColumn: string, s: PricingSettings): string {
  const factor = (1 + s.markupPercent / 100) * (s.costIncludesVat ? 1 : 1 + s.vatPercent / 100);
  const base = `ROUND((${costColumn} * ${factor.toFixed(8)})::numeric, 2)`;
  return s.roundPrices ? `CEIL(${base} - 0.000001)` : base;
}

export type ShippingSettings = {
  shippingFee: number;
  freeShippingThreshold: number | null;
};

export function computeTotals(
  lines: { unitPrice: number; quantity: number }[],
  shipping: ShippingSettings,
  vatPercent: number,
) {
  const subtotal = round2(lines.reduce((sum, l) => sum + l.unitPrice * l.quantity, 0));
  const free =
    shipping.freeShippingThreshold !== null &&
    shipping.freeShippingThreshold > 0 &&
    subtotal >= shipping.freeShippingThreshold;
  const shippingFee = lines.length === 0 || free ? 0 : round2(shipping.shippingFee);
  const total = round2(subtotal + shippingFee);
  const vatAmount = round2((total * vatPercent) / (100 + vatPercent));
  return { subtotal, shippingFee, total, vatAmount, freeShipping: free };
}

export const toHalalas = (sar: number) => Math.round(sar * 100);

/** Can it be bought now? A part without a price is shown, but never sold. */
export function isAvailable(p: { stock: number | null; price: unknown }) {
  return Number(p.price) > 0 && (p.stock === null || p.stock > 0);
}
