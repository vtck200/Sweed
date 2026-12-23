// Search words: other names for the same part, everyday phrasing, and spelling correction.
// Pure (no database), so it can be tested on its own.
import { normalizeSearch } from "./text";
import { MAKES } from "./vehicles";

/**
 * One line per thing: every name customers use for it, the catalog's name first.
 * To teach the search a new name, add it to the right line. Regular plurals (ات، ين) are understood already.
 */
const SAME_WORDS = [
  // الفرامل
  "فحمات فحمة قماش قماشات أقمشة سفايف سفيفة تيل",
  "هوب هوبات ديسك ديسكات دسك دسكات قرص أقراص disc disk rotor",
  "brake break",
  // المكينة والكهرباء
  "فلتر فلاتر صفاية صفايات filter",
  "بوجي بواجي بوجيه بوجيهات بلك بلكات",
  "كويل كويلات كوايل coil",
  "دينمو دينامو دنمو مولد alternator",
  "رديتر راديتر رديتير راديتير لديتر رادياتير radiator",
  "طرمبة طرمبات طرنبة ترمبة طلمبة مضخة مضخات pump",
  "سير سيور قايش قوايش قشاط belt",
  "ثرموستات ثيرموستات ترموستات thermostat",
  "كمبروسر كمبرسور كمبروسور كمبريسور كمبريسر كمبرسر كومبريسور compressor",
  "حساس حساسات سنسر سنسور sensor",
  "مكينة ماكينة مكاين محرك engine",
  "قير جير قيربوكس جيربوكس",
  "بلف بلوف صباب صبابات",
  "كرسي كراسي",
  "شكمان اشكمان عادم",
  "ماء موية مويا ماي",
  "هواء هوا هوى اير",
  "وقود بنزين",
  "زيت زيوت اويل oil",
  "مكيف مكيفات تكييف كبينة مقصورة cabin",
  "a/c ac",
  // العفشة
  "مساعد مساعدات",
  "رمان رمانة بلي بلية بليات بيرنق bearing",
  "عكس عكوس أكس أكسات axle driveshaft",
  // الهيكل والإضاءة
  "صدام صدامات دعامية دعاميات بمبر bumper",
  "شبك شبوك جريل قريل grille",
  "كبوت كبود hood bonnet",
  "رفرف رفارف fender",
  "شمعة شمعات شموع هيدلايت", // not "headlight": spark plugs are شمعات too
  "headlight headlamp",
  "اسطب اسطبات سطب سطبات اصطب اصطبات ستوب ستوبات",
  "كشاف كشافات",
  "مساحة مساحات ماسحة ماسحات وايبر wiper",
  "ربلة ربلات",
  "جلدة جلود جوان جوانات",
  "علامة شعار لوقو",
  // قطع معروفة حتى لو ما هي في المتجر: عشان ما يصححها البحث لقطعة ثانية
  "بطارية بطاريات battery",
  "سلف ستارتر استارتر starter",
  "كفر كفرات إطار إطارات تاير تايرات tire tyre",
  "جنط جنوط rim",
  "مراية مرايا مرآة mirror",
  "دركسون دركسيون steering",
  "مقص مقصات",
  "بخاخ بخاخات رشاش رشاشات",
  "كليبر كلبر",
  "مروحة مراوح",
  "كلتش كلاتش clutch",
  "ثروتل",
  "طبلون",
  "باب أبواب door",
  "زجاج قزاز",
  "مقبض مقابض",
  "ياي يايات",
  "دبة دبات",
  "طنبورة طنابير",
  "مقعد مقاعد مرتبة مراتب seat",
  "شاشة شاشات",
  "فيوز فيوزات",
  "دواسة دواسات دعاسة دعاسات",
  "سماعة سماعات",
  "هوز هوزات خرطوم خراطيم",
  "ليات",
  "قفل أقفال",
  "مفتاح مفاتيح ريموت",
  "حزام أحزمة",
];

