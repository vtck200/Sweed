"use client";
import { formatSar } from "@/lib/format";
import { t } from "@/lib/i18n";
import { useDict } from "./DictProvider";
import type { Quote } from "./useQuote";

export function Summary({ quote }: { quote: Quote }) {
  const { dict, locale } = useDict();
  const { totals, freeShippingThreshold } = quote;
  const remaining =
    freeShippingThreshold && !totals.freeShipping && totals.subtotal > 0 ? freeShippingThreshold - totals.subtotal : 0;
  return (
    <dl className="space-y-2 text-sm">
      <div className="flex justify-between">
        <dt className="text-muted">{dict.cart.subtotal}</dt>
        <dd>{formatSar(totals.subtotal, locale)}</dd>
      </div>
      <div className="flex justify-between">
        <dt className="text-muted">{dict.cart.shipping}</dt>
        <dd className={totals.shippingFee === 0 && totals.subtotal > 0 ? "font-medium text-ok" : ""}>
          {totals.shippingFee === 0 && totals.subtotal > 0 ? dict.cart.free : formatSar(totals.shippingFee, locale)}
        </dd>
      </div>
      {remaining > 0 && (
        <p className="rounded-md bg-signal-soft px-2 py-1.5 text-xs text-signal-dark">
          {t(dict.cart.freeShippingHint, { amount: formatSar(remaining, locale) })}
        </p>
      )}
      <div className="flex justify-between border-t border-line pt-2 text-base font-bold">
        <dt>{dict.cart.total}</dt>
        <dd>{formatSar(totals.total, locale)}</dd>
      </div>
      <div className="flex justify-between text-xs text-muted">
        <dt>{dict.cart.vat}</dt>
        <dd>{formatSar(totals.vatAmount, locale)}</dd>
      </div>
    </dl>
  );
}
