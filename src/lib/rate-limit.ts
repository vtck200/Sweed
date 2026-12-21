import "server-only";
import { headers } from "next/headers";
import { prisma } from "./db";

export async function clientIp(): Promise<string> {
  const h = await headers();
  return (
    h.get("x-real-ip") ||
    h.get("x-forwarded-for")?.split(",")[0]?.trim() ||
    "unknown"
  );
}

/** Records an attempt and returns true when the key is over `limit` within `windowMs`. */
export async function hitLimit(key: string, limit: number, windowMs: number): Promise<boolean> {
  const since = new Date(Date.now() - windowMs);
  const count = await prisma.authAttempt.count({ where: { key, createdAt: { gte: since } } });
  if (count >= limit) return true;
  await prisma.authAttempt.create({ data: { key } });
  // Opportunistic cleanup of old rows
  if (Math.random() < 0.02) {
    await prisma.authAttempt.deleteMany({ where: { createdAt: { lt: new Date(Date.now() - 86400000) } } });
  }
  return false;
}

export async function isLimited(key: string, limit: number, windowMs: number): Promise<boolean> {
  const since = new Date(Date.now() - windowMs);
  const count = await prisma.authAttempt.count({ where: { key, createdAt: { gte: since } } });
  return count >= limit;
}

export async function recordAttempt(key: string) {
  await prisma.authAttempt.create({ data: { key } });
}

/** Rejects cross-site POSTs to JSON route handlers. */
export async function sameOrigin(req: Request): Promise<boolean> {
  const origin = req.headers.get("origin");
  if (!origin) return req.headers.get("sec-fetch-site") !== "cross-site";
  const host = req.headers.get("x-forwarded-host") || req.headers.get("host");
  try {
    return new URL(origin).host === host;
  } catch {
    return false;
  }
}