/** Where the part goes. These describe a part but never name one. */
const PLACES = [
  "أمامي أمامية قدام قدامي فرونت front",
  "خلفي خلفية ورا وراء باك rear back",
  "يمين يمنى right",
  "يسار يسرى شمال left",
  "سفلي سفلية تحت lower",
  "سائق سواق driver",
  "راكب ركاب passenger",
  "أصلي أصلية genuine",
];

/** General words that cover several parts. */
const COVERS = [
  { said: "فرامل بريك بريكات", means: "فرامل فحمات هوب" },
  { said: "نور أنوار لمبة لمبات ليت ليتات لايت لايتات مصباح مصابيح إضاءة", means: "شمعة اسطب كشاف" },
];

/** Names of more than one word, and what the catalog calls them. */
const PHRASES: [RegExp, string][] = [
  [/ غطاء? (?:ال)?(?:مكينه|ماكينه|محرك) /g, " كبوت "],
  [/ فوق لايت(?:ات)? /g, " كشاف ضباب "],
  [/ هيد لايت(?:ات)? /g, " شمعة "],
  [/ بريك باد(?:ات)? /g, " فحمات "],
  [/ سبارك(?: بلك(?:ات)?)? /g, " بوجي "],
  [/ (?:وتر|ووتر) بمب /g, " طرمبة ماء "],
  [/ (?:drive shafts?|cv axles?) /g, " axle "],
  [/ (?:ac|a\/c) filters? /g, " cabin filter "],
];

/** Words people add around what they want ("ابي سعر قطع غيار ... لو سمحت"). They are not searched for. */
const FILLER = new Set(
  words(
    `ابي ابغى ابغا ابقى نبي نبغى بغيت اريد احتاج محتاج ادور ودي ممكن لو سمحت سمحتوا هل عندكم عندك يوجد موجود متوفر فيه في من على مع او
     كم بكم سعر اسعار السعر حق حقت حقة حقات مال مالت تبع تبعت نوع موديل موديلات سيارة سيارتي سيارات قطع قطعة قطعه غيار جديد جديدة شراء جهة
     the a an of for my and with i need want buy price car part parts spare model`,
  ),
);

function words(text: string): string[] {
  return normalizeSearch(text).split(" ");
}
function lettersOnly(text: string): string[] {
  return text.split(/[^\p{L}\p{N}]+/u).filter((w) => w && !/\p{N}/u.test(w));
}

const sameWords = new Map<string, string[]>();
/** How a word is properly written: "شمعه" -> "شمعة". */
const written = new Map<string, string>();

for (const line of [...SAME_WORDS, ...PLACES]) {
  const group = words(line);
  for (const w of group) sameWords.set(w, group);
}
for (const { said, means } of COVERS) for (const w of words(said)) sameWords.set(w, words(means));
// Names of the same make ("تيوتا", "تويوتا", "toyota") come from vehicles-data.ts.
const makeWords = new Set<string>();
for (const m of MAKES) {
  const group = [m.ar, m.en, ...m.also].map(normalizeSearch).filter((n) => /^\p{L}{3,}$/u.test(n));
  for (const w of group) {
    if (!sameWords.has(w)) sameWords.set(w, group);
    makeWords.add(w);
  }
}
const placeWords = new Set(PLACES.flatMap(words));
const carNames = MAKES.flatMap((m) => [m.ar, m.en, ...m.also, ...m.models.flatMap((x) => [x.ar, x.en])]);
const carWords = new Set(carNames.flatMap((n) => lettersOnly(normalizeSearch(n))).filter((w) => w.length >= 3));
for (const w of [...SAME_WORDS, ...PLACES, ...COVERS.map((c) => c.said), ...carNames].flatMap((n) => n.split(/[\s()/]+/))) {
  if (!written.has(normalizeSearch(w))) written.set(normalizeSearch(w), w);
}

const isKnownName = (w: string) => sameWords.has(w) || carWords.has(w);

/** "للكامري" -> "كامري", "الصدام" -> "صدام", "وفحمات" -> "فحمات". Names that start this way (بالينو) stay whole. */
function withoutArticle(word: string): string {
  if (isKnownName(word)) return word;
  const rest = word.replace(/^(?:[وبفك]?ال|لل)(?=.{3})/, "");
  if (rest !== word) return rest;
  return /^[ولبف]/.test(word) && isKnownName(word.slice(1)) ? word.slice(1) : word;
}

