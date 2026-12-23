import "server-only";
import { cache } from "react";
import { Prisma } from "@/generated/prisma/client";
import { prisma } from "./db";
import { buildVocabulary, correctSpelling, expandWord, type Vocabulary } from "./search-terms";
import { normalizeOem, normalizeSearch } from "./text";

export const PAGE_SIZE = 24;

export type SearchParams = {
  q?: string;
  category?: string; // slug
  brand?: string;
  car?: { make: string; model?: string; year?: number };
  inStock?: boolean;
  sort?: "relevance" | "price_asc" | "price_desc" | "newest";
  page?: number;
};

const productCard = {
  id: true,
  nameAr: true,
  nameEn: true,
  oemNumber: true,
  oemNormalized: true,
  brand: true,
  price: true,
  stock: true,
  images: { select: { url: true }, orderBy: { sortOrder: "asc" as const }, take: 1 },
} satisfies Prisma.ProductSelect;

export type ProductCardData = Prisma.ProductGetPayload<{ select: typeof productCard }>;

function escapeLike(s: string) {
  return s.replace(/[\\%_]/g, (c) => `\\${c}`);
}

/** A product matches a word by the word itself, its other names, or its singular/plural. */
function wordCondition(word: string): Prisma.ProductWhereInput {
  const { anywhere, wordStart } = expandWord(word);
  const texts = [...anywhere, ...wordStart.flatMap((w) => [` ${w}`, ` ال${w}`].map((t) => (w.length <= 3 ? `${t} ` : t)))];
  return { OR: texts.map((t) => ({ searchText: { contains: escapeLike(t) } })) };
}

// Kept for a few minutes per server instance: it is only needed when a search finds nothing.
const VOCABULARY_TTL = 5 * 60_000;
let vocabularyCache: { at: number; value: Vocabulary } | undefined;

async function catalogVocabulary(): Promise<Vocabulary> {
  if (vocabularyCache && Date.now() - vocabularyCache.at < VOCABULARY_TTL) return vocabularyCache.value;
  const rows = await prisma.product.findMany({ where: { active: true }, select: { searchText: true } });
  vocabularyCache = { at: Date.now(), value: buildVocabulary(rows.map((r) => r.searchText)) };
  return vocabularyCache.value;
}

/** Part numbers are never "corrected": a close number is a different part. */
const looksLikePartNumber = (q: string) => /^[A-Za-z0-9\u0660-\u0669\-\s./]+$/.test(q) && /[0-9\u0660-\u0669]/.test(q);

/** Searches, and when nothing is found tries again with the spelling corrected. */
export async function searchProducts(params: SearchParams) {
  const result = await findProducts(params);
  const q = (params.q || "").trim().slice(0, 100);
  if (result.total || !q || looksLikePartNumber(q)) return { ...result, corrected: null };
  const corrected = correctSpelling(q, await catalogVocabulary());
  if (!corrected) return { ...result, corrected: null };
  const retry = await findProducts({ ...params, q: corrected });
  return retry.total ? { ...retry, corrected } : { ...result, corrected: null };
}

