/**
 * Browser only. Makes a photo small enough for the web (longest side 1400px, usually under 300 KB)
 * before it leaves the device, so even 10 MB phone photos upload quickly.
 */
export async function shrinkImage(file: File, max = 1400): Promise<File> {
  const ready = /^image\/(jpeg|png|webp)$/.test(file.type);
  if (ready && file.size < 250_000) return file;
  const bitmap = await createImageBitmap(file).catch(() => null);
  if (!bitmap) {
    if (ready) return file;
    throw new Error("المتصفح ما قدر يفتح هذي الصورة");
  }
  const scale = Math.min(1, max / Math.max(bitmap.width, bitmap.height));
  const canvas = document.createElement("canvas");
  canvas.width = Math.max(1, Math.round(bitmap.width * scale));
  canvas.height = Math.max(1, Math.round(bitmap.height * scale));
  const ctx = canvas.getContext("2d")!;
  ctx.fillStyle = "#fff"; // transparent PNGs get a white background
  ctx.fillRect(0, 0, canvas.width, canvas.height);
  ctx.drawImage(bitmap, 0, 0, canvas.width, canvas.height);
  bitmap.close();
  const toBlob = (type: string) => new Promise<Blob | null>((r) => canvas.toBlob(r, type, 0.85));
  let blob = await toBlob("image/webp");
  if (blob?.type !== "image/webp") blob = await toBlob("image/jpeg"); // older Safari can't write WebP
  canvas.width = canvas.height = 0; // free memory early on phones
  if (!blob) return file;
  if (ready && blob.size >= file.size && scale === 1) return file;
  const ext = blob.type === "image/webp" ? ".webp" : ".jpg";
  return new File([blob], file.name.replace(/\.\w+$/, "") + ext, { type: blob.type });
}
