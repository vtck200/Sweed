"use client";
import Link from "next/link";
import { usePathname } from "next/navigation";

const LINKS = [
  ["/admin", "الرئيسية"],
  ["/admin/orders", "الطلبات"],
  ["/admin/visitors", "الزوار"],
  ["/admin/profits", "الأرباح"],
  ["/admin/products", "المنتجات"],
  ["/admin/missed-searches", "بحثوا وما لقوا"],
  ["/admin/import", "استيراد Excel"],
  ["/admin/images", "رفع الصور"],
  ["/admin/suppliers", "الموردين"],
  ["/admin/categories", "الأقسام"],
  ["/admin/customers", "العملاء"],
  ["/admin/settings", "الإعدادات"],
] as const;

export function AdminNav({ badges }: { badges: Record<string, number> }) {
  const path = usePathname();
  return (
    <nav className="flex gap-1 overflow-x-auto lg:flex-col">
      {LINKS.map(([href, label]) => {
        const active = href === "/admin" ? path === href : path.startsWith(href);
        return (
          <Link
            key={href}
            href={href}
            className={`flex shrink-0 items-center justify-between gap-3 rounded-lg px-3 py-2 text-sm font-medium ${
              active ? "bg-white/10 text-white" : "text-white/70 hover:bg-white/5 hover:text-white"
            }`}
          >
            {label}
            {badges[href] ? (
              <span className="num rounded-full bg-signal px-2 text-xs font-bold leading-5 text-white">{badges[href]}</span>
            ) : null}
          </Link>
        );
      })}
    </nav>
  );
}
