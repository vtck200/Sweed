import "../globals.css";
import type { Metadata, Viewport } from "next";
import Link from "next/link";
import { Suspense } from "react";
import { notFound } from "next/navigation";
import { cookies } from "next/headers";
import { dirOf, getDict, isLocale, locales, pick } from "@/lib/i18n";
import { DictProvider } from "@/components/store/DictProvider";
import { CartProvider } from "@/components/store/CartProvider";
import { CartBadge } from "@/components/store/CartBadge";
import { MyCarLink } from "@/components/store/MyCar";
import { MyCarProvider } from "@/components/store/MyCarProvider";
import { Footer } from "@/components/store/Footer";
import { VisitTracker } from "@/components/store/VisitTracker";
import { WhatsappButton } from "@/components/store/WhatsappButton";
import { LangSwitch } from "@/components/store/LangSwitch";
import { HeaderSearch } from "@/components/store/HeaderSearch";
import { Logo } from "@/components/Logo";
import { storeCategories } from "@/lib/products";
import { siteUrl } from "@/lib/site";
import { getMyCar } from "@/lib/my-car-cookie";
import { whatsappLink } from "@/lib/phone";
import { getSettings } from "@/lib/settings";
import { verifyToken } from "@/lib/session";

export const dynamic = "force-dynamic";

export async function generateMetadata({ params }: LayoutProps<"/[lang]">): Promise<Metadata> {
  const { lang } = await params;
  if (!isLocale(lang)) return {};
  const dict = getDict(lang);
  return {
    metadataBase: new URL(siteUrl()),
    title: { default: dict.meta.title, template: `%s | ${dict.brand.name}` },
    description: dict.meta.description,
    alternates: { canonical: `/${lang}`, languages: Object.fromEntries(locales.map((l) => [l, `/${l}`])) },
    openGraph: { siteName: dict.brand.name, locale: lang === "ar" ? "ar_SA" : "en_US", type: "website" },
  };
}

export const viewport: Viewport = { themeColor: "#14171c", width: "device-width", initialScale: 1 };

export default async function StoreLayout({ children, params }: LayoutProps<"/[lang]">) {
  const { lang } = await params;
  if (!isLocale(lang)) notFound();
  const dict = getDict(lang);
  const [categories, settings, token, myCar] = await Promise.all([
    storeCategories().then((c) => c.slice(0, 12)),
    getSettings(),
    cookies().then((c) => c.get("sweed_session")?.value),
    getMyCar(),
  ]);
  const signedIn = !!(await verifyToken(token, "customer"));
  const whatsapp = settings.storePhone ? whatsappLink(settings.storePhone, dict.footer.whatsappMessage) : null;

  return (
    <html lang={lang} dir={dirOf(lang)}>
      <body className="min-h-dvh antialiased">
        <DictProvider dict={dict} locale={lang}>
          <MyCarProvider car={myCar}>
          <CartProvider>
            <VisitTracker />
            <header className="bg-ink text-white">
              <div className="mx-auto flex max-w-7xl flex-wrap items-center gap-x-4 gap-y-3 px-4 py-3">
                <Link href={`/${lang}`} className="shrink-0" aria-label={dict.brand.name}>
                  <Logo lang={lang} className="h-8 md:h-10" />
                </Link>
                <HeaderSearch />
                <nav className="ms-auto flex items-center gap-1">
                  <Suspense fallback={null}>
                    <LangSwitch />
                  </Suspense>
                  <Link
                    href={signedIn ? `/${lang}/account` : `/${lang}/login`}
                    className="rounded-lg px-2 py-2 text-sm font-medium hover:bg-white/10 md:px-3"
                  >
                    {signedIn ? dict.nav.account : dict.nav.login}
                  </Link>
                  <CartBadge />
                </nav>
              </div>
              <div className="border-t border-white/10">
                  <div className="mx-auto flex max-w-7xl gap-1 overflow-x-auto px-4 py-2 text-sm text-white/80 [scrollbar-width:none]">
                    <MyCarLink />
                    <Link href={`/${lang}/cars`} className="shrink-0 rounded-md px-2.5 py-1 font-semibold text-white hover:bg-white/10">
                      {dict.cars.title}
                    </Link>
                    {categories.map((c) => (
                      <Link
                        key={c.id}
                        href={`/${lang}/search?category=${encodeURIComponent(c.slug)}`}
                        className="shrink-0 rounded-md px-2.5 py-1 hover:bg-white/10 hover:text-white"
                      >
                        {pick(lang, c.nameAr, c.nameEn)}
                      </Link>
                    ))}
                  </div>
              </div>
            </header>

            {/* A page whose root has data-wide lays out its own full-width sections */}
            <main className="mx-auto mb-12 min-h-[60vh] max-w-7xl px-4 py-6 has-[>[data-wide]]:mb-0 has-[>[data-wide]]:max-w-none has-[>[data-wide]]:p-0 md:py-8">
              {children}
            </main>

            <Footer lang={lang} dict={dict} settings={settings} />
            {whatsapp && <WhatsappButton href={whatsapp} label={dict.footer.whatsappChat} />}
          </CartProvider>
          </MyCarProvider>
        </DictProvider>
      </body>
    </html>
  );
}
