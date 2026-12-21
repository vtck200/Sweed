import type { OrderStatus } from "@/generated/prisma/enums";

const TONE: Record<OrderStatus, string> = {
  PENDING_PAYMENT: "bg-gray-100 text-gray-700",
  AWAITING_TRANSFER: "bg-amber-100 text-amber-800",
  TRANSFER_SUBMITTED: "bg-amber-100 text-amber-800",
  PAID: "bg-sky-100 text-sky-800",
  PROCESSING: "bg-sky-100 text-sky-800",
  SHIPPED: "bg-emerald-100 text-emerald-800",
  DELIVERED: "bg-emerald-100 text-emerald-800",
  CANCELLED: "bg-red-100 text-red-700",
};

export function StatusBadge({ status, label }: { status: OrderStatus; label: string }) {
  return <span className={`inline-block rounded-full px-3 py-1 text-xs font-semibold ${TONE[status]}`}>{label}</span>;
}
