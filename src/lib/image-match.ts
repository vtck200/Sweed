// Matching photo file names to part numbers (pure; unit-tested).

/** "صور/52119-60904 (1).JPG" -> "صور5211960904 1": letters and digits only, part numbers without dashes. */
export function imageKey(path: string): string {
  return path
    .replace(/\.[a-z0-9]{2,5}$/i, "")
    .toUpperCase()
    .replace(/[^A-Z0-9]+/g, "");
}

/** File names that say the picture is the drawing / location of the part, shown after the photo. */
export function isDrawing(path: string): boolean {
  return /diagram|drawing|schema|location|رسم|مخطط|مكان/i.test(path.normalize("NFC"));
}
