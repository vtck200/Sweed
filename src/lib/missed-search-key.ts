import type { SearchParams } from "./products";
import { normalizeOem, normalizeSearch } from "./text";

/**
 * What was asked for, and a key that groups the same request written differently
 * ("04465-60280" and "0446560280", "فلتر الزيت" with or without harakat). Null when it should not be noted.
 */
export function missedSearchKey(query: Pick<SearchParams, "q" | "car" | "category" | "brand" | "inStock" | "page">) {
  if (query.category || query.brand || query.inStock || (query.page ?? 1) > 1) return null;
  const q = (query.q ?? "").replace(/\s+/g, " ").trim().slice(0, 100);
  const isPartNumber = /^[A-Za-z0-9\u0660-\u0669\-\s./]+$/.test(q) && /[0-9\u0660-\u0669]/.test(q);
  const text = isPartNumber ? normalizeOem(q) : normalizeSearch(q);
  const { make, model, year } = query.car ?? {};
  if (!make && text.length < 2) return null;
  return {
    key: [text, make ?? "", model ?? "", year ?? ""].join("|"),
    q,
    make: make ?? null,
    model: model ?? null,
    year: year ?? null,
  };
}
