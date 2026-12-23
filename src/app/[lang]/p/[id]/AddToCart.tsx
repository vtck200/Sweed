"use client";
import { useEffect, useRef, useState } from "react";
import Link from "next/link";
import { useCart } from "@/components/store/CartProvider";
import { useDict } from "@/components/store/DictProvider";

export function AddToCart({ productId, maxQty, price }: { productId: string; maxQty: number; price: string }) {
  const { add } = useCart();
  const { dict, locale } = useDict();
  const [qty, setQty] = useState(1);
  const [added, setAdded] = useState(false);
  const max = Math.max(1, Math.min(20, maxQty));

  // Phones: while the main button is off screen, a bar at the bottom keeps the price and the button at hand.
  const buttons = useRef<HTMLDivElement>(null);
  const [offScreen, setOffScreen] = useState(false);
  useEffect(() => {
    // The bar is about 76px tall, so a button under it counts as off screen too.
    const seen = new IntersectionObserver(([e]) => setOffScreen(!e.isIntersecting), { rootMargin: "0px 0px -76px 0px" });
    seen.observe(buttons.current!);
    return () => seen.disconnect();
  }, []);

  const addToCart = () => {
    add(productId, qty);
    setAdded(true);
  };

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
      <div ref={buttons} className="flex flex-wrap gap-2">
        <button type="button" className="btn-primary flex-1 py-3 text-base" onClick={addToCart}>
          {added ? dict.product.added : dict.product.addToCart}
        </button>
        {added && (
          <Link href={`/${locale}/cart`} className="btn-dark flex-1 py-3 text-base">
            {dict.cart.checkout}
          </Link>
        )}
      </div>

      {offScreen && (
        // data-buy-bar also lifts the floating WhatsApp button
        <div
          data-buy-bar
          className="fixed inset-x-0 bottom-0 z-40 flex items-center gap-4 border-t border-line bg-card px-4 pt-3 pb-[max(0.75rem,env(safe-area-inset-bottom))] md:hidden"
        >
          <p className="shrink-0 text-lg font-bold">{price}</p>
          {added ? (
            <Link href={`/${locale}/cart`} className="btn-dark flex-1 py-3 text-base">
              {dict.cart.checkout}
            </Link>
          ) : (
            <button type="button" className="btn-primary flex-1 py-3 text-base" onClick={addToCart}>
              {dict.product.addToCart}
            </button>
          )}
        </div>
      )}
    </div>
  );
}
