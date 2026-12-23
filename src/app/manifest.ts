import type { MetadataRoute } from "next";

/** The name and icon phones use when a customer adds the store to the home screen. */
export default function manifest(): MetadataRoute.Manifest {
  return {
    name: "سويد Sweed",
    short_name: "سويد",
    lang: "ar",
    dir: "rtl",
    start_url: "/",
    display: "browser",
    background_color: "#14171c",
    theme_color: "#14171c",
    icons: [
      { src: "/icons/app-icon-192.png", sizes: "192x192", type: "image/png" },
      { src: "/icons/app-icon-512.png", sizes: "512x512", type: "image/png" },
    ],
  };
}
