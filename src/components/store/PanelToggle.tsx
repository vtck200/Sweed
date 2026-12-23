/** The one-line bar that opens and closes a panel on small screens. Its parent card has p-4; the bar fills it edge to edge. */
export function PanelToggle({
  open,
  onToggle,
  controls,
  className,
  children,
}: {
  open: boolean;
  onToggle: () => void;
  controls: string;
  className: string;
  children: React.ReactNode;
}) {
  return (
    <button
      type="button"
      onClick={onToggle}
      aria-expanded={open}
      aria-controls={controls}
      className={`-mx-4 -mt-4 ${open ? "" : "-mb-4"} flex w-[calc(100%+2rem)] items-center justify-between gap-3 px-4 py-3 text-start font-semibold ${className}`}
    >
      <span className="min-w-0">{children}</span>
      <svg viewBox="0 0 20 20" className={`h-5 w-5 shrink-0 transition ${open ? "rotate-180" : ""}`} fill="none" stroke="currentColor" strokeWidth="2" aria-hidden>
        <path d="m5 8 5 5 5-5" />
      </svg>
    </button>
  );
}
