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
  const year = new Date().getFullYear();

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

            <footer className="border-t border-line bg-card">
              <div className="mx-auto grid max-w-7xl gap-8 px-4 py-10 text-sm md:grid-cols-3">
                <div className="space-y-2">
                  <Logo lang={lang} />
                  <p className="text-muted">{dict.brand.tagline}</p>
                </div>
                <div className="space-y-2">
                  <h2 className="font-semibold">{dict.footer.contact}</h2>
                  {settings.storePhone &&
                    (whatsappLink(settings.storePhone) ? (
                      <a href={whatsappLink(settings.storePhone)!} target="_blank" rel="noreferrer" className="block text-muted hover:underline">
                        {dict.footer.whatsapp} <span className="num">{settings.storePhone}</span>
                      </a>
                    ) : (
                      <p className="num text-muted">{settings.storePhone}</p>
                    ))}
                  {settings.storeEmail && <p className="text-muted">{settings.storeEmail}</p>}
                  <Link href={`/${lang}/policies`} className="block text-muted underline-offset-4 hover:underline">
                    {dict.nav.policies}
                  </Link>
                </div>
                <div className="space-y-2">
                  <h2 className="font-semibold">{dict.footer.payments}</h2>
                  <div className="flex flex-wrap gap-2 text-xs font-semibold text-ink-2">
                    {["mada", "VISA", "Mastercard", "Apple Pay", lang === "ar" ? "تحويل بنكي" : "Bank transfer"].map((m) => (
                      <span key={m} className="rounded-md border border-line px-2 py-1">
                        {m}
                      </span>
                    ))}
                  </div>
                  {settings.vatNumber && (
                    <p className="text-muted">
                      {dict.footer.vat}: <span className="num">{settings.vatNumber}</span>
                    </p>
                  )}
                </div>
              </div>
              <div className="border-t border-line py-4 text-center text-xs text-muted">
                © <span className="num">{year}</span> {dict.brand.name}. {dict.footer.rights}
              </div>
            </footer>
            {whatsapp && <WhatsappButton href={whatsapp} label={dict.footer.whatsappChat} />}
          </CartProvider>
          </MyCarProvider>
        </DictProvider>
      </body>
    </html>
  );
}
