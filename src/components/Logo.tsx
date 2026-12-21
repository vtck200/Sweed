export function LogoMark({ className = "h-9 w-9" }: { className?: string }) {
  // A hex nut with an "S" cut-out: parts + Sweed
  return (
    <svg viewBox="0 0 40 40" className={className} aria-hidden="true">
      <path d="M20 2.5 35.2 11.25v17.5L20 37.5 4.8 28.75v-17.5Z" fill="#ea580c" />
      <path
        d="M25.6 14.2c-1.2-1.4-3.1-2.2-5.4-2.2-3.4 0-5.9 1.8-5.9 4.5 0 2.6 2 3.6 5.2 4.2 2.4.5 3.2.9 3.2 1.8 0 1-1.1 1.7-2.8 1.7-1.8 0-3.2-.7-4.2-1.9l-2.3 2.3c1.4 1.8 3.7 2.8 6.4 2.8 3.7 0 6.2-1.9 6.2-4.8 0-2.6-1.8-3.7-5.3-4.4-2.3-.4-3.1-.8-3.1-1.6 0-.9 1-1.5 2.5-1.5 1.4 0 2.6.5 3.4 1.4Z"
        fill="#fff"
      />
    </svg>
  );
}

export function Logo({ name, className = "" }: { name: string; className?: string }) {
  return (
    <span className={`inline-flex items-center gap-2 ${className}`}>
      <LogoMark />
      <span className="text-xl font-bold tracking-tight">{name}</span>
    </span>
  );
}
