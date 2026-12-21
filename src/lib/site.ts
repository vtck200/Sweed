/** Public base URL (used in payment redirect links). */
export function siteUrl(req?: Request): string {
  const env = process.env.NEXT_PUBLIC_SITE_URL;
  if (env) return env.replace(/\/$/, "");
  if (process.env.VERCEL_PROJECT_PRODUCTION_URL) return `https://${process.env.VERCEL_PROJECT_PRODUCTION_URL}`;
  if (req) {
    const u = new URL(req.url);
    return `${u.protocol}//${req.headers.get("x-forwarded-host") || u.host}`;
  }
  return "http://localhost:3000";
}
