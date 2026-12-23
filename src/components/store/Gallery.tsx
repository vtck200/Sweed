"use client";
import { useState } from "react";
import { t } from "@/lib/i18n";
import { useDict } from "./DictProvider";

/** Main image with thumbnails: the part itself, then where it sits in the car. */
export function Gallery({ images, name }: { images: string[]; name: string }) {
  const { dict } = useDict();
  const [current, setCurrent] = useState(0);
  const src = images[current] ?? images[0];
  return (
    <div className="space-y-3">
      <div className="card aspect-[5/4] overflow-hidden bg-white p-4 md:aspect-square md:p-6">
        {/* eslint-disable-next-line @next/next/no-img-element -- supplier images come from many hosts */}
        <img src={src} alt={name} className="h-full w-full object-contain" />
      </div>
      {images.length > 1 && (
        <div className="grid grid-cols-5 gap-2">
          {images.slice(0, 10).map((url, i) => (
            <button
              key={url}
              type="button"
              onClick={() => setCurrent(i)}
              aria-label={t(dict.product.viewImage, { n: i + 1 })}
              aria-current={i === current}
              className={`aspect-square overflow-hidden rounded-xl border bg-white p-1.5 transition ${
                i === current ? "border-signal ring-1 ring-signal" : "border-line hover:border-ink/30"
              }`}
            >
              {/* eslint-disable-next-line @next/next/no-img-element -- supplier images come from many hosts */}
              <img src={url} alt="" className="h-full w-full object-contain" />
            </button>
          ))}
        </div>
      )}
    </div>
  );
}
