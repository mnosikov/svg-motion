# Recipes

Minimal skeletons. Expand with brief content and [aesthetics.md](aesthetics.md) tokens. No animation libraries.

## Reduced motion (always include)

```css
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
  }
  .loop-pulse { display: none; }
}
```

## AgentOrb markup

```html
<div class="agent-stage" aria-hidden="true">
  <div class="orbit orbit-3"></div>
  <div class="orbit orbit-1"><div class="satellite"></div></div>
  <div class="orbit orbit-2"><div class="satellite"></div></div>
  <div class="orb-core"></div>
  <div class="tag t1"><span class="dot"></span>status one</div>
  <div class="tag t2"><span class="dot"></span>status two</div>
</div>
```

```css
.agent-stage { position: relative; aspect-ratio: 1; width: 100%; max-width: 540px; display: grid; place-items: center; }
.orb-core {
  width: 38%; height: 38%; border-radius: 50%;
  background: radial-gradient(circle at 35% 30%, var(--glow-hi), var(--neon) 35%, var(--neon-deep) 70%, var(--bg-deep) 100%);
  box-shadow: 0 0 60px color-mix(in oklch, var(--neon) 70%, transparent);
  animation: bob 6s ease-in-out infinite;
}
.orbit { position: absolute; inset: 0; border-radius: 50%; border: 1px solid var(--line); pointer-events: none; }
.orbit-1 { inset: 10%; animation: spin 30s linear infinite; }
.orbit-2 { inset: 22%; border-style: dashed; animation: spin 18s linear infinite reverse; opacity: 0.7; }
.orbit-3 { inset: 0; opacity: 0.5; }
.satellite {
  position: absolute; top: -5px; left: calc(50% - 5px);
  width: 10px; height: 10px; border-radius: 50%; background: var(--neon);
  box-shadow: 0 0 14px var(--neon);
}
.tag {
  position: absolute; font-family: var(--mono); font-size: 11px;
  padding: 6px 10px; border: 1px solid var(--line-strong); border-radius: 6px;
  background: color-mix(in oklch, var(--bg) 80%, transparent); backdrop-filter: blur(6px);
}
.tag.t1 { top: 8%; left: -4%; animation: float 7s ease-in-out infinite; }
.tag.t2 { top: 38%; right: -6%; animation: float 8s ease-in-out infinite 1s; }
@keyframes spin { to { transform: rotate(360deg); } }
@keyframes bob {
  0%, 100% { transform: translateY(0) scale(1); }
  50% { transform: translateY(-8px) scale(1.02); }
}
@keyframes float {
  0%, 100% { transform: translateY(0); }
  50% { transform: translateY(-6px); }
}
```

## Phase-loop node math + path + pulse

```js
const cx = 200, cy = 200, r = 140;
const nodes = phases.map((p, i) => {
  const angle = -Math.PI / 2 + (i * 2 * Math.PI) / phases.length;
  return { ...p, i, x: cx + r * Math.cos(angle), y: cy + r * Math.sin(angle) };
});
const pathD =
  nodes.map((n, i) => `${i === 0 ? "M" : "L"} ${n.x} ${n.y}`).join(" ") +
  ` L ${nodes[0].x} ${nodes[0].y}`;
```

```jsx
<svg className="loop-svg" viewBox="0 0 400 400">
  <path d={pathD} className="loop-link" fill="none" />
  <circle r="4" className="loop-pulse">
    <animateMotion dur="8s" repeatCount="infinite" path={pathD} />
  </circle>
  {nodes.map((n) => (
    <g
      key={n.id ?? n.i}
      className={`loop-node ${active === n.i ? "active" : ""}`}
      transform={`translate(${n.x}, ${n.y})`}
      onClick={() => { userTouched.current = true; setActive(n.i); }}
      tabIndex={0}
      role="button"
      aria-label={`Phase ${n.i + 1}: ${n.title}`}
    >
      <circle className="bg" r="34" />
      <text className="idx" y="-2" textAnchor="middle">{n.i + 1}</text>
      <text y="14" textAnchor="middle">{n.title}</text>
    </g>
  ))}
</svg>
```

