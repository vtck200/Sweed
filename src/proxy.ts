import { NextResponse, type NextRequest } from "next/server";
import { jwtVerify } from "jose";

const LOCALES = ["ar", "en"];

async function isAdmin(req: NextRequest) {
  const token = req.cookies.get("sweed_admin")?.value;
  const secret = process.env.AUTH_SECRET;
  if (!token || !secret) return false;
  try {
    const { payload } = await jwtVerify(token, new TextEncoder().encode(secret), { algorithms: ["HS256"] });
    return payload.kind === "admin";
  } catch {
    return false;
  }
}

export async function proxy(req: NextRequest) {
  const { pathname } = req.nextUrl;

  // Admin area: redirect to login when not signed in (pages re-check on the server too).
  if (pathname.startsWith("/admin")) {
    if (pathname === "/admin/login") return NextResponse.next();
    if (!(await isAdmin(req))) {
      const url = req.nextUrl.clone();
      url.pathname = "/admin/login";
      url.search = "";
      return NextResponse.redirect(url);
    }
    return NextResponse.next();
  }

  const hasLocale = LOCALES.some((l) => pathname === `/${l}` || pathname.startsWith(`/${l}/`));
  if (hasLocale) return NextResponse.next();

  // No locale in the path: use the saved choice, else Arabic (English only if the browser prefers it).
  const saved = req.cookies.get("lang")?.value;
  const accept = req.headers.get("accept-language") || "";
  const locale =
    saved && LOCALES.includes(saved) ? saved : /^en\b/i.test(accept.trim()) && !/\bar\b/i.test(accept) ? "en" : "ar";
  const url = req.nextUrl.clone();
  url.pathname = `/${locale}${pathname === "/" ? "" : pathname}`;
  return NextResponse.redirect(url);
}

export const config = {
  matcher: [
    // Skip API, Next internals, uploads and any file with an extension (favicon, robots.txt, sitemap.xml…)
    "/((?!api|_next|uploads|.*\\.[a-zA-Z0-9]+$).*)",
  ],
};
