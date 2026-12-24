import type { Dict, Locale } from "@/lib/i18n";
import { COUNTRIES, MAKES, isOpenMake } from "@/lib/vehicles";

/** Every make, grouped by country, for a make <select>. The ones that are not open yet can be seen but not chosen. */
export function MakeOptions({ dict, locale }: { dict: Dict; locale: Locale }) {
  return COUNTRIES.map((k) => (
    <optgroup key={k} label={dict.cars[k]}>
      {MAKES.filter((m) => m.country === k).map((m) => (
        <option key={m.slug} value={m.slug} disabled={!isOpenMake(m.slug)}>
          {isOpenMake(m.slug) ? m[locale] : `${m[locale]} (${dict.cars.comingSoon})`}
        </option>
      ))}
    </optgroup>
  ));
}
