import "server-only";
import { headers } from "next/headers";
import { after, userAgentFromString } from "next/server";
import { prisma } from "./db";
import { missedSearchKey } from "./missed-search-key";
import type { SearchParams } from "./products";

/** Stops a flood of random searches from filling the database; known ones keep counting. */
const MAX_ROWS = 5000;

/**
 * Remembers a search that found nothing, after the page is sent. Skips crawlers, and searches
 * narrowed by a filter (the part may exist outside it). Never breaks the search page.
 */
export async function noteMissedSearch(query: SearchParams) {
  const miss = missedSearchKey(query);
  if (!miss) return;
  if (userAgentFromString((await headers()).get("user-agent") ?? undefined).isBot) return;
  after(async () => {
    try {
      const { count } = await prisma.missedSearch.updateMany({
        where: { key: miss.key },
        data: { count: { increment: 1 }, lastAt: new Date() },
      });
      if (count || (await prisma.missedSearch.count()) >= MAX_ROWS) return;
      await prisma.missedSearch.upsert({
        where: { key: miss.key },
        create: miss,
        update: { count: { increment: 1 }, lastAt: new Date() },
      });
    } catch (e) {
      console.error("[search] could not note a missed search", e);
    }
  });
}
