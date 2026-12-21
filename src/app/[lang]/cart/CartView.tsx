"use client";
import Link from "next/link";
import { useCart } from "@/components/store/CartProvider";
import { useDict } from "@/components/store/DictProvider";
import { useQuote } from "@/components/store/useQuote";
import { Summary } from "@/components/store/Summary";
import { ProductImage } from "@/components/store/ProductCard";
import { formatSar } from "@/lib/format";
import { pick } from "@/lib/i18n";

export function CartView() {
  const { lines, ready, setQty, remove } = useCart();
  const { dict, locale } = useDict();
  const { quote, loading } = useQuote(lines, ready);

  if (ready && lines.length === 0) {
    return (
      <div className="card mx-auto max-w-lg p-10 text-center">
        <h1 className="text-xl font-bold">{dict.cart.title}</h1>
        <p className="mt-3 text-muted">{dict.cart.empty}</p>
        <Link href={`/${locale}/search`} className="btn-primary mt-6">
          {dict.cart.continue}
        </Link>
      </div>
    );
  }

  return (
    <div className="space-y-6">
      <h1 className="text-2xl font-bold">{dict.cart.title}</h1>
      {!quote ? (
        <p className="text-muted">{dict.cart.loading}</p>
      ) : (
        <div className="grid gap-6 lg:grid-cols-[1fr_340px]">
          <ul className="card divide-y divide-line">
            {quote.lines.map((l) => {
              const name = l.product ? pick(locale, l.product.nameAr, l.product.nameEn) : "—";
              return (
                <li key={l.productId} className="flex gap-4 p-4">
                  <ProductImage src={l.product?.image} alt={name} className="h-20 w-20 shrink-0 rounded-lg bg-white" />
                  <div className="min-w-0 flex-1 space-y-1">
                    {l.product ? (
                      <Link href={`/${locale}/p/${l.productId}`} className="line-clamp-2 font-medium hover:underline">
                        {name}
                      </Link>
                    ) : (
                      <span className="font-medium">{name}</span>
                    )}
                    {l.product && (
                      <p className="text-xs text-muted">
                        <span className="oem">{l.product.oemNumber}</span>
                        {l.product.brand ? ` · ${l.product.brand}` : ""}
                      </p>
                    )}
                    {!l.available && <p className="text-sm text-bad">{dict.cart.unavailable}</p>}
                    <div className="flex flex-wrap items-center gap-3 pt-1">
                      <select
                        aria-label={dict.product.quantity}
                        className="input w-20 py-1.5"
                        value={l.quantity}
                        onChange={(e) => setQty(l.productId, Number(e.target.value))}
                      >
                        {Array.from({ length: 20 }, (_, i) => i + 1).map((n) => (
                          <option key={n} value={n}>
                            {n}
                          </option>
                        ))}
                      </select>
                      <button type="button" className="text-sm text-bad hover:underline" onClick={() => remove(l.productId)}>
                        {dict.cart.remove}
                      </button>
                    </div>
                  </div>
                  <div className="shrink-0 text-end font-semibold">{formatSar(l.lineTotal, locale)}</div>
                </li>
              );
            })}
          </ul>
          <aside className="card h-fit space-y-4 p-5 lg:sticky lg:top-4">
            <Summary quote={quote} />
            {quote.allAvailable ? (
              <Link href={`/${locale}/checkout`} className={`btn-primary w-full py-3 text-base ${loading ? "pointer-events-none opacity-60" : ""}`}>
                {dict.cart.checkout}
              </Link>
            ) : (
              <button className="btn-primary w-full py-3 text-base" disabled>
                {dict.cart.checkout}
              </button>
            )}
          </aside>
        </div>
      )}
    </div>
  );
}
