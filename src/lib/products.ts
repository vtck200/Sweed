import "server-only";
import { cache } from "react";
import { Prisma } from "@/generated/prisma/client";
import { prisma } from "./db";
import {
  buildVocabulary,
  correctSpelling,
  hasPartNumber,
  isCarWord,
  namePattern,
  queryWords,
  type Vocabulary,
  wordPattern,
  wordWeight,
} from "./search-terms";
import { normalizeOem } from "./text";

export const PAGE_SIZE = 24;
/** How many similar and how many random parts to show when a search finds nothing. */
const SUGGESTIONS = 12;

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
  fitments: {
    select: { make: true, model: true, yearFrom: true, yearTo: true },
    orderBy: [{ make: "asc" as const }, { model: "asc" as const }, { yearFrom: "asc" as const }],
  },
} satisfies Prisma.ProductSelect;

export type ProductCardData = Prisma.ProductGetPayload<{ select: typeof productCard }>;

const cleanQuery = (q?: string) => (q || "").trim().slice(0, 100);
const and = (conditions: Prisma.Sql[]) => Prisma.join(conditions, " AND ");
const sum = (numbers: Prisma.Sql[]) => (numbers.length ? Prisma.join(numbers, " + ") : Prisma.sql`0::float`);

/** Names spelled the way search words are. */
const NAME_AR = Prisma.sql`translate(p."nameAr", 'أإآٱةىؤئ', 'ااااهيوي')`;
const NAMES = Prisma.sql`(${NAME_AR} || ' ' || lower(coalesce(p."nameEn", '')))`;
/** True for products that have the word, under any of its names. */
const hasWord = (word: string) => Prisma.sql`p."searchText" ~ ${wordPattern(word)}`;
const points = (condition: Prisma.Sql, value: number) => Prisma.sql`CASE WHEN ${condition} THEN ${value}::float ELSE 0 END`;
/** Parts with the words in their name first, starting with the ones named after the search: "صدام" before "شبك الصدام". */
function mostRelevant(words: string[]): Prisma.Sql[] {
  const named = namePattern(words);
  return [
    ...(words.length ? [Prisma.sql`${sum(words.map((w) => points(Prisma.sql`${NAMES} ~ ${wordPattern(w)}`, 1)))} DESC`] : []),
    ...(named ? [Prisma.sql`(${NAME_AR} ~ ${named}) DESC`] : []),
  ];
}
const fitsCar = ({ make, model, year }: NonNullable<SearchParams["car"]>) => Prisma.sql`EXISTS (
  SELECT 1 FROM "ProductFitment" f WHERE ${and([
    Prisma.sql`f."productId" = p."id" AND f."make" = ${make}`,
    ...(model ? [Prisma.sql`f."model" = ${model}`] : []),
    ...(year ? [Prisma.sql`f."yearFrom" <= ${year} AND f."yearTo" >= ${year}`] : []),
  ])})`;

/** The product cards of these ids, in the same order. */
async function cards(rows: { id: string }[]): Promise<ProductCardData[]> {
  const found = await prisma.product.findMany({ where: { id: { in: rows.map((r) => r.id) } }, select: productCard });
  const byId = new Map(found.map((p) => [p.id, p]));
  return rows.flatMap((r) => byId.get(r.id) ?? []);
}

/**
 * Searches, and when nothing is found tries again with the spelling corrected.
 * When there is still nothing, `closest` has similar parts (they may be for another car, so
 * they are shown apart from real results) and `others` has random ones.
 */
export async function searchProducts(params: SearchParams) {
  const found = await findProducts(params);
  const q = cleanQuery(params.q);
  const nothingElse = { corrected: null, closest: [], others: [] };
  if (found.total || !q) return { ...found, ...nothingElse };

  // Part numbers are never "corrected": a close number is a different part.
  const corrected = hasPartNumber(q) ? null : correctSpelling(q, await catalogVocabulary());
  if (corrected) {
    const retry = await findProducts({ ...params, q: corrected });
    if (retry.total) return { ...retry, ...nothingElse, corrected };
  }
  const known = corrected ?? q;
  const guess = (hasPartNumber(q) ? null : correctSpelling(known, await catalogVocabulary(), true)) ?? known;
  const closest = await closestProducts(guess, params.car);
  const others = await randomProducts(guess, params.car, closest);
  return { ...found, corrected: null, closest, others };
}

