// Home page: the parts offered in the "my car is…" sentence and the photo of each category.
// Photos are cut-outs of real catalogue photos, in public/home. Oils have no photo in the catalogue, so theirs is a drawing.

/** `label` completes the sentence; `q` is what gets searched (empty: every part for the car). */
export type SentencePart = { id: string; photo: string; label: { ar: string; en: string }; q: { ar: string; en: string } };

const photo = (name: string) => `/home/${name}.webp`;
const part = (id: string, ar: string, en: string, q: string): SentencePart => ({
  id,
  photo: photo(id),
  label: { ar, en },
  q: { ar, en: q },
});

export const SENTENCE_PARTS: SentencePart[] = [
  part("headlight", "شمعة أمامية", "a headlight", "headlight"),
  part("tail-light", "اسطب خلفي", "a tail light", "tail light"),
  part("bumper", "صدام أمامي", "a front bumper", "front bumper"),
  part("grille", "شبك", "a grille", "grille"),
  part("fender", "رفرف", "a fender", "fender"),
  part("brake-pads", "فحمات", "brake pads", "brake pads"),
  part("oil-filter", "فلتر زيت", "an oil filter", "oil filter"),
  part("air-filter", "فلتر هواء", "an air filter", "engine air filter"),
  part("cabin-filter", "فلتر مكيف", "a cabin filter", "cabin air filter"),
  part("alternator", "دينمو", "an alternator", "alternator"),
  part("compressor", "كمبروسر مكيف", "an A/C compressor", "compressor"),
  part("water-pump", "طرمبة ماء", "a water pump", "water pump"),
  part("belt", "سير مكينة", "an engine belt", "engine belt"),
  part("shock", "مساعد", "a shock absorber", "shock absorber"),
  { id: "any", photo: photo("alternator"), label: { ar: "أي قطعة", en: "any part" }, q: { ar: "", en: "" } },
];

/** By category slug. */
const CATEGORY_PHOTOS: Record<string, string> = {
  "شمعات-واسطبات": photo("headlight"),
  "صدامات-وشبوك": photo("grille"),
  "كبوت-ورفارف": photo("fender"),
  "فرامل": photo("brake-pads"),
  "فلاتر": photo("cabin-filter"),
  "فلاتر-h": photo("cabin-filter"),
  "كهرباء-واشعال": photo("alternator"),
  "محرك": photo("belt"),
  "تبريد": photo("compressor"),
  "تعليق-ومحاور": photo("shock"),
  "مساحات": photo("wiper"),
  "زيوت-وسوايل": "/home/oil.svg",
};

/** A category added later has no photo here, and its card shows the plain part icon. */
export const categoryPhoto = (slug: string) => CATEGORY_PHOTOS[slug] ?? null;
