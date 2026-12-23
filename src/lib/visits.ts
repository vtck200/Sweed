import "server-only";
import { randomUUID } from "node:crypto";
import { cookies, headers } from "next/headers";
import { after, userAgentFromString } from "next/server";
import type { Prisma } from "@/generated/prisma/client";
import { prisma } from "./db";
import type { CartInput } from "./orders";
import { isAdmin } from "./session";
import { DAY_MS, VISIT_GAP_MS, productIdOf } from "./visit-info";

const VISITOR_COOKIE = "sweed_visitor";
const KEEP_DAYS = 183;
/** Stops a flood of fake visits from filling the database. The admin page says when it is reached. */
export const MAX_VISITS = 200_000;
const MAX_PARTS = 100;

type Start = { landing: string; source: string; device: string };

/** Crawlers, the store's own admin and Vercel preview copies are not visitors. */
async function isVisitor() {
  if (process.env.VERCEL_ENV && process.env.VERCEL_ENV !== "production") return false;
  if (userAgentFromString((await headers()).get("user-agent") ?? undefined).isBot) return false;
  return !(await isAdmin());
}

async function visitorId() {
  const id = (await cookies()).get(VISITOR_COOKIE)?.value;
  return id && /^[0-9a-f-]{36}$/.test(id) ? id : null;
}

/** The visitor's open visit, or a new one. The lock keeps two tabs from starting two visits. */
async function openVisit(tx: Prisma.TransactionClient, visitor: string, start: Start) {
  await tx.$executeRaw`SELECT pg_advisory_xact_lock(hashtext(${visitor}))`;
  const now = new Date();
  const open = await tx.visit.findFirst({
    where: { visitorId: visitor, lastAt: { gte: new Date(now.getTime() - VISIT_GAP_MS) } },
    orderBy: { lastAt: "desc" },
  });
  if (open) return { visit: open, isNew: false };
  await tx.visit.deleteMany({ where: { startedAt: { lt: new Date(now.getTime() - KEEP_DAYS * DAY_MS) } } });
  if ((await tx.visit.count()) >= MAX_VISITS) return null;
  const visit = await tx.visit.create({
    data: { visitorId: visitor, startedAt: now, lastAt: now, lastPath: start.landing, ...start },
  });
  return { visit, isNew: true };
}

/** Records a page view and what the cart holds now. */
export async function recordVisit(input: { path: string; view: boolean; source: string; cart: CartInput }) {
  if (!(await isVisitor())) return;
  let visitor = await visitorId();
  if (!visitor) {
    visitor = randomUUID();
    (await cookies()).set(VISITOR_COOKIE, visitor, {
      httpOnly: true,
      sameSite: "lax",
      secure: process.env.NODE_ENV === "production",
      path: "/",
      maxAge: KEEP_DAYS * 86400,
    });
  }
  const device = userAgentFromString((await headers()).get("user-agent") ?? undefined).device.type;
  const start: Start = {
    landing: input.path,
    source: input.source,
    device: device === "mobile" || device === "tablet" ? device : "desktop",
  };

  await prisma.$transaction(async (tx) => {
    const opened = await openVisit(tx, visitor, start);
    if (!opened) return;
    const { visit, isNew } = opened;
    const now = new Date();
    const viewed = input.view ? productIdOf(input.path) : null;
    // Ids come from the browser: keep only parts that exist.
    const known = new Set(
      (await tx.product.findMany({
        where: { id: { in: [...input.cart.map((c) => c.productId), ...(viewed ? [viewed] : [])] } },
        select: { id: true },
      })).map((p) => p.id),
    );
    const cart = input.cart.map((c) => c.productId).filter((id) => known.has(id));

    await tx.visit.update({
      where: { id: visit.id },
      data: {
        lastAt: now,
        lastPath: input.path,
        ...(input.view && !isNew ? { pages: { increment: 1 } } : {}),
        cartCount: cart.length,
        ...(cart.length && !visit.cartAt ? { cartAt: now } : {}),
        ...(input.path === "/checkout" && !visit.checkoutAt ? { checkoutAt: now } : {}),
      },
    });

    const visitId = visit.id;
    const touched = [...new Set([...cart, ...(viewed && known.has(viewed) ? [viewed] : [])])];
    if (touched.length && (await tx.visitPart.count({ where: { visitId } })) < MAX_PARTS) {
      await tx.visitPart.createMany({ data: touched.map((productId) => ({ visitId, productId })), skipDuplicates: true });
    }
    if (viewed) await tx.visitPart.updateMany({ where: { visitId, productId: viewed }, data: { views: { increment: 1 } } });
    await tx.visitPart.updateMany({ where: { visitId, inCart: true, productId: { notIn: cart } }, data: { inCart: false } });
    if (cart.length) {
      await tx.visitPart.updateMany({ where: { visitId, inCart: false, productId: { in: cart } }, data: { inCart: true } });
      await tx.visitPart.updateMany({ where: { visitId, cartedAt: null, productId: { in: cart } }, data: { cartedAt: now } });
    }
  });
}

/** The page was hidden or closed: only moves the end of an open visit, so its length is right. */
export async function touchVisit() {
  const visitor = await visitorId();
  if (!visitor || !(await isVisitor())) return;
  const now = new Date();
  await prisma.visit.updateMany({
    where: { visitorId: visitor, lastAt: { gte: new Date(now.getTime() - VISIT_GAP_MS) } },
    data: { lastAt: now },
  });
}

/** Links an order to the visit it was placed in, after the response. Never breaks checkout. */
export function noteOrder(orderId: string, productIds: string[]) {
  after(async () => {
    try {
      const visitor = await visitorId();
      if (!visitor || !(await isVisitor())) return;
      await prisma.$transaction(async (tx) => {
        // Continue the visitor's last visit even after a long stop on the checkout page.
        const visit = await tx.visit.findFirst({ where: { visitorId: visitor }, orderBy: { lastAt: "desc" } });
        if (!visit) return;
        const now = new Date();
        await tx.visit.update({ where: { id: visit.id }, data: { orderId, orderedAt: now, lastAt: now } });
        await tx.visitPart.createMany({
          data: productIds.map((productId) => ({ visitId: visit.id, productId, cartedAt: now })),
          skipDuplicates: true,
        });
        await tx.visitPart.updateMany({ where: { visitId: visit.id, productId: { in: productIds } }, data: { orderedAt: now } });
      });
    } catch (e) {
      console.error("[visits] could not note an order", e);
    }
  });
}
