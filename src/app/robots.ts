import type { MetadataRoute } from "next";
import { siteUrl } from "@/lib/site";

export default function robots(): MetadataRoute.Robots {
  return {
    rules: { userAgent: "*", allow: "/", disallow: ["/admin", "/api", "/ar/account", "/en/account", "/ar/checkout", "/en/checkout", "/ar/orders", "/en/orders"] },
    sitemap: `${siteUrl()}/sitemap.xml`,
  };
}
