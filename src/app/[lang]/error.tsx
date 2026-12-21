"use client";
import { useDict } from "@/components/store/DictProvider";

export default function Error({ reset }: { error: Error; reset: () => void }) {
  const { dict } = useDict();
  return (
    <div className="card mx-auto max-w-lg p-10 text-center">
      <h1 className="text-xl font-bold">{dict.common.error}</h1>
      <button className="btn-primary mt-6" onClick={reset}>
        {dict.common.retry}
      </button>
    </div>
  );
}
