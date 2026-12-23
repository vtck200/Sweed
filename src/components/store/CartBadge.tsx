"use client";
import Link from "next/link";
import { useCart } from "./CartProvider";
import { useDict } from "./DictProvider";

export function CartBadge() {
  const { count } = useCart();
  const { dict, locale } = useDict();
  return (
    <Link
      href={`/${locale}/cart`}
      className="relative inline-flex items-center gap-2 rounded-lg px-2 py-2 text-sm font-medium hover:bg-white/10 md:px-3"
      aria-label={dict.nav.cart}
    >
      <span className="relative">
      <svg viewBox="0 0 24 24" className="h-5 w-5" fill="none" stroke="currentColor" strokeWidth="1.8" aria-hidden>
        <path d="M3 4h2l2.2 10.2a1.5 1.5 0 0 0 1.5 1.2h8.6a1.5 1.5 0 0 0 1.5-1.1L21 8H6.2" />
        <circle cx="9.5" cy="19.5" r="1.3" />
        <circle cx="17" cy="19.5" r="1.3" />
      </svg>
      {count > 0 && (
        <span className="num absolute -end-2.5 -top-2.5 min-w-5 rounded-full bg-signal px-1.5 text-center text-[11px] font-bold leading-5 text-white">
          {count}
        </span>
      )}
      </span>
      <span className="hidden sm:inline">{dict.nav.cart}</span>
    </Link>
  );
}