async function findProducts(params: SearchParams) {
  const page = Math.max(1, params.page || 1);
  const q = cleanQuery(params.q);
  const words = q ? queryWords(q) : [];
  // Treat the query as a part number only when it looks like one (Latin letters/digits/dashes, has a digit).
  const looksLikeOem = /^[A-Za-z0-9\u0660-\u0669\-\s./]+$/.test(q) && /[0-9\u0660-\u0669]/.test(q);
  const oem = looksLikeOem ? normalizeOem(q) : "";
  const byOem = oem.length >= 5;

  const where = [Prisma.sql`p."active"`];
  // Every word must appear (name, brand, or part number); the part number may be typed with or without dashes.
  if (words.length) {
    const allWords = and(words.map(hasWord));
    where.push(byOem ? Prisma.sql`((${allWords}) OR p."searchText" LIKE ${`%${oem.toLowerCase()}%`})` : allWords);
  } else if (q) where.push(Prisma.sql`FALSE`);
  if (params.category) where.push(Prisma.sql`p."categoryId" IN (SELECT "id" FROM "Category" WHERE "slug" = ${params.category})`);
  if (params.brand) where.push(Prisma.sql`lower(p."brand") = lower(${params.brand})`);
  if (params.car) where.push(fitsCar(params.car));
  if (params.inStock) where.push(Prisma.sql`p."price" > 0 AND (p."stock" IS NULL OR p."stock" > 0)`);

  // Exact part-number matches come first when sorting by relevance, and parts that
  // have no price yet (shown as "not available now") always come after the ones on sale.
  const byRelevance = !params.sort || params.sort === "relevance";
  const exact = Prisma.sql`p."oemNormalized" = ${oem}`;
  const order = [
    ...(byRelevance && byOem ? [Prisma.sql`(${exact}) DESC`] : []),
    Prisma.sql`(p."price" > 0) DESC`,
    ...(byRelevance && byOem ? [Prisma.sql`CASE WHEN ${exact} THEN p."price" END`] : []),
    ...(byRelevance ? mostRelevant(words) : []),
    params.sort === "price_asc"
      ? Prisma.sql`p."price"`
      : params.sort === "price_desc"
        ? Prisma.sql`p."price" DESC`
        : Prisma.sql`p."createdAt" DESC, p."nameAr"`, // same import batch: keep similar parts together
    Prisma.sql`p."id"`,
  ];
  const [[{ total }], rows] = await Promise.all([
    prisma.$queryRaw<{ total: number }[]>`SELECT count(*)::int AS total FROM "Product" p WHERE ${and(where)}`,
    prisma.$queryRaw<{ id: string }[]>`SELECT p."id" FROM "Product" p WHERE ${and(where)}
      ORDER BY ${Prisma.join(order)} LIMIT ${PAGE_SIZE} OFFSET ${(page - 1) * PAGE_SIZE}`,
  ]);
  const items = await cards(rows);
  const exactIds = new Set(byRelevance && byOem ? items.filter((p) => p.oemNormalized === oem).map((p) => p.id) : []);
  return { items, exactIds, total, page, pages: Math.max(1, Math.ceil(total / PAGE_SIZE)) };
}

/** Parts that have some of the words, the part itself counting more than the car; for a part number, the same kind of part. */
async function closestProducts(q: string, car?: SearchParams["car"]): Promise<ProductCardData[]> {
  if (hasPartNumber(q)) {
    const kind = normalizeOem(q).slice(0, 5);
    return cards(await prisma.$queryRaw<{ id: string }[]>`SELECT p."id" FROM "Product" p
      WHERE p."active" AND p."oemNormalized" LIKE ${`${kind}%`}
      ORDER BY (p."price" > 0) DESC, p."nameAr", p."id" LIMIT ${SUGGESTIONS}`);
  }
  const words = queryWords(q);
  const parts = words.filter((w) => wordWeight(w) === 2);
  if (!parts.length) return [];
  const score = sum([...words.map((w) => points(hasWord(w), wordWeight(w))), ...(car ? [points(fitsCar(car), 1)] : [])]);
  return cards(await prisma.$queryRaw<{ id: string }[]>`SELECT p."id" FROM "Product" p
    WHERE p."active" AND (${Prisma.join(parts.map(hasWord), " OR ")})
    ORDER BY ${Prisma.join([Prisma.sql`${score} DESC, (p."price" > 0) DESC`, ...mostRelevant(words)])}, p."createdAt" DESC, p."nameAr", p."id"
    LIMIT ${SUGGESTIONS}`);
}

/** Random parts: for the customer's car first when we know it, and ones on sale before the rest. */
async function randomProducts(q: string, car: SearchParams["car"], except: { id: string }[]): Promise<ProductCardData[]> {
  const words = queryWords(q);
  const carWords = words.some(isCarWord) ? words.filter((w) => isCarWord(w) || /^(?:19|20)\d{2}$/.test(w)) : [];
  const fit = sum([...carWords.map((w) => points(hasWord(w), wordWeight(w))), ...(car ? [points(fitsCar(car), 2)] : [])]);
  return cards(await prisma.$queryRaw<{ id: string }[]>`SELECT p."id" FROM "Product" p
    WHERE p."active" AND NOT (p."id" = ANY(${except.map((p) => p.id)}::text[]))
    ORDER BY ${fit} DESC, (p."price" > 0 AND (p."stock" IS NULL OR p."stock" > 0)) DESC, random() LIMIT ${SUGGESTIONS}`);
}

// Kept for a few minutes per server instance: it is only needed when a search finds nothing.
const VOCABULARY_TTL = 5 * 60_000;
let vocabularyCache: { at: number; value: Vocabulary } | undefined;

async function catalogVocabulary(): Promise<Vocabulary> {
  if (vocabularyCache && Date.now() - vocabularyCache.at < VOCABULARY_TTL) return vocabularyCache.value;
  const products = await prisma.product.findMany({ where: { active: true }, select: { nameAr: true, nameEn: true, searchText: true } });
  vocabularyCache = { at: Date.now(), value: buildVocabulary(products) };
  return vocabularyCache.value;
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

/** Models of a make that have at least one part shown in the store, priced or not. */
export async function modelsWithParts(make: string): Promise<Set<string>> {
  const rows = await prisma.productFitment.findMany({
    where: { make, product: { active: true } },
    distinct: ["model"],
    select: { model: true },
  });
  return new Set(rows.map((r) => r.model));
}
