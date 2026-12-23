import type { Dict, Locale } from "@/lib/i18n";
import { COUNTRIES, MAKES } from "@/lib/vehicles";

/** Every make, grouped by country, for a make <select>. */
export function MakeOptions({ dict, locale }: { dict: Dict; locale: Locale }) {
  return COUNTRIES.map((k) => (
    <optgroup key={k} label={dict.cars[k]}>
      {MAKES.filter((m) => m.country === k).map((m) => (
        <option key={m.slug} value={m.slug}>
          {m[locale]}
        </option>
      ))}
    </optgroup>
  ));
}