async function findProducts(params: SearchParams) {
  const page = Math.max(1, params.page || 1);
  const q = (params.q || "").trim().slice(0, 100);
  const where: Prisma.ProductWhereInput = { active: true };
  const and: Prisma.ProductWhereInput[] = [];

  // Treat the query as a part number only when it looks like one (Latin letters/digits/dashes, has a digit).
  const oem = looksLikePartNumber(q) ? normalizeOem(q) : "";
  if (q) {
    const words = normalizeSearch(q).split(" ").filter(Boolean).slice(0, 6);
    // Every word must appear (name, brand, or part number), as typed or under another name; the part number may be typed with or without dashes.
    const wordConds = words.map(wordCondition);
    const or: Prisma.ProductWhereInput[] = [{ AND: wordConds }];
    if (oem.length >= 5) or.push({ searchText: { contains: escapeLike(oem.toLowerCase()) } });
    and.push({ OR: or });
  }
  if (params.category) and.push({ category: { slug: params.category } });
  if (params.brand) and.push({ brand: { equals: params.brand, mode: "insensitive" } });
  if (params.car) {
    const { make, model, year } = params.car;
    and.push({
      fitments: { some: { make, ...(model ? { model } : {}), ...(year ? { yearFrom: { lte: year }, yearTo: { gte: year } } : {}) } },
    });
  }
  if (params.inStock) and.push({ price: { gt: 0 }, OR: [{ stock: null }, { stock: { gt: 0 } }] });
  if (and.length) where.AND = and;

  const orderBy: Prisma.ProductOrderByWithRelationInput[] =
    params.sort === "price_asc"
      ? [{ price: "asc" }]
      : params.sort === "price_desc"
        ? [{ price: "desc" }]
        : [{ createdAt: "desc" }, { nameAr: "asc" }]; // same import batch: keep similar parts together

  // Exact part-number matches come first when sorting by relevance, and parts that
  // have no price yet (shown as "not available now") always come after the ones on sale.
  const useExact = !!q && oem.length >= 5 && (!params.sort || params.sort === "relevance");
  const offset = (page - 1) * PAGE_SIZE;
  const groups = (useExact ? [true, false] : [null]).flatMap((exact) =>
    [true, false].map((priced) => ({
      exact: exact === true,
      where: {
        AND: [where, priced ? { price: { gt: 0 } } : { price: { lte: 0 } }, ...(exact === null ? [] : [exact ? { oemNormalized: oem } : { NOT: { oemNormalized: oem } }])],
      } satisfies Prisma.ProductWhereInput,
      orderBy: exact === true ? [{ price: "asc" as const }] : orderBy,
    })),
  );
  const counts = await Promise.all(groups.map((g) => prisma.product.count({ where: g.where })));
  const total = counts.reduce((a, b) => a + b, 0);
  const items: ProductCardData[] = [];
  const exactIds = new Set<string>();
  let before = 0; // how many products the earlier groups hold
  for (const [i, g] of groups.entries()) {
    const skip = Math.max(0, offset - before);
    const take = Math.min(PAGE_SIZE - items.length, counts[i] - skip);
    before += counts[i];
    if (take <= 0) continue;
    const rows = await prisma.product.findMany({ where: g.where, select: productCard, orderBy: [...g.orderBy, { id: "asc" }], skip, take });
    items.push(...rows);
    if (g.exact) for (const r of rows) exactIds.add(r.id);
  }

  return { items, exactIds, total, page, pages: Math.max(1, Math.ceil(total / PAGE_SIZE)) };
}

/** Categories shown to customers: only those with at least one active product. */
export const storeCategories = cache(async () =>
  prisma.category.findMany({
    where: { products: { some: { active: true } } },
    orderBy: [{ sortOrder: "asc" }, { nameAr: "asc" }],
    include: { _count: { select: { products: { where: { active: true } } } } },
  }),
);

export async function getBrands(): Promise<string[]> {
  const rows = await prisma.product.findMany({
    where: { active: true, brand: { not: null } },
    distinct: ["brand"],
    select: { brand: true },
    orderBy: { brand: "asc" },
    take: 200,
  });
  return rows.map((r) => r.brand!).filter(Boolean);
}

export async function latestProducts(take = 8) {
  return prisma.product.findMany({
    where: { active: true, price: { gt: 0 } },
    select: productCard,
    orderBy: [{ createdAt: "desc" }, { id: "asc" }],
    take,
  });
}

export async function getProduct(id: string) {
  return prisma.product.findFirst({
    where: { id, active: true },
    include: {
      images: { orderBy: { sortOrder: "asc" } },
      category: true,
      fitments: { orderBy: [{ make: "asc" }, { model: "asc" }, { yearFrom: "asc" }] },
    },
  });
}

/** Same OEM number from other suppliers/brands. */
export async function sameOem(oemNormalized: string, excludeId: string) {
  if (!oemNormalized) return [];
  return prisma.product.findMany({
    where: { active: true, price: { gt: 0 }, oemNormalized, NOT: { id: excludeId } },
    select: productCard,
    orderBy: { price: "asc" },
    take: 8,
  });
}