```js
// Auto-advance; stop after user interaction
useEffect(() => {
  if (userTouched.current) return;
  const t = setInterval(() => {
    setActive((a) => (a + 1) % phases.length);
  }, 3500);
  return () => clearInterval(t);
}, [active, phases.length]);
```

```css
.loop-link { stroke: var(--line-strong); stroke-width: 1.5; stroke-dasharray: 4 6; opacity: 0.6; }
.loop-pulse { fill: var(--neon); filter: drop-shadow(0 0 6px var(--neon)); }
.loop-node { cursor: pointer; transition: 0.25s; }
.loop-node .bg { fill: var(--bg-elev); stroke: var(--line-strong); stroke-width: 1; transition: 0.25s; }
.loop-node.active .bg {
  stroke: var(--neon); stroke-width: 1.5;
  filter: drop-shadow(0 0 12px color-mix(in oklch, var(--neon) 80%, transparent));
}
```

## Progress ring

```html
<svg viewBox="0 0 120 120" role="img" aria-label="Progress 72 percent">
  <circle cx="60" cy="60" r="52" fill="none" stroke="var(--line)" stroke-width="8" />
  <circle
    cx="60" cy="60" r="52" fill="none"
    stroke="var(--neon)" stroke-width="8" stroke-linecap="round"
    stroke-dasharray="326.73"
    stroke-dashoffset="91.48"
    transform="rotate(-90 60 60)"
    style="transition: stroke-dashoffset 800ms ease"
  />
  <text x="60" y="64" text-anchor="middle" fill="var(--text)" font-size="22">72%</text>
</svg>
```

`circumference ≈ 2 * PI * r`. `offset = circumference * (1 - pct/100)`.

## Timeline (HTML)

```html
<ol class="timeline">
  <li class="done"><button type="button">1</button><span>Discover</span></li>
  <li class="active"><button type="button">2</button><span>Decide</span></li>
  <li><button type="button">3</button><span>Ship</span></li>
</ol>
```

```css
.timeline { display: flex; gap: 0; list-style: none; padding: 0; counter-reset: none; }
.timeline li { flex: 1; position: relative; text-align: center; }
.timeline li::before {
  content: ""; position: absolute; top: 16px; left: 0; right: 0; height: 2px;
  background: var(--line); z-index: 0;
}
.timeline li.done::before, .timeline li.active::before { background: var(--neon); }
.timeline button {
  position: relative; z-index: 1; width: 32px; height: 32px; border-radius: 50%;
  border: 1px solid var(--line-strong); background: var(--bg-elev); color: var(--text);
}
.timeline li.active button { border-color: var(--neon); box-shadow: 0 0 12px var(--neon); }
```

## Stepper (vertical)

```html
<ol class="stepper">
  <li class="active">
    <button type="button" class="badge">1</button>
    <div><strong>Title</strong><p>Short body</p></div>
  </li>
  <!-- more steps -->
</ol>
```

```css
.stepper { list-style: none; padding: 0; margin: 0; border-left: 2px solid var(--line); margin-left: 15px; }
.stepper li { display: grid; grid-template-columns: 32px 1fr; gap: 12px; padding: 0 0 24px 12px; position: relative; }
.stepper .badge {
  width: 32px; height: 32px; margin-left: -29px; border-radius: 50%;
  border: 1px solid var(--line-strong); background: var(--bg-elev);
}
.stepper li.active .badge { border-color: var(--neon); color: var(--neon); }
```

## Standalone HTML shell (React UMD)

```html
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Motion demo</title>
  <link rel="stylesheet" href="styles.css" />
</head>
<body>
  <div id="root"></div>
  <script src="https://unpkg.com/react@18.3.1/umd/react.development.js" crossorigin></script>
  <script src="https://unpkg.com/react-dom@18.3.1/umd/react-dom.development.js" crossorigin></script>
  <script src="https://unpkg.com/@babel/standalone@7.29.0/babel.min.js" crossorigin></script>
  <script type="text/babel" src="app.jsx"></script>
</body>
</html>
```

Prefer production React builds for anything beyond a throwaway demo. Pure HTML/CSS/JS is fine when Q2 is vanilla snippet.
