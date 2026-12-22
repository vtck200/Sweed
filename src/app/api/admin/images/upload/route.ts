import { createHash } from "node:crypto";
import { prisma } from "@/lib/db";
import { isAdmin } from "@/lib/session";
import { sameOrigin } from "@/lib/rate-limit";
import { normalizeOem } from "@/lib/text";
import { allowedType, MAX_UPLOAD_BYTES, saveFile } from "@/lib/storage";

export const maxDuration = 60;

const fail = (error: string, status = 400) => Response.json({ ok: false, error }, { status });

/** Adds one photo to every product with this part number. Sending the same photo again does nothing. */
export async function POST(req: Request) {
  if (!(await sameOrigin(req)) || !(await isAdmin())) return Response.json({ ok: false }, { status: 403 });
  const fd = await req.formData().catch(() => null);
  const file = fd?.get("file");
  const oem = normalizeOem(String(fd?.get("oem") || ""));
  if (!(file instanceof File) || !file.size) return fail("الصورة فاضية");
  if (!allowedType(file.type, false) || file.size > MAX_UPLOAD_BYTES) return fail("نوع الصورة غير مدعوم أو حجمها كبير");
  const products = oem
    ? await prisma.product.findMany({
        where: { oemNormalized: oem },
        select: { id: true, images: { orderBy: { sortOrder: "asc" }, select: { url: true, sortOrder: true } } },
        take: 10,
      })
    : [];
  if (!products.length) return fail("رقم القطعة غير موجود في المتجر", 404);

  const drawing = fd?.get("drawing") === "1";
  const hash = createHash("sha256").update(Buffer.from(await file.arrayBuffer())).digest("hex").slice(0, 24);
  let added = 0;
  try {
    for (const p of products) {
      if (p.images.some((i) => i.url.includes(hash))) continue;
      const url = await saveFile(file, "products", `${p.id}/${hash}`);
      // Photo first, drawings last. Our own location drawings (/parts/X.png) also give way to a real photo.
      const isDrawing = (i: { url: string; sortOrder: number }) => i.sortOrder >= 100 || /^\/parts\/[^/]+\.png$/.test(i.url);
      const last = Math.max(-1, ...p.images.map((i) => i.sortOrder));
      const photos = p.images.filter((i) => !isDrawing(i));
      const sortOrder = drawing
        ? Math.max(99, last) + 1
        : photos.length
          ? Math.max(...photos.map((i) => i.sortOrder)) + 1
          : Math.min(0, ...p.images.map((i) => i.sortOrder)) - (p.images.length ? 1 : 0);
      await prisma.productImage.create({ data: { productId: p.id, url, sortOrder } });
      added++;
    }
  } catch (e) {
    console.error("[bulk-image]", e);
    return fail("تعذر حفظ الصورة", 500);
  }
  return Response.json({ ok: true, added });
}
