import "server-only";
import { put, del } from "@vercel/blob";
import { mkdir, writeFile } from "node:fs/promises";
import path from "node:path";
import { randomUUID } from "node:crypto";

// Vercel Blob in production. Without BLOB_READ_WRITE_TOKEN (local dev) files
// go to public/uploads so the app still works end to end.

export const MAX_UPLOAD_BYTES = 4 * 1024 * 1024;

const EXT: Record<string, string> = {
  "image/jpeg": "jpg",
  "image/png": "png",
  "image/webp": "webp",
  "application/pdf": "pdf",
};

export function allowedType(type: string, allowPdf: boolean) {
  if (type === "application/pdf") return allowPdf;
  return type in EXT;
}

export async function saveFile(file: File, folder: "products" | "receipts", key: string = randomUUID()): Promise<string> {
  const ext = EXT[file.type];
  if (!ext) throw new Error("Unsupported file type");
  if (file.size > MAX_UPLOAD_BYTES) throw new Error("File too large");
  const name = `${folder}/${key}.${ext}`;

  if (process.env.BLOB_READ_WRITE_TOKEN) {
    const blob = await put(name, file, {
      access: "public",
      contentType: file.type,
      addRandomSuffix: false,
      allowOverwrite: true,
    });
    return blob.url;
  }
  if (process.env.VERCEL) throw new Error("BLOB_READ_WRITE_TOKEN is not configured");
  const dir = path.join(process.cwd(), "public", "uploads", folder);
  await mkdir(path.dirname(path.join(dir, key)), { recursive: true });
  await writeFile(path.join(process.cwd(), "public", "uploads", name), Buffer.from(await file.arrayBuffer()));
  return `/uploads/${name}`;
}

export async function deleteFile(url: string) {
  if (process.env.BLOB_READ_WRITE_TOKEN && url.includes(".blob.vercel-storage.com")) {
    await del(url).catch(() => {});
  }
}
