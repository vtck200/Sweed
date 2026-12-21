"use client";
import { useEffect, useState } from "react";
import type { CartLine } from "./CartProvider";

export type Quote = {
  lines: {
    productId: string;
    quantity: number;
    available: boolean;
    unitPrice: number;
    lineTotal: number;
    product: {
      id: string;
      nameAr: string;
      nameEn: string | null;
      oemNumber: string;
      brand: string | null;
      image: string | null;
      stock: number | null;
    } | null;
  }[];
  totals: { subtotal: number; shippingFee: number; total: number; vatAmount: number; freeShipping: boolean };
  allAvailable: boolean;
  freeShippingThreshold: number | null;
};

export function useQuote(lines: CartLine[], ready: boolean) {
  const [quote, setQuote] = useState<Quote | null>(null);
  const [loading, setLoading] = useState(true);
  const key = JSON.stringify(lines);

  useEffect(() => {
    if (!ready) return;
    const ctrl = new AbortController();
    // eslint-disable-next-line react-hooks/set-state-in-effect -- loading flag for the fetch below
    setLoading(true);
    fetch("/api/cart/quote", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: key === "[]" ? JSON.stringify({ items: [] }) : JSON.stringify({ items: JSON.parse(key) }),
      signal: ctrl.signal,
    })
      .then((r) => r.json())
      .then((q: Quote) => {
        setQuote(q);
        setLoading(false);
      })
      .catch(() => {});
    return () => ctrl.abort();
  }, [key, ready]);

  return { quote, loading };
}
