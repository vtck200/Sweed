/** A car make's logo from public/makes, made for a white background. The make's name is always written next to it. */
export function MakeLogo({ slug, className = "" }: { slug: string; className?: string }) {
  // eslint-disable-next-line @next/next/no-img-element -- small local files, already sized
  return <img src={`/makes/${slug}.webp`} alt="" loading="lazy" className={`object-contain ${className}`} />;
}
