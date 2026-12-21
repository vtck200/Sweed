import "server-only";
import { SignJWT, jwtVerify } from "jose";
import { cookies } from "next/headers";
import { timingSafeEqual, createHash } from "node:crypto";
import { prisma } from "./db";

const CUSTOMER_COOKIE = "sweed_session";
export const ADMIN_COOKIE = "sweed_admin";

function secretKey() {
  const s = process.env.AUTH_SECRET;
  if (!s || s.length < 32) throw new Error("AUTH_SECRET must be set (at least 32 characters)");
  return new TextEncoder().encode(s);
}

const cookieBase = {
  httpOnly: true,
  sameSite: "lax" as const,
  secure: process.env.NODE_ENV === "production",
  path: "/",
};

async function sign(payload: Record<string, unknown>, days: number) {
  return new SignJWT(payload)
    .setProtectedHeader({ alg: "HS256" })
    .setIssuedAt()
    .setExpirationTime(`${days}d`)
    .sign(secretKey());
}

export async function verifyToken(token: string | undefined, kind: "customer" | "admin") {
  if (!token) return null;
  try {
    const { payload } = await jwtVerify(token, secretKey(), { algorithms: ["HS256"] });
    if (payload.kind !== kind || typeof payload.sub !== "string") return null;
    return payload;
  } catch {
    return null;
  }
}

// ---------- Customers ----------

export async function setCustomerSession(customerId: string) {
  const token = await sign({ sub: customerId, kind: "customer" }, 30);
  (await cookies()).set(CUSTOMER_COOKIE, token, { ...cookieBase, maxAge: 60 * 60 * 24 * 30 });
}

export async function clearCustomerSession() {
  (await cookies()).delete(CUSTOMER_COOKIE);
}

export async function getCustomer() {
  const payload = await verifyToken((await cookies()).get(CUSTOMER_COOKIE)?.value, "customer");
  if (!payload?.sub) return null;
  return prisma.customer.findUnique({ where: { id: payload.sub } });
}

// ---------- Admin ----------

function sha(v: string) {
  return createHash("sha256").update(v).digest();
}

export function checkAdminCredentials(username: string, password: string): boolean {
  const expectedUser = process.env.ADMIN_USERNAME || "admin";
  const expectedPass = process.env.ADMIN_PASSWORD;
  if (!expectedPass || expectedPass.length < 10) return false;
  const userOk = timingSafeEqual(sha(username), sha(expectedUser));
  const passOk = timingSafeEqual(sha(password), sha(expectedPass));
  return userOk && passOk;
}

export async function setAdminSession(username: string) {
  const token = await sign({ sub: username, kind: "admin" }, 7);
  (await cookies()).set(ADMIN_COOKIE, token, { ...cookieBase, maxAge: 60 * 60 * 24 * 7 });
}

export async function clearAdminSession() {
  (await cookies()).delete(ADMIN_COOKIE);
}

export async function isAdmin(): Promise<boolean> {
  return !!(await verifyToken((await cookies()).get(ADMIN_COOKIE)?.value, "admin"));
}

export class UnauthorizedError extends Error {
  constructor() {
    super("Unauthorized");
  }
}

/** Use at the top of every admin server action / route handler. */
export async function requireAdmin() {
  if (!(await isAdmin())) throw new UnauthorizedError();
}
