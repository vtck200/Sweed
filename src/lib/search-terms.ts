// Search words: other names for the same part, plurals / "ال", and spelling correction.
// Pure (no database), so it can be tested on its own.
import { normalizeSearch } from "./text";
import { MAKES } from "./vehicles";

/**
 * Words customers use for the same thing; the first is the one the catalog uses most.
 * To teach the search a new name, add it to the right line (any spelling of أ/ا and ة/ه works).
 */
const SAME_WORDS = [
  // الفرامل
  ["فحمات", "فحمة", "قماش", "قماشات", "أقمشة", "سفايف", "سفيفة", "تيل"],
  ["هوب", "هوبات", "ديسك", "ديسكات", "دسكات", "قرص", "أقراص"],
  ["فرامل", "بريك", "بريكات"],
  // المكينة والكهرباء
  ["فلتر", "فلاتر", "فلترات", "صفاية", "صفايات"],
  ["بوجي", "بواجي", "بوجيه", "بوجيهات", "بوجيات", "بلكات"],
  ["كويل", "كويلات"],
  ["دينمو", "دينامو", "دنمو", "دينموات", "مولد"],
  ["رديتر", "راديتر", "رديتير", "راديتير", "لديتر", "رديترات"],
  ["طرمبة", "طرمبات", "طرنبة", "ترمبة", "طلمبة", "مضخة", "مضخات"],
  ["سير", "سيور", "قايش", "قوايش", "قشاط"],
  ["ثرموستات", "ثيرموستات", "ترموستات"],
  ["كمبروسر", "كمبرسور", "كمبروسور", "كمبريسور", "كمبريسر", "كمبرسر"],
  ["حساس", "حساسات", "سنسر", "سنسور", "سنسرات"],
  ["مكينة", "ماكينة", "مكاين", "محرك"],
  ["قير", "جير", "قيربوكس", "جيربوكس"],
  ["بلف", "بلوف", "صباب", "صبابات"],
  ["كرسي", "كراسي"],
  ["شكمان", "اشكمان", "شكمانات", "عادم"],
  ["ماء", "موية", "مويا", "ماي"],
  ["هواء", "هوا", "هوى"],
  ["وقود", "بنزين"],
  ["زيت", "زيوت"],
  // العفشة
  ["مساعد", "مساعدات"],
  ["عكس", "عكوس", "أكس", "أكسات"],
  // الهيكل والإضاءة
  ["صدام", "صدامات", "دعامية", "دعاميات", "بمبر"],
  ["شبك", "شبوك", "جريل"],
  ["كبوت", "كبود", "كبابيت"],
  ["رفرف", "رفارف"],
  ["شمعة", "شمعات", "شموع"],
  ["اسطب", "اسطبات", "سطب", "سطبات", "اصطب", "اصطبات", "ستوب", "ستوبات"],
  ["كشاف", "كشافات"],
  ["مساحة", "مساحات", "ماسحة", "ماسحات"],
  ["ربلة", "ربلات"],
  ["جلدة", "جلود", "جوان", "جوانات"],
  // المكان
  ["أمامي", "أمامية", "قدام", "قدامي"],
  ["خلفي", "خلفية", "ورا", "وراء"],
].map((g) => g.map(normalizeSearch));

/** General words that cover several parts. */
const COVERS: Record<string, string[]> = {
  نور: ["شمعه", "اسطب", "كشاف"],
  انوار: ["شمعه", "اسطب", "كشاف"],
};

/** Names of the same make ("تيوتا", "تويوتا", "toyota"), from vehicles-data.ts. */
const MAKE_NAMES = MAKES.map((m) => [m.ar, m.en, ...m.also].map(normalizeSearch).filter((n) => /^\p{L}{3,}$/u.test(n)));

const sameWords = new Map([...MAKE_NAMES, ...SAME_WORDS].flatMap((g) => g.map((w) => [w, g] as const)));
const vehicleWords = new Set(
  MAKES.flatMap((m) => [m.en, m.ar, ...m.also, ...m.models.flatMap((x) => [x.en, x.ar])])
    .flatMap((n) => lettersOnly(normalizeSearch(n)))
    .filter((w) => w.length >= 3),
);

function lettersOnly(text: string): string[] {
  return text.split(/[^\p{L}\p{N}]+/u).filter((w) => w && !/\p{N}/u.test(w));
}

