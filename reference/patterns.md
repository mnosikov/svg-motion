# Patterns

Catalog for svg-motion. Pick knobs from the brief; expand from [recipes.md](recipes.md).

## AgentOrb

**Tech:** CSS only (divs + gradients + shadows + keyframes)

**Structure:** stage → concentric `.orbit` rings → `.satellite` dots → `.orb-core` → optional floating `.tag`s

**Knobs**

| Knob | Subtle | Medium | Punchy |
|---|---|---|---|
| Orbit count | 1–2 | 2–3 | 3 + dashed outer |
| Spin | 40s / 28s | 30s / 18s reverse | 20s / 12s reverse |
| Bob | 8s, ±Y ±4px | 6s, ±Y ±8px | 4s, ±Y ±12px + slight scale |
| Tags | 0–2, slow float | 3–4, staggered | 4+, stronger float |

**Rules:** decorative → `aria-hidden="true"`. No cards. Core glow via radial-gradient + box-shadow only.

## Phase loop (N = 3–8)

**Tech:** inline SVG + SMIL `<animateMotion>` + React/vanilla state + `setInterval`

**Structure:** viewBox 400×400; nodes on circle (start top, clockwise); dashed closed path; pulse circle on path; detail panel for active phase

**Knobs**

| Knob | Default | Notes |
|---|---|---|
| N | 5 | 3–8; angle = `-PI/2 + i * 2PI / N` |
| Radius | 140 | center (200,200) |
| Auto-advance | 3500ms | pause permanently after user click |
| Pulse `dur` | 8s | infinite `animateMotion` |
| Active | CSS class | neon stroke + drop-shadow |

**Rules:** nodes must be clickable/focusable. Detail panel: step index, title, body, optional example block.

## Horizontal timeline

**Tech:** SVG or HTML flex row + CSS

**Structure:** baseline line; N nodes; progress fill from left to active; labels under/over nodes

**Knobs:** node count; scrub on click; optional auto-advance; line draw via `stroke-dashoffset` or width transition

**Rules:** active node clearly marked; works at mobile (stack or horizontal scroll).

## Numbered stepper

**Tech:** HTML + CSS (+ light JS for active index)

**Structure:** vertical or horizontal steps with number badges, connector bar, title + short body per step

**Knobs:** orientation; click to set active; auto-advance optional; connector fill to active

**Rules:** keyboard: arrows or tab to steps. Prefer semantic `<ol>` / buttons.

## Progress ring

**Tech:** SVG circle + `stroke-dasharray` / `stroke-dashoffset`

**Structure:** track circle + progress circle + center label (%, short word)

**Knobs:** percent 0–100; animate on mount; optional looping indeterminate pulse (CSS only)

**Rules:** expose value to SR (`aria-valuenow` / text). Decorative glow optional.

## Floating status tags

**Tech:** CSS absolute + `@keyframes float`

**Structure:** small mono chips with neon dot; position around a stage (often with AgentOrb)

**Knobs:** copy; corner positions; stagger delays (0 / 0.5s / 1s / 2s); float period 6–9s

**Rules:** keep short (≤ ~28 chars). Don’t cover critical CTA text.

## Combining patterns

Common combos:
- Hero: AgentOrb + tags
- “How it works”: phase loop *or* timeline *or* stepper (pick one primary)
- Metric callout: progress ring beside copy

Don’t stack loop + timeline + stepper in one viewport.
