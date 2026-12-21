"use client";
import { useState } from "react";
import { useRouter } from "next/navigation";
import { useDict } from "@/components/store/DictProvider";

export function OrderActions({ kind, orderNumber }: { kind: "pay" | "receipt"; orderNumber: number }) {
  const { dict } = useDict();
  const router = useRouter();
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);

  if (kind === "pay") {
    return (
      <button
        className="btn-primary w-full py-3 text-base"
        disabled={busy}
        onClick={async () => {
          setBusy(true);
          const res = await fetch(`/api/orders/${orderNumber}/pay`, { method: "POST" }).then((r) => r.json()).catch(() => null);
          if (res?.ok) window.location.href = res.redirect;
          else {
            setBusy(false);
            setError(dict.auth.errors.generic);
          }
        }}
      >
        {dict.order.payNow}
        {error && <span className="ms-2 text-xs">({error})</span>}
      </button>
    );
  }

  return (
    <div className="space-y-2">
      <label className="btn-dark w-full cursor-pointer py-3">
        {busy ? dict.order.uploading : dict.order.uploadReceipt}
        <input
          type="file"
          accept="image/jpeg,image/png,image/webp,application/pdf"
          className="sr-only"
          disabled={busy}
          onChange={async (e) => {
            const file = e.target.files?.[0];
            if (!file) return;
            if (file.size > 4 * 1024 * 1024) return setError(dict.order.receiptError);
            setBusy(true);
            setError(null);
            const fd = new FormData();
            fd.append("file", file);
            const res = await fetch(`/api/orders/${orderNumber}/receipt`, { method: "POST", body: fd })
              .then((r) => r.json())
              .catch(() => null);
            setBusy(false);
            if (res?.ok) router.refresh();
            else setError(dict.order.receiptError);
          }}
        />
      </label>
      {error && <p className="text-sm text-bad">{error}</p>}
    </div>
  );
}