/** "للكامري" -> "كامري", "الصدام" -> "صدام". Car names that start this way (بالينو) stay whole. */
function withoutArticle(word: string): string {
  if (vehicleWords.has(word)) return word;
  return word.replace(/^(?:وال|بال|كال|فال|لل|ال)(?=.{3})/, "");
}

export type WordMatch = {
  /** Match anywhere in the text. */
  anywhere: string[];
  /** Match only at the start of a word, so "تيل" doesn't find "ستيل". Three letters or fewer must be the whole word ("اكس" is not "اكسجين"). */
  wordStart: string[];
};

/** Everything that counts as a match for one (normalized) query word. */
export function expandWord(word: string): WordMatch {
  const bare = withoutArticle(word);
  const stem = bare.replace(/(?:ات|يه|ه)$/, "");
  const anywhere = new Set([word, bare]);
  if (stem.length >= 4 && !vehicleWords.has(bare)) anywhere.add(stem);
  const same = sameWords.get(bare) ?? COVERS[bare] ?? [];
  return { anywhere: [...anywhere], wordStart: same.filter((w) => !anywhere.has(w)) };
}

// ---------- Spelling ----------
/** Letters people mix up, and long vowels they drop or add, count as half a mistake. */
const MIXED_UP = new Set(["ضظ", "ذد", "ذز", "ثت", "ثس", "صس", "طت", "قغ", "قج"].flatMap((p) => [p, p[1] + p[0]]));
const gap = (c: string) => ("اوي".includes(c) ? 0.5 : 1);

export function spellingDistance(a: string, b: string): number {
  const d: number[][] = [[0]];
  for (let i = 1; i <= a.length; i++) d[i] = [d[i - 1][0] + gap(a[i - 1])];
  for (let j = 1; j <= b.length; j++) d[0][j] = d[0][j - 1] + gap(b[j - 1]);
  for (let i = 1; i <= a.length; i++) {
    for (let j = 1; j <= b.length; j++) {
      const [x, y] = [a[i - 1], b[j - 1]];
      const swap = x === y ? 0 : MIXED_UP.has(x + y) ? 0.5 : 1;
      d[i][j] = Math.min(d[i - 1][j] + gap(x), d[i][j - 1] + gap(y), d[i - 1][j - 1] + swap);
      if (i > 1 && j > 1 && x === b[j - 2] && a[i - 2] === y) d[i][j] = Math.min(d[i][j], d[i - 2][j - 2] + 1);
    }
  }
  return d[a.length][b.length];
}

const allowedMistakes = (length: number) => (length >= 8 ? 2 : length >= 4 ? 1 : length === 3 ? 0.5 : 0);

/** How many products use each word. */
export type Vocabulary = Map<string, number>;

export function buildVocabulary(texts: Iterable<string>): Vocabulary {
  const vocabulary: Vocabulary = new Map();
  for (const text of texts) {
    for (const w of new Set(lettersOnly(text))) if (w.length >= 3) vocabulary.set(w, (vocabulary.get(w) ?? 0) + 1);
  }
  return vocabulary;
}

/**
 * Fixes the misspelled words of a query that found nothing. Returns null when there is nothing to fix.
 * Known words are never touched: a car or part we don't sell must not turn into a different one.
 */
export function correctSpelling(query: string, vocabulary: Vocabulary): string | null {
  const catalog = [...vocabulary.keys()];
  const inCatalog = (w: string) => {
    const { anywhere, wordStart } = expandWord(w);
    return catalog.some((c) => anywhere.some((v) => c.includes(v)) || wordStart.some((v) => (v.length <= 3 ? c === v : c.startsWith(v))));
  };
  const candidates = new Set([...catalog, ...sameWords.keys(), ...vehicleWords]);
  let changed = false;
  const words = normalizeSearch(query).split(" ").map((word) => {
    const bare = withoutArticle(word);
    if (/[^\p{L}]/u.test(bare) || vehicleWords.has(bare) || sameWords.has(bare) || bare in COVERS || inCatalog(word)) return word;
    let best = { word, distance: allowedMistakes(bare.length), uses: -1 };
    for (const candidate of candidates) {
      if (Math.abs(candidate.length - bare.length) > 4) continue;
      const distance = spellingDistance(bare, candidate);
      const uses = vocabulary.get(candidate) ?? 0;
      if (distance < best.distance || (distance === best.distance && uses > best.uses)) best = { word: candidate, distance, uses };
    }
    if (best.word !== word) changed = true;
    return best.word;
  });
  return changed ? words.join(" ") : null;
}