/** The names of what a word means, or none when it isn't in the lists above. */
function otherNames(bare: string): string[] {
  if (carWords.has(bare) && !sameWords.has(bare)) return [];
  return sameWords.get(bare) ?? sameWords.get(bare.replace(/(?:ات|ين|يه|ه|s)$/, "")) ?? [];
}

/** The words to search for: no punctuation, no filler, and phrases read as the catalog's name. */
export function queryWords(query: string): string[] {
  let text = normalizeSearch(query)
    .replace(/پ/g, "ب")
    .replace(/چ/g, "ج")
    .replace(/ڤ/g, "ف")
    .replace(/ک/g, "ك")
    .replace(/ی/g, "ي")
    .replace(/([ء-ي])((?:19|20)\d{2})(?!\d)/g, "$1 $2") // "كامري2015"
    .replace(/((?:19|20)\d{2})\s*[-–]\s*((?:19|20)\d{2})(?!\d)/g, "$1 $2") // "2018-2022"
    .replace(/([ء-ي])[-_/+.]+(?=[ء-ي])/g, "$1 ")
    .replace(/[\s،؛؟!?"'«»()[\]*&|]+/g, " ");
  text = ` ${text} `;
  for (const [phrase, name] of PHRASES) text = text.replace(phrase, name);
  const all = text
    .split(" ")
    .map((w) => w.replace(/^[^\p{L}\p{N}]+|[^\p{L}\p{N}]+$/gu, ""))
    .filter(Boolean);
  // "جيب لاندكروزر": people call any SUV a jeep.
  const wanted = all.filter((w) => !FILLER.has(w) && !(w === "جيب" && all.some((x) => x !== w && isCarWord(x))));
  return (wanted.length ? wanted : all).slice(0, 6);
}

/** A part number typed on its own or among other words. "camry 2015" and "land cruiser 200" are not. */
export function hasPartNumber(query: string): boolean {
  return normalizeSearch(query)
    .replace(/(?:19|20)\d{2}\s*[-–]\s*(?:19|20)\d{2}/g, " ")
    .split(" ")
    .some((w) => {
      const digits = w.replace(/\D/g, "").length;
      return digits >= 5 || (digits >= 3 && /[a-z]/.test(w) && w.length >= 6);
    });
}

// ---------- Matching ----------
const escapeRegex = (s: string) => s.replace(/[\\^$.*+?()[\]{}|]/g, "\\$&");

/**
 * A regular expression (for PostgreSQL and JavaScript) that finds a word in a product's search text, under any of its names.
 * Typed words of four letters or more match anywhere ("كروزر" in "لاندكروزر"); shorter ones and other names only
 * where a word starts; names and numbers of three characters or fewer only as a whole word ("سير" is not "سيراميك").
 */
export function wordPattern(word: string): string {
  const bare = withoutArticle(word);
  const names = otherNames(bare);
  const anywhere: string[] = [];
  const start: string[] = [];
  const whole: string[] = [];
  if (/^\d{1,3}$/.test(bare)) whole.push(bare); // "لاندكروزر 200" is not one from 2000
  else if (/^[\p{L}/]{1,3}$|^[\d.]{1,4}$/u.test(bare)) {
    if (!names.includes(bare)) start.push(bare);
  } else {
    anywhere.push(bare);
    const stem = bare.replace(/(?:ات|يه|ه|s)$/, "");
    if (stem !== bare && stem.length >= 4 && !carWords.has(bare)) anywhere.push(stem);
  }
  for (const n of names) if (!anywhere.includes(n)) (n.length <= 3 ? whole : start).push(n);

  const list = (xs: string[]) => `(?:${xs.map(escapeRegex).join("|")})`;
  const atStart = [...(start.length ? [list(start)] : []), ...(whole.length ? [`${list(whole)}(?:[ )،,.:/-]|$)`] : [])];
  return [...anywhere.map(escapeRegex), ...(atStart.length ? [`(?:^|[ (/-])(?:[وبفك]?ال|لل|ل)?(?:${atStart.join("|")})`] : [])].join("|");
}

/** Matches Arabic product names that start with one of the searched parts, or null when no part is named. */
export function namePattern(query: string[]): string | null {
  const names = query.filter((w) => wordWeight(w) === 2).flatMap((w) => [withoutArticle(w), ...otherNames(withoutArticle(w))]);
  return names.length ? `^(?:ال)?(?:${[...new Set(names)].map(escapeRegex).join("|")})` : null;
}

export const isCarWord = (word: string) => carWords.has(withoutArticle(word)) || makeWords.has(withoutArticle(word));

/** What a word says about the wanted product: the part matters most, then the car; a place or a year says little. */
export function wordWeight(word: string): number {
  const bare = withoutArticle(word);
  if (/\d/.test(bare) || placeWords.has(bare)) return 0.5;
  return isCarWord(word) ? 1 : 2;
}

// ---------- Spelling ----------
const pairs = (list: string[]) => new Set(list.flatMap((p) => [p, p[1] + p[0]]));
/** Letters that sound or look alike. */
const ALIKE = pairs(["ضظ", "ضد", "ذد", "ذز", "ثت", "ثس", "صس", "طت", "قغ", "قج", "قك", "غج", "حه", "عا", "سز", "دت"]);
/** Neighbours on Arabic (phone and computer) and English keyboards. */
const NEIGHBOURS = pairs(
  ["ضصثقفغعهخحجد", "ضصقفغعهخحج", "شسيبلاتنمكط", "ظطذدزروة", "ءؤرىةوزظ", "qwertyuiop", "asdfghjkl", "zxcvbnm"].flatMap((row) =>
    [...normalizeSearch(row)].slice(1).map((c, i) => normalizeSearch(row)[i] + c),
  ),
);
const isVowel = (c: string) => "اويaeiou".includes(c);
const swapCost = (a: string, b: string) =>
  a === b ? 0 : ALIKE.has(a + b) || NEIGHBOURS.has(a + b) || (isVowel(a) && isVowel(b)) ? 0.5 : 1;
/** Dropping or adding a long vowel, or doubling a letter, is half a mistake. */
const gapCost = (s: string, i: number) => (isVowel(s[i]) || s[i] === s[i - 1] ? 0.5 : 1);

/** How many mistakes turn one word into the other. */
export function spellingDistance(a: string, b: string): number {
  const d: number[][] = [[0]];
  for (let i = 1; i <= a.length; i++) d[i] = [d[i - 1][0] + gapCost(a, i - 1)];
  for (let j = 1; j <= b.length; j++) d[0][j] = d[0][j - 1] + gapCost(b, j - 1);
  for (let i = 1; i <= a.length; i++) {
    for (let j = 1; j <= b.length; j++) {
      d[i][j] = Math.min(
        d[i - 1][j] + gapCost(a, i - 1),
        d[i][j - 1] + gapCost(b, j - 1),
        d[i - 1][j - 1] + swapCost(a[i - 1], b[j - 1]),
      );
      if (i > 1 && j > 1 && a[i - 1] === b[j - 2] && a[i - 2] === b[j - 1]) d[i][j] = Math.min(d[i][j], d[i - 2][j - 2] + 0.5);
    }
  }
  return d[a.length][b.length];
}

/** How many mistakes a word may have. Being less sure is fine when the result is only shown as a guess. */
const allowedMistakes = (length: number, guess: boolean) =>
  length < 3 ? 0 : length < 5 ? (guess ? 1 : 0.5) : length < 8 ? (guess ? 1.5 : 1) : guess ? 2 : 1.5;

/** The words products use: how many products have each, how it is written, and whether a product's name starts with it. */
export type Vocabulary = Map<string, { uses: number; written: string; isPart: boolean }>;

export function buildVocabulary(products: Iterable<{ nameAr: string; nameEn: string | null; searchText: string }>): Vocabulary {
  const vocabulary: Vocabulary = new Map();
  for (const p of products) {
    for (const w of new Set(lettersOnly(p.searchText).map(withoutArticle))) {
      if (w.length < 3) continue;
      const entry = vocabulary.get(w);
      if (entry) entry.uses++;
      else vocabulary.set(w, { uses: 1, written: written.get(w) ?? w, isPart: false });
    }
    for (const raw of lettersOnly(`${p.nameAr} ${p.nameEn ?? ""}`)) {
      const entry = vocabulary.get(normalizeSearch(raw));
      if (entry && entry.written === normalizeSearch(raw)) entry.written = raw.toLowerCase();
    }
    const part = vocabulary.get(withoutArticle(lettersOnly(normalizeSearch(p.nameAr))[0] ?? ""));
    if (part) part.isPart = true;
  }
  return vocabulary;
}

/**
 * Fixes the misspelled words of a query that found nothing ("كرولا", "فلترزيت"). Returns null when there is nothing to fix.
 * Known words are never touched: a car or part we don't sell must not turn into a different one.
 * A word next to a known one ("فاتر زيت"), or any word with `guess`, may be further from what it is changed to.
 */
export function correctSpelling(query: string, vocabulary: Vocabulary, guess = false): string | null {
  const catalog = [...vocabulary.keys()];
  const candidates = new Set([...catalog, ...sameWords.keys(), ...carWords].filter((w) => w.length >= 3 && !FILLER.has(w)));
  const isWord = (w: string) => isKnownName(w) || vocabulary.has(w);
  const write = (w: string) => written.get(w) ?? vocabulary.get(w)?.written ?? w;
  const isKnown = (word: string) => {
    const bare = withoutArticle(word);
    if (!/^\p{L}{3,}$/u.test(bare) || isKnownName(bare) || otherNames(bare).length) return true;
    const pattern = new RegExp(wordPattern(word));
    return catalog.some((w) => pattern.test(w));
  };

  const typed = queryWords(query);
  const known = typed.map(isKnown);
  const sure = !guess && !typed.some((w, i) => known[i] && wordWeight(w) >= 1);

  /** The word most likely meant, or null when nothing is close enough. */
  function nearest(bare: string): string | null {
    let best = { word: "", distance: Infinity, sameStart: false, uses: -1 };
    for (const candidate of candidates) {
      if (Math.abs(candidate.length - bare.length) > 3) continue;
      const { uses = 0, isPart = false } = vocabulary.get(candidate) ?? {};
      const sameStart = candidate[0] === bare[0];
      const isName = isPart || isKnownName(candidate);
      // Short words resemble many others, so on their own they only become a name of something.
      if (bare.length < 5 && !isName && (sure || guess || !uses)) continue;
      if (bare.length === 3 && !(sameStart && uses)) continue;
      const distance = spellingDistance(bare, candidate);
      if (bare.length === 3 && distance > 0.5 && candidate.length === 3) continue;
      if (distance > allowedMistakes(bare.length, !sure && isName && uses > 0)) continue;
      const better =
        best.distance - distance || Number(uses > 0) - Number(best.uses > 0) || Number(sameStart) - Number(best.sameStart) || uses - best.uses;
      if (better > 0) best = { word: candidate, distance, sameStart, uses };
    }
    return best.word || null;
  }

  function fix(word: string): string[] {
    const bare = withoutArticle(word);
    // Two words written as one ("فلترزيت").
    for (let i = 3; i <= bare.length - 3; i++) {
      const [first, second] = [bare.slice(0, i), withoutArticle(bare.slice(i))];
      if (isWord(first) && isWord(second)) return [first, second];
    }
    const best = nearest(bare);
    if (best) return [best];
    // Two words written as one, and one of them misspelled ("صدامكمري", "landcruser").
    for (let i = 4; i <= bare.length - 4; i++) {
      const [first, second] = [bare.slice(0, i), bare.slice(i)];
      const start = isWord(first) ? first : isWord(second) && nearest(first);
      const end = isWord(second) ? second : isWord(first) && nearest(second);
      if (start && end) return [start, end];
    }
    return [word];
  }

  const fixed = typed.flatMap((w, i) => (known[i] ? [w] : fix(w)));
  return fixed.join(" ") === typed.join(" ") ? null : fixed.map(write).join(" ");
}
