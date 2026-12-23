import Link from "next/link";
import type { ReactNode } from "react";
import { CopyButton } from "@/components/CopyButton";
import { Logo } from "@/components/Logo";
import { COMMERCIAL_REGISTRATION, PAYMENTS, SHIPPING, SOCIAL, type Brand } from "@/lib/footer";
import type { getDict } from "@/lib/i18n";
import { whatsappLink } from "@/lib/phone";
import type { StoreSettings } from "@/lib/settings";

type Lang = "ar" | "en";

export function Footer({ lang, dict, settings }: { lang: Lang; dict: ReturnType<typeof getDict>; settings: StoreSettings }) {
  const f = dict.footer;
  const whatsapp = settings.storePhone ? whatsappLink(settings.storePhone) : null;
  const cr = COMMERCIAL_REGISTRATION;
  return (
    <footer className="border-t border-line bg-card text-sm">
      <div className="mx-auto grid max-w-7xl gap-x-10 gap-y-8 px-4 py-10 sm:grid-cols-2 lg:grid-cols-[1.2fr_1fr_1.35fr_1.35fr]">
        <div className="space-y-5">
          <div className="space-y-2">
            <Logo lang={lang} />
            <p className="text-muted">{dict.brand.tagline}</p>
          </div>
          <Social lang={lang} title={f.follow} />
        </div>

        <Column title={f.contact}>
          <div className="space-y-2">
            {settings.storePhone &&
              (whatsapp ? (
                <a href={whatsapp} target="_blank" rel="noreferrer" className="block text-muted hover:underline">
                  {f.whatsapp} <span className="num">{settings.storePhone}</span>
                </a>
              ) : (
                <p className="num text-muted">{settings.storePhone}</p>
              ))}
            {settings.storeEmail && <p className="text-muted">{settings.storeEmail}</p>}
            <Link href={`/${lang}/policies`} className="block text-muted underline-offset-4 hover:underline">
              {dict.nav.policies}
            </Link>
          </div>
        </Column>

        <Column title={f.shipping}>
          <Brands lang={lang} brands={SHIPPING} />
        </Column>

        <Column title={f.payments}>
          <Brands lang={lang} brands={PAYMENTS.filter((b) => !b.off)}>
            <li className="grid h-10 place-items-center rounded-lg border border-line px-3 text-xs font-semibold">{f.bankTransfer}</li>
          </Brands>
        </Column>
      </div>

      <div className="border-t border-line">
        {/* Phones: room at the end for the floating WhatsApp button */}
        <div className="mx-auto flex max-w-7xl flex-col gap-4 px-4 pb-20 pt-5 text-xs text-muted sm:flex-row sm:flex-wrap sm:items-center sm:justify-between sm:pe-24 sm:pb-5">
          {cr.number && (
            <div className="flex flex-wrap items-center gap-x-3 gap-y-2">
              <p>
                {f.commercialRegistration}: <span className="num text-sm font-semibold text-ink">{cr.number}</span>
              </p>
              <CopyButton text={cr.number} label={f.copy} doneLabel={f.copied} />
              {cr.lookupUrl && (
                <a href={cr.lookupUrl} target="_blank" rel="noreferrer" className="py-1 text-signal-dark underline underline-offset-4">
                  {f.checkRegistration}
                </a>
              )}
            </div>
          )}
          {settings.vatNumber && (
            <p>
              {f.vat}: <span className="num">{settings.vatNumber}</span>
            </p>
          )}
          <p>
            © <span className="num">{new Date().getFullYear()}</span> {dict.brand.name}. {f.rights}
          </p>
        </div>
      </div>
    </footer>
  );
}

function Column({ title, children }: { title: string; children: ReactNode }) {
  return (
    <div className="space-y-3">
      <h2 className="font-semibold">{title}</h2>
      {children}
    </div>
  );
}

/** Same-size tiles; each logo gets about the same area, so a long name doesn't look bigger than a short one. */
function Brands({ lang, brands, children }: { lang: Lang; brands: Brand[]; children?: ReactNode }) {
  return (
    <ul className="flex flex-wrap gap-2">
      {brands.map((b) => {
        const width = Math.min(62, Math.sqrt(900 * b.ratio));
        return (
          <li key={b.file} className="grid h-10 w-20 place-items-center rounded-lg border border-line bg-white">
            {/* eslint-disable-next-line @next/next/no-img-element -- small local files, already sized */}
            <img src={`/brands/${b.file}`} alt={b.name[lang]} width={Math.round(width)} height={Math.round(width / b.ratio)} loading="lazy" />
          </li>
        );
      })}
      {children}
    </ul>
  );
}

function Social({ lang, title }: { lang: Lang; title: string }) {
  const accounts = SOCIAL.filter((s) => s.url);
  if (!accounts.length) return null;
  return (
    <div className="space-y-2">
      <h2 className="font-semibold">{title}</h2>
      <ul className="flex flex-wrap gap-2">
        {accounts.map((s) => (
          <li key={s.name.en}>
            <a
              href={s.url!}
              target="_blank"
              rel="noreferrer"
              aria-label={s.name[lang]}
              title={s.name[lang]}
              className="grid h-10 w-10 place-items-center rounded-full border border-line hover:border-signal hover:text-signal-dark"
            >
              <svg viewBox="0 0 24 24" className="h-4.5 w-4.5" fill="currentColor" aria-hidden>
                <path d={s.icon} />
              </svg>
            </a>
          </li>
        ))}
      </ul>
    </div>
  );
}
