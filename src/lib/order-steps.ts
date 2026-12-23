import type { OrderStatus } from "@/generated/prisma/enums";

export const ORDER_STEPS = ["paid", "preparing", "shipping", "delivered"] as const;

/**
 * How many steps are done; the next one is the current step, except before payment, when none is.
 * Null for a cancelled order, which has no line.
 */
export function orderProgress(status: OrderStatus): { done: number; current: number | null } | null {
  switch (status) {
    case "CANCELLED":
      return null;
    case "PENDING_PAYMENT":
    case "AWAITING_TRANSFER":
    case "TRANSFER_SUBMITTED":
      return { done: 0, current: null };
    case "PAID":
    case "PROCESSING":
      return { done: 1, current: 1 };
    case "SHIPPED":
      return { done: 2, current: 2 };
    case "DELIVERED":
      return { done: 4, current: null };
  }
}
