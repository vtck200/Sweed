"use client";
import { useState } from "react";
import Link from "next/link";
import { useCart } from "@/components/store/CartProvider";
import { useDict } from "@/components/store/DictProvider";

export function AddToCart({ productId, maxQty }: { productId: string; maxQty: number }) {
  const { add } = useCart();
  const { dict, locale } = useDict();
  const [qty, setQty] = useState(1);
  const [added, setAdded] = useState(false);
  const max = Math.max(1, Math.min(20, maxQty));

  return (
    <div className="space-y-3">
      <div className="flex items-center gap-3">
        <label className="text-sm font-medium" htmlFor="qty">
          {dict.product.quantity}
        </label>
        <div className="flex items-center rounded-lg border border-line bg-card">
          <button type="button" className="px-3 py-2 text-lg" onClick={() => setQty((q) => Math.max(1, q - 1))} aria-label="-">
            −
          </button>
          <input
            id="qty"
            inputMode="numeric"
            className="num w-12 bg-transparent text-center outline-none"
            value={qty}
            onChange={(e) => setQty(Math.max(1, Math.min(max, Number(e.target.value.replace(/\D/g, "")) || 1)))}
          />
          <button type="button" className="px-3 py-2 text-lg" onClick={() => setQty((q) => Math.min(max, q + 1))} aria-label="+">
            +
          </button>
        </div>
      </div>
      <div className="flex flex-wrap gap-2">
        <button
          type="button"
          className="btn-primary flex-1 py-3 text-base"
          onClick={() => {
            add(productId, qty);
            setAdded(true);
          }}
        >
          {added ? dict.product.added : dict.product.addToCart}
        </button>
        {added && (
          <Link href={`/${locale}/cart`} className="btn-dark flex-1 py-3 text-base">
            {dict.cart.checkout}
          </Link>
        )}
      </div>
    </div>
  );
}
