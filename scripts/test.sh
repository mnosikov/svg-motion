#!/usr/bin/env bash
# Cross-platform smoke tests for svg-motion skill packaging.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
fail=0
ok() { printf 'OK    %s\n' "$1"; }
bad() { printf 'FAIL  %s\n' "$1"; fail=$((fail + 1)); }

echo "Testing skill root: $ROOT"
echo

required=(
  SKILL.md README.md examples.md
  reference/patterns.md reference/recipes.md reference/aesthetics.md
  scripts/link-harnesses.ps1 scripts/test.ps1
)
for rel in "${required[@]}"; do
  [[ -f "$ROOT/$rel" ]] && ok "exists $rel" || bad "missing $rel"
done

raw="$(cat "$ROOT/SKILL.md")"
printf '%s' "$raw" | head -n 1 | grep -q '^---' && ok "has frontmatter start" || bad "missing frontmatter"

echo "$raw" | grep -qE '^name:[[:space:]]*svg-motion[[:space:]]*$' && ok "name=svg-motion" || bad "name must be svg-motion"
echo "$raw" | grep -q '^description:' && ok "has description" || bad "missing description"
echo "$raw" | grep -q 'disable-model-invocation:[[:space:]]*true' && ok "disable-model-invocation true" || bad "expected disable-model-invocation: true"

# relative markdown links
while IFS= read -r href; do
  [[ "$href" =~ ^https?: ]] && continue
  [[ "$href" =~ ^# ]] && continue
  [[ -e "$ROOT/$href" ]] && ok "link ok $href" || bad "broken link $href"
done < <(grep -oE '\[[^]]+\]\([^)]+\)' "$ROOT/SKILL.md" | sed -E 's/.*\(([^)]+)\)/\1/')

for needle in animateMotion prefers-reduced-motion GSAP; do
  echo "$raw" | grep -q "$needle" && ok "SKILL.md contains $needle" || bad "SKILL.md missing $needle"
done

grep -q 'animateMotion' "$ROOT/reference/recipes.md" && ok "recipes has animateMotion" || bad "recipes missing animateMotion"
grep -q 'prefers-reduced-motion' "$ROOT/reference/recipes.md" && ok "recipes has reduced-motion" || bad "recipes missing reduced-motion"
grep -q 'AgentOrb' "$ROOT/reference/patterns.md" && ok "patterns has AgentOrb" || bad "patterns missing AgentOrb"
grep -qi 'phase loop' "$ROOT/reference/patterns.md" && ok "patterns has Phase loop" || bad "patterns missing Phase loop"
grep -q 'oklch' "$ROOT/reference/aesthetics.md" && ok "aesthetics has oklch" || bad "aesthetics missing oklch"

for lib in framer-motion lottie-web three.js; do
  if grep -q "$lib" "$ROOT/reference/recipes.md" "$ROOT/reference/patterns.md"; then
    bad "recipes/patterns should not recommend $lib"
  else
    ok "no $lib recommendation"
  fi
done

count="$(grep -cE '^## Example ' "$ROOT/examples.md" || true)"
[[ "$count" -ge 3 ]] && ok "examples.md has $count examples" || bad "examples.md needs >= 3 examples (found $count)"

for h in "Claude Code" Codex Cursor OpenCode "/svg-motion"; do
  grep -q "$h" "$ROOT/README.md" && ok "README mentions $h" || bad "README missing $h"
done

lines="$(wc -l < "$ROOT/SKILL.md" | tr -d ' ')"
[[ "$lines" -le 500 ]] && ok "SKILL.md line count $lines (<=500)" || bad "SKILL.md too long: $lines"

echo
if [[ "$fail" -eq 0 ]]; then
  echo "ALL GREEN"
  exit 0
fi
echo "$fail FAILURE(S)"
exit 1
