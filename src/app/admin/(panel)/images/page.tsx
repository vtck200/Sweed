import { prisma } from "@/lib/db";
import { PageHeader } from "@/components/admin/ui";
import { BulkImages } from "./BulkImages";

export default async function BulkImagesPage() {
  const [total, without] = await Promise.all([
    prisma.product.count(),
    prisma.product.count({ where: { images: { none: {} } } }),
  ]);
  return (
    <div className="max-w-4xl">
      <PageHeader title="رفع الصور بالجملة" />
      <p className="mb-4 text-sm text-muted">
        عندك <b className="num text-ink">{total.toLocaleString("en")}</b> قطعة، منها{" "}
        <b className="num text-ink">{without.toLocaleString("en")}</b> بدون صورة.
      </p>
      <BulkImages />
    </div>
  );
}
