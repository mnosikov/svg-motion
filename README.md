# svg-motion — User Guide

Cross-harness skill that walks an agent through building **landing-page motion graphics** with CSS, inline SVG, and SMIL — no GSAP, Framer Motion, Lottie, Rive, or Three.js.

Works out of the box with **Cursor**, **Claude Code**, **Codex**, and **OpenCode** (same files, junctioned into each skills path).

Inspired by the [Agent Sidekick](https://agent-sidekick.doublenot-co.workers.dev/) hero orb (CSS) and five-phase loop (SVG + `animateMotion`).

## Install locations (this machine)

Canonical copy (edit here):

```
~/.cursor/skills/svg-motion/
├── README.md                 ← this guide (for you)
├── SKILL.md                  ← agent instructions
├── examples.md               ← sample briefs → outputs
└── reference/
    ├── patterns.md           ← what each graphic is + knobs
    ├── recipes.md            ← code skeletons
    └── aesthetics.md         ← tokens, timings, anti-patterns
```

Junctions (same content, one source of truth):

| Harness | Path |
|---|---|
| Cursor | `~/.cursor/skills/svg-motion/` |
| Claude Code | `~/.claude/skills/svg-motion/` |
| Codex (user) | `~/.agents/skills/svg-motion/` |
| Codex (legacy) | `~/.codex/skills/svg-motion/` |
| OpenCode (native) | `~/.config/opencode/skills/svg-motion/` |

OpenCode also discovers the Claude/agents junctions above ([docs](https://opencode.ai/docs/skills/)). The native path is linked for first-class listing.

Edits under the Cursor path show up everywhere. Restart / new session if a harness doesn’t list the skill yet.

### Fresh machine / reinstall

From the skill folder:

```powershell
powershell -ExecutionPolicy Bypass -File "$env:USERPROFILE\.cursor\skills\svg-motion\scripts\link-harnesses.ps1"
```

Or manually:

```powershell
$src = "$env:USERPROFILE\.cursor\skills\svg-motion"
foreach ($t in @(
  "$env:USERPROFILE\.claude\skills\svg-motion",
  "$env:USERPROFILE\.agents\skills\svg-motion",
  "$env:USERPROFILE\.codex\skills\svg-motion",
  "$env:USERPROFILE\.config\opencode\skills\svg-motion"
)) {
  $parent = Split-Path $t -Parent
  New-Item -ItemType Directory -Force -Path $parent | Out-Null
  if (Test-Path $t) { cmd /c "rmdir `"$t`"" }
  New-Item -ItemType Junction -Path $t -Target $src | Out-Null
}
```

## How to invoke

### Cursor

```text
use svg-motion for this project
```

Cursor keeps this skill **explicit-only** (`disable-model-invocation: true`) — name it; vague “animate this” won’t auto-load it.

### Claude Code

```text
/svg-motion
```

or:

```text
use svg-motion for this project
```

Claude may also auto-suggest from the skill description when you ask for CSS/SVG hero motion.

### Codex

```text
use svg-motion for this project
```

or `$svg-motion` if your Codex UI lists skills that way. Restart Codex after first install if it doesn’t appear.

### OpenCode

OpenCode loads skills via its `skill` tool ([docs](https://opencode.ai/docs/skills/)):

```text
use svg-motion for this project
```

or ask it to load the skill named `svg-motion` (equivalent to `skill({ name: "svg-motion" })`).

Also discovered from `~/.claude/skills` / `~/.agents/skills`; native junction is `~/.config/opencode/skills/svg-motion`.

### Shared phrases (all harnesses)

```text
use svg-motion — I need a 5-phase loop for the marketing page
```

```text
use svg-motion, surprise me
```

```text
use svg-motion and just build it into demo/
```

| Phrase | Effect |
|---|---|
| `use svg-motion` / `/svg-motion` | Starts guided Q&A |
| `surprise me` | Agent invents content + defaults (orb + 5-phase loop, dark neon, medium motion) |
| `just build it` | Skips the “confirm brief” wait after questions/defaults |

## What you’ll be asked

The agent asks **one group at a time**:

1. **Artifact** (pick one or more)
   - AgentOrb — glowing CSS orb with orbiting satellites
   - N-phase loop — circular SVG stages with traveling pulse
   - Horizontal timeline
   - Numbered stepper
   - Progress ring
   - Floating status tags
2. **Integration**
   - Standalone HTML demo
   - React/JSX components into an existing app
   - Vanilla HTML+CSS snippet to paste
3. **Content** — brand name, stage titles/bodies (or let it invent)
4. **Look** — dark neon | light editorial | match existing tokens; motion subtle | medium | punchy
5. **Constraints** — output folder; framework if integrating

Then it prints a **5-bullet brief** and waits for OK (unless you said “just build it”).

## What you get

Depending on answers:

| Mode | Typical output |
|---|---|
| Standalone | `index.html` + `styles.css` + JSX/data files you can open locally |
| React app | Components + scoped CSS under the path you chose |
| Vanilla snippet | Paste-ready markup + CSS (e.g. a single progress ring) |

Always includes `prefers-reduced-motion` handling and basic a11y for interactive controls.

## Patterns at a glance

| Pattern | Tech | Best for |
|---|---|---|
| AgentOrb | CSS keyframes | Hero presence |
| Phase loop | SVG + SMIL + interval | “How the system cycles” |
| Timeline | HTML/SVG + CSS | Linear process |
| Stepper | HTML + CSS | Numbered instructions |
| Progress ring | SVG stroke offset | % completion |
| Status tags | CSS float | Ambient status chips |

Don’t stack loop + timeline + stepper in the same first viewport — pick one primary diagram.

## Tech the skill locks in

**Allowed:** CSS `@keyframes` / transitions, inline SVG, SMIL `<animateMotion>`, React/`setInterval` for auto-advance, reduced-motion CSS.

**Blocked unless you explicitly override:** GSAP, Framer Motion, Lottie, Rive, Three.js, Pixi, canvas particles.

## Useful reply shortcuts

After the agent asks a question, short answers work:

```text
1 and 2          → orb + loop
standalone
match tokens, subtle
drop in src/components/Motion/
just build it
```

Or dump everything in one shot to skip the back-and-forth:

```text
use svg-motion: AgentOrb + 5-phase loop, standalone under ./motion-demo,
brand "Acme Ops", phases Scout/Plan/Act/Review/Learn, dark neon, medium,
just build it
```

## Tweaking after generation

Common knobs (agent should mention these in the handoff):

| Want… | Change… |
|---|---|
| Faster stage cycling | Auto-advance interval (default ~3500ms) |
| Faster ring pulse | `<animateMotion dur="…">` (default ~8s) |
| Slower orbits | `.orbit-1` / `.orbit-2` spin durations in CSS |
| Less motion | Ask for `subtle`, or rely on reduced-motion OS setting |
| Different copy | Edit the phases/data array |

## Examples

See [examples.md](examples.md) for three full walkthroughs:

1. Standalone Sidekick-style landing (orb + loop)
2. Timeline components into an existing React app
3. Vanilla progress-ring paste-in

## When not to use this skill

- You need 3D / WebGL / particle fields
- You want After Effects → Lottie exports
- You’re animating app chrome micro-interactions inside a design system that already mandates Framer/GSAP — say so and override, or skip this skill

## Related files for the agent

Agents follow [SKILL.md](SKILL.md). Deep detail lives in `reference/`. You normally only need this README + the invoke phrases above.

## Tests

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\test.ps1
```

```bash
bash scripts/test.sh
```

CI: `.github/workflows/skill-tests.yml` runs `scripts/test.sh` on push/PR.
