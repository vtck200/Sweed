import Link from "next/link";
import type { Dict } from "@/lib/i18n";
import { t } from "@/lib/i18n";

export function Pagination({
  page,
  pages,
  hrefFor,
  dict,
}: {
  page: number;
  pages: number;
  hrefFor: (p: number) => string;
  dict: Dict;
}) {
  if (pages <= 1) return null;
  return (
    <nav className="mt-8 flex items-center justify-center gap-3 text-sm" aria-label="pagination">
      {page > 1 ? (
        <Link className="btn-ghost" href={hrefFor(page - 1)} rel="prev">
          {dict.common.prev}
        </Link>
      ) : (
        <span className="btn-ghost opacity-40">{dict.common.prev}</span>
      )}
      <span className="text-muted">{t(dict.common.page, { n: page, total: pages })}</span>
      {page < pages ? (
        <Link className="btn-ghost" href={hrefFor(page + 1)} rel="next">
          {dict.common.next}
        </Link>
      ) : (
        <span className="btn-ghost opacity-40">{dict.common.next}</span>
      )}
    </nav>
  );
}
