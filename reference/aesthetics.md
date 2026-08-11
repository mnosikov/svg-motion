# Aesthetics

Defaults when the host project has no tokens. Prefer matching existing CSS variables when integrating.

## Dark neon (default)

```css
:root {
  --bg: oklch(0.14 0.025 240);
  --bg-elev: oklch(0.18 0.03 240);
  --bg-deep: oklch(0.2 0.1 250);
  --text: oklch(0.95 0.02 240);
  --text-dim: oklch(0.72 0.03 240);
  --text-faint: oklch(0.55 0.02 240);
  --line: oklch(0.3 0.03 240);
  --line-strong: oklch(0.4 0.04 240);
  --neon: oklch(0.78 0.16 225);
  --neon-deep: oklch(0.55 0.18 230);
  --glow-hi: oklch(0.95 0.05 220);
  --sans: "Space Grotesk", ui-sans-serif, system-ui, sans-serif;
  --mono: "JetBrains Mono", ui-monospace, monospace;
}
```

Load fonts only in standalone demos:

```html
<link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600&family=JetBrains+Mono:wght@400;500&display=swap" rel="stylesheet">
```

## Light editorial

```css
:root {
  --bg: oklch(0.98 0.01 90);
  --bg-elev: oklch(1 0 0);
  --bg-deep: oklch(0.92 0.02 90);
  --text: oklch(0.22 0.02 240);
  --text-dim: oklch(0.4 0.02 240);
  --text-faint: oklch(0.55 0.02 240);
  --line: oklch(0.85 0.01 90);
  --line-strong: oklch(0.7 0.02 240);
  --neon: oklch(0.45 0.14 250);
  --neon-deep: oklch(0.35 0.12 250);
  --glow-hi: oklch(0.85 0.06 250);
  --sans: "Source Serif 4", "Iowan Old Style", Georgia, serif;
  --mono: "IBM Plex Mono", ui-monospace, monospace;
}
```

Keep glow subtler on light (lower shadow opacity). Prefer ink accents over neon bloom.

## Motion intensity

| Intensity | Spin | Bob | Float | Auto-advance | Pulse dur |
|---|---|---|---|---|---|
| Subtle | 40s / 28s | 8s ±4px | 9s ±4px | 5000ms | 12s |
| Medium | 30s / 18s | 6s ±8px | 7s ±6px | 3500ms | 8s |
| Punchy | 20s / 12s | 4s ±12px + scale | 6s ±10px | 2500ms | 5s |

Never animate layout thrash (width/height of large containers). Prefer transform + opacity + stroke properties.

## Composition rules

- Hero: brand/product, one headline, one short lede, one CTA group, one dominant graphic
- No cards in the hero; no pill-stat strips over the orb
- One job per section: don’t put loop + timeline + stepper in the same viewport
- Dashed lines + sparse strokes > heavy fills
- Active states via stroke/glow, not bouncing scale spam

## Anti-patterns

- Purple-on-white / purple-indigo gradient default AI look
- Warm cream + terracotta + high-contrast serif default
- Multi-layer drop shadows, glow stacks, emoji in tags
- Lottie/After Effects exports, canvas particles, WebGL for these patterns
- Auto-playing motion without `prefers-reduced-motion`
- Covering CTAs with floating tags

## A11y checklist

- [ ] Decorative orb/stage: `aria-hidden="true"`
- [ ] Interactive nodes/steps: button semantics + keyboard
- [ ] Progress ring: accessible name + value
- [ ] Reduced-motion media query present
- [ ] Contrast on labels vs background (esp. neon-on-dark)
