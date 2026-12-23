"use client";
import { usePathname, useSearchParams } from "next/navigation";
import { useDict } from "./DictProvider";

export function LangSwitch() {
  const { dict, locale } = useDict();
  const pathname = usePathname();
  const search = useSearchParams();
  const other = locale === "ar" ? "en" : "ar";
  const rest = pathname.replace(/^\/(ar|en)(?=\/|$)/, "");
  const qs = search.toString();
  const href = `/${other}${rest}${qs ? `?${qs}` : ""}`;
  return (
    <a
      href={href}
      onClick={() => {
        document.cookie = `lang=${other}; path=/; max-age=31536000; samesite=lax`;
      }}
      className="rounded-lg px-2 py-2 text-sm font-medium hover:bg-white/10 md:px-3"
      lang={other}
    >
      {dict.nav.language}
    </a>
  );
}
