---
name: svg-motion
description: >-
  Guided builder for landing-page motion graphics using CSS keyframes,
  inline SVG, and SMIL animateMotion (no animation libraries). Builds
  AgentOrb, N-phase loops, timelines, steppers, progress rings, and
  floating status tags as standalone HTML or React components. Use when
  the user asks for svg-motion, Sidekick-style motion, CSS/SVG hero
  animations, or a guided animated diagram without GSAP/Framer/Lottie.
disable-model-invocation: true
---

# svg-motion

Guided builder for declarative landing motion. Ask, confirm, then ship.

Works in Cursor, Claude Code (`/svg-motion`), Codex, and OpenCode (`skill` tool → `svg-motion`). Prefer each harness’s blocking question tool when available (`AskUserQuestion`, Codex `request_user_input`, etc.); otherwise use numbered choices in chat.

## Hard tech contract

**Allowed**
- CSS `@keyframes` (`spin`, `bob`, `float`, `pulse`, `ring`) and transitions
- Inline SVG geometry
- SVG SMIL `<animateMotion>` for path-following pulses
- React state + `setInterval` for auto-advance (pause on click)
- `prefers-reduced-motion: reduce` to kill non-essential motion

**Forbidden** unless the user explicitly overrides:
GSAP, Framer Motion, Lottie, Rive, Three.js, Pixi, canvas particle systems

## Workflow

Follow this order. Prefer numbered choices. One question group per turn.

### 0. Detect target

Glance at the workspace: greenfield vs existing app (React/Vite/etc.). Note likely drop path. Do not invent a new bundler.

### 1. Ask (in order)

1. **Artifact** (multi-select ok): AgentOrb | N-phase loop | horizontal timeline | numbered stepper | progress ring | floating status tags
2. **Integration**: standalone single HTML | React/JSX into existing app | vanilla HTML+CSS snippet
3. **Content**: brand/product name; 3–7 stage labels + short bodies (or invent from README)
4. **Look**: dark neon | light editorial | match existing tokens; motion: subtle | medium | punchy
5. **Constraints**: output path; framework if integrating (default React)

If the user says "surprise me" / "just build it", use defaults:
- Artifacts: AgentOrb + 5-phase loop
- Integration: standalone HTML if no app; else React components
- Look: dark neon, medium motion
- Content: invent coherent placeholder copy

### 2. Confirm brief

Print exactly 5 bullets, then wait for OK (skip wait if they already said "just build it"):

1. Artifacts selected
2. Integration + output path
3. Stage count / labels (or "placeholders")
4. Aesthetic + motion intensity
5. Tech: CSS + SVG + SMIL only

### 3. Build

1. Load [reference/patterns.md](reference/patterns.md) for the chosen patterns' knobs
2. Load [reference/recipes.md](reference/recipes.md) for skeletons
3. Load [reference/aesthetics.md](reference/aesthetics.md) for tokens / timings / anti-patterns
4. Generate files; match host fonts/tokens when integrating
5. Always include reduced-motion CSS and basic a11y (`aria-hidden` on decorative orbs; keyboard-reachable controls on loops/steppers)

### 4. Handoff

Terse: file paths, how to tweak (auto-advance ms, pulse `dur`, orbit spin), what was invented vs user-supplied.

## Generation rules

- One composition for hero orb; no card clutter in the hero
- Loop: clickable nodes + detail panel when content exists
- React integration: components + scoped CSS; no bundler changes
- Standalone: single `index.html` (React UMD + Babel *or* pure HTML/CSS/JS per Q2)
- Deliver concrete paths; code first, not a monologue

## References

- User guide (how to invoke): [README.md](README.md)
- Patterns + knobs: [reference/patterns.md](reference/patterns.md)
- Code skeletons: [reference/recipes.md](reference/recipes.md)
- Aesthetics: [reference/aesthetics.md](reference/aesthetics.md)
- Sample briefs: [examples.md](examples.md)
