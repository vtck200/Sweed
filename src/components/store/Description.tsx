import Link from "next/link";
import { Fragment } from "react";
import type { Locale } from "@/lib/i18n";

// Part numbers such as 45022-TVA-A00 or 9807B-5617W, but not year ranges (2018-2022).
const OEM = /\b(?!\d{4}-\d{4}\b)([0-9][0-9A-Z]{4}-[0-9A-Z]{3,5}(?:-[0-9A-Z]{2,4})?)\b/g;

function withPartLinks(text: string, locale: Locale) {
  return text.split(OEM).map((part, i) =>
    i % 2 ? (
      <Link key={i} href={`/${locale}/search?q=${encodeURIComponent(part)}`} className="oem font-medium text-signal-dark underline-offset-4 hover:underline">
        {part}
      </Link>
    ) : (
      <Fragment key={i}>{part}</Fragment>
    ),
  );
}

/**
 * Renders plain-text descriptions: blank lines separate blocks, "• " lines become a list,
 * and a single line directly above a list becomes its heading. Any other text shows as typed.
 */
export function Description({ text, locale }: { text: string; locale: Locale }) {
  const blocks = text
    .trim()
    .split(/\r?\n\s*\r?\n/)
    .map((b) => b.split(/\r?\n/).map((l) => l.trim()).filter(Boolean))
    .filter((b) => b.length);
  return (
    <div className="space-y-5 text-sm leading-7 text-ink-2">
      {blocks.map((lines, i) => {
        const start = lines.findIndex((l) => l.startsWith("•"));
        if (start === -1 || start > 1 || !lines.slice(start).every((l) => l.startsWith("•"))) {
          return (
            <p key={i} className="whitespace-pre-line">
              {withPartLinks(lines.join("\n"), locale)}
            </p>
          );
        }
        return (
          <div key={i} className="space-y-1.5">
            {start === 1 && <h3 className="font-semibold text-ink">{lines[0]}</h3>}
            <ul className="list-disc space-y-1 ps-5 marker:text-signal">
              {lines.slice(start).map((l, j) => (
                <li key={j}>{withPartLinks(l.replace(/^•\s*/, ""), locale)}</li>
              ))}
            </ul>
          </div>
        );
      })}
    </div>
  );
}
