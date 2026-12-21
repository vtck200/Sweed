"use client";
import { useRef, useState, useTransition } from "react";
import { addImageUrl, deleteProductImage, makeImagePrimary, uploadProductImages } from "../../../actions";

/** Resizes large photos in the browser before upload (keeps uploads under the 4 MB limit). */
async function shrink(file: File): Promise<File> {
  if (!file.type.startsWith("image/") || file.size < 900_000) return file;
  const bitmap = await createImageBitmap(file).catch(() => null);
  if (!bitmap) return file;
  const scale = Math.min(1, 1600 / Math.max(bitmap.width, bitmap.height));
  const canvas = document.createElement("canvas");
  canvas.width = Math.round(bitmap.width * scale);
  canvas.height = Math.round(bitmap.height * scale);
  canvas.getContext("2d")!.drawImage(bitmap, 0, 0, canvas.width, canvas.height);
  const blob = await new Promise<Blob | null>((r) => canvas.toBlob(r, "image/webp", 0.86));
  return blob ? new File([blob], file.name.replace(/\.\w+$/, ".webp"), { type: "image/webp" }) : file;
}

export function ImageManager({ productId, images }: { productId: string; images: { id: string; url: string }[] }) {
  const [pending, start] = useTransition();
  const [msg, setMsg] = useState<string | null>(null);
  const urlRef = useRef<HTMLInputElement>(null);

  return (
    <section className="card space-y-4 p-5">
      <h2 className="font-semibold">الصور</h2>
      <div className="flex flex-wrap gap-3">
        {images.map((img, i) => (
          <div key={img.id} className="group relative h-28 w-28 overflow-hidden rounded-lg border border-line bg-white">
            {/* eslint-disable-next-line @next/next/no-img-element */}
            <img src={img.url} alt="" className="h-full w-full object-contain" />
            {i === 0 && <span className="absolute start-1 top-1 rounded bg-ink px-1.5 text-[10px] text-white">الرئيسية</span>}
            <div className="absolute inset-x-0 bottom-0 flex justify-between bg-ink/80 p-1 text-[11px] text-white opacity-0 transition group-hover:opacity-100">
              {i > 0 ? (
                <button type="button" onClick={() => start(() => makeImagePrimary(img.id))}>رئيسية</button>
              ) : <span />}
              <button type="button" className="text-red-300" onClick={() => confirm("حذف الصورة؟") && start(() => deleteProductImage(img.id))}>
                حذف
              </button>
            </div>
          </div>
        ))}
        {images.length === 0 && <p className="text-sm text-muted">ما فيه صور.</p>}
      </div>
      <div className="flex flex-wrap items-center gap-3">
        <label className="btn-dark cursor-pointer">
          {pending ? "جاري الرفع…" : "رفع صور"}
          <input
            type="file"
            accept="image/jpeg,image/png,image/webp"
            multiple
            className="sr-only"
            disabled={pending}
            onChange={(e) => {
              const files = Array.from(e.target.files ?? []);
              e.target.value = "";
              if (!files.length) return;
              start(async () => {
                const fd = new FormData();
                for (const f of files) fd.append("files", await shrink(f));
                const res = await uploadProductImages(productId, fd);
                setMsg(res?.error ?? res?.ok ?? null);
              });
            }}
          />
        </label>
        <div className="flex flex-1 gap-2">
          <input ref={urlRef} dir="ltr" placeholder="أو الصق رابط صورة https://…" className="input min-w-0" />
          <button
            type="button"
            className="btn-ghost"
            disabled={pending}
            onClick={() =>
              start(async () => {
                const fd = new FormData();
                fd.set("url", urlRef.current?.value ?? "");
                const res = await addImageUrl(productId, fd);
                setMsg(res?.error ?? res?.ok ?? null);
                if (res?.ok && urlRef.current) urlRef.current.value = "";
              })
            }
          >
            إضافة
          </button>
        </div>
      </div>
      {msg && <p className="text-sm text-muted">{msg}</p>}
    </section>
  );
}
