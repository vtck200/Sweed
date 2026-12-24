import Link from "next/link";
import type { ReactNode } from "react";
import { isOpenMake } from "@/lib/vehicles";

/** A make's tile: a link when customers can shop it, otherwise a quiet tile marked "coming soon". */
export function MakeCard({ slug, locale, soon, className, children }: { slug: string; locale: string; soon: string; className: string; children: ReactNode }) {
  if (isOpenMake(slug)) {
    return (
      <Link href={`/${locale}/cars/${slug}`} className={`${className} transition hover:border-signal hover:text-signal-dark`}>
        {children}
      </Link>
    );
  }
  return (
    <div className={`${className} relative text-muted [&_img]:opacity-40 [&_img]:grayscale`}>
      {children}
      <span className="absolute start-2 top-2 rounded-full bg-ink px-2 py-0.5 text-xs font-semibold text-white">{soon}</span>
    </div>
  );
}
