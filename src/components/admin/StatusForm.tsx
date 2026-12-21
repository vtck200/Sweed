"use client";
import { useState, useTransition } from "react";
import type { OrderStatus } from "@/generated/prisma/enums";

export function StatusForm({
  current,
  labels,
  action,
}: {
  current: OrderStatus;
  labels: Record<OrderStatus, string>;
  action: (status: OrderStatus) => Promise<void>;
}) {
  const [value, setValue] = useState<OrderStatus>(current);
  const [pending, start] = useTransition();
  return (
    <div className="flex flex-wrap gap-2">
      <select className="input w-auto" value={value} onChange={(e) => setValue(e.target.value as OrderStatus)}>
        {(Object.keys(labels) as OrderStatus[]).map((s) => (
          <option key={s} value={s}>
            {labels[s]}
          </option>
        ))}
      </select>
      <button
        type="button"
        className="btn-dark"
        disabled={pending || value === current}
        onClick={() => {
          if (value === "CANCELLED" && !window.confirm("إلغاء الطلب؟ (استرجاع المبلغ يتم من لوحة ميسّر أو البنك)")) return;
          start(() => action(value));
        }}
      >
        {pending ? "…" : "تغيير الحالة"}
      </button>
    </div>
  );
}
