"use client";
import { usePathname } from "next/navigation";
import { useDict } from "./DictProvider";
import { SearchBox } from "./SearchBox";

/** The header's search box, on every page but the home page, which has a bigger one of its own. */
export function HeaderSearch() {
  const { dict, locale } = useDict();
  if (usePathname() === `/${locale}`) return null;
  return (
    <div className="order-last w-full md:order-none md:max-w-xl md:flex-1">
      <SearchBox dict={dict} locale={locale} />
    </div>
  );
}
