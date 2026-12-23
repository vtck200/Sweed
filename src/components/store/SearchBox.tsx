import type { Dict, Locale } from "@/lib/i18n";

export function SearchBox({
  dict,
  locale,
  defaultValue = "",
  size = "md",
}: {
  dict: Dict;
  locale: Locale;
  defaultValue?: string;
  size?: "md" | "lg";
}) {
  const lg = size === "lg";
  return (
    <form action={`/${locale}/search`} method="get" role="search" className="flex w-full gap-2">
      <label className="sr-only" htmlFor={`q-${size}`}>
        {dict.nav.search}
      </label>
      <input
        id={`q-${size}`}
        name="q"
        defaultValue={defaultValue}
        placeholder={dict.search.placeholder}
        autoComplete="off"
        enterKeyHint="search"
        className={`w-full text-ellipsis rounded-lg border border-transparent bg-white text-ink outline-none placeholder:text-muted/80 focus:border-signal focus:ring-2 focus:ring-signal/20 ${
          lg ? "px-4 py-3.5 text-base" : "px-3 py-2 text-sm"
        }`}
      />
      <button type="submit" className={`btn-primary shrink-0 ${lg ? "px-6 text-base" : ""}`}>
        {dict.search.button}
      </button>
    </form>
  );
}
