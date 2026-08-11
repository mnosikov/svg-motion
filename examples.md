# Examples

Sample briefs and expected deliverable shape for svg-motion.

---

## Example 1 — Standalone Sidekick-style landing

**User:** use svg-motion — surprise me for a self-evolving agent demo

**Resolved brief**
1. Artifacts: AgentOrb + tags + 5-phase loop
2. Integration: standalone `demo/` HTML (React UMD)
3. Stages: Observe / Plan / Act / Review / Evolve (placeholder copy)
4. Aesthetic: dark neon, medium motion
5. Tech: CSS + SVG + SMIL only

**Expected files**
```
demo/
  index.html
  styles.css
  data.js          # LOOP_PHASES array
  hero.jsx         # Nav + AgentOrb + Hero
  loop.jsx         # LoopSection
  app.jsx          # mount
```

**Handoff notes:** tweak auto-advance in `loop.jsx` (3500); pulse `dur="8s"`; orbit spins in CSS.

---

## Example 2 — React components into existing app

**User:** use svg-motion for our marketing How-it-works section

**Answers**
- Artifact: horizontal timeline (4 steps)
- Integration: React/JSX into `src/components/`
- Content: Connect → Sync → Review → Ship (user-supplied bodies)
- Look: match existing tokens; subtle motion
- Path: `src/components/HowItWorks/`

**Resolved brief**
1. Artifact: timeline only
2. Integration: React at `src/components/HowItWorks/`
3. Labels: Connect / Sync / Review / Ship
4. Match tokens; subtle
5. CSS + SVG/HTML only

**Expected files**
```
src/components/HowItWorks/
  HowItWorks.tsx
  HowItWorks.css   # or .module.css per project convention
  steps.ts
```

Wire into the existing page/route the user named. Do not add Framer or new deps.

---

## Example 3 — Vanilla progress ring snippet

**User:** use svg-motion — I need a completion ring for the onboarding header, vanilla paste-in

**Answers**
- Artifact: progress ring
- Integration: vanilla HTML+CSS snippet
- Content: 72%, label “Setup”
- Look: light editorial, subtle
- Path: paste into existing `onboarding.html`

**Resolved brief**
1. Progress ring
2. Vanilla snippet (no React)
3. 72% / Setup
4. Light editorial, subtle
5. SVG stroke-dashoffset + CSS transition

**Expected deliverable:** one SVG block + minimal CSS variables scoped under `.setup-ring`, plus a11y label. No new files unless user asks.
