#Requires -Version 5.1
<#
.SYNOPSIS
  Smoke-test svg-motion skill packaging (structure, frontmatter, links, contracts).
#>
$ErrorActionPreference = "Stop"
# script lives in <skill>/scripts/test.ps1 → skill root is parent of scripts
$Root = Split-Path $PSScriptRoot -Parent

$failures = New-Object System.Collections.Generic.List[string]
function Fail([string]$msg) { [void]$failures.Add($msg); Write-Host "FAIL  $msg" -ForegroundColor Red }
function Ok([string]$msg) { Write-Host "OK    $msg" -ForegroundColor Green }

Write-Host "Testing skill root: $Root"
Write-Host ""

# --- required files ---
$required = @(
  "SKILL.md",
  "README.md",
  "examples.md",
  "reference/patterns.md",
  "reference/recipes.md",
  "reference/aesthetics.md",
  "scripts/link-harnesses.ps1"
)
foreach ($rel in $required) {
  $path = Join-Path $Root ($rel -replace "/", [IO.Path]::DirectorySeparatorChar)
  if (Test-Path $path) { Ok "exists $rel" } else { Fail "missing $rel" }
}

# --- frontmatter ---
$skillPath = Join-Path $Root "SKILL.md"
$raw = Get-Content $skillPath -Raw
if ($raw -match '(?s)^---\r?\n(.*?)\r?\n---') {
  $fm = $Matches[1]
  if ($fm -match '(?m)^name:\s*svg-motion\s*$') { Ok "frontmatter name=svg-motion" } else { Fail "frontmatter name must be svg-motion" }
  if ($fm -match '(?m)^description:\s') { Ok "frontmatter has description" } else { Fail "frontmatter missing description" }
  if ($fm -match 'disable-model-invocation:\s*true') { Ok "disable-model-invocation true (Cursor explicit)" } else { Fail "expected disable-model-invocation: true" }
  if ($fm.Length -gt 1200) { Fail "description block suspiciously long in frontmatter parse" }
} else {
  Fail "SKILL.md missing YAML frontmatter"
}

# description should mention triggers
$descMatch = [regex]::Match($raw, '(?s)^---.*?description:\s*>-\s*(.*?)\n(?:[a-z-]+:|---)', [Text.RegularExpressions.RegexOptions]::Multiline)
if (-not $descMatch.Success) {
  $descMatch = [regex]::Match($raw, '(?s)description:\s*>-\s*(.*?)\ndisable-model-invocation')
}
$desc = if ($descMatch.Success) { $descMatch.Groups[1].Value } else { "" }
foreach ($term in @("svg-motion", "SVG", "SMIL", "CSS")) {
  if ($desc -match [regex]::Escape($term) -or $raw -match "(?s)description:.*?$term") {
    Ok "description mentions $term"
  } else {
    # softer: check whole skill header area
    if ($raw.Substring(0, [Math]::Min(800, $raw.Length)) -match $term) { Ok "header mentions $term" }
    else { Fail "description/header should mention $term" }
  }
}

# --- relative links from SKILL.md resolve ---
$linkMatches = [regex]::Matches($raw, '\[[^\]]+\]\(([^)]+)\)')
foreach ($m in $linkMatches) {
  $href = $m.Groups[1].Value
  if ($href -match '^(https?:|#)') { continue }
  $target = Join-Path $Root ($href -replace "/", [IO.Path]::DirectorySeparatorChar)
  if (Test-Path $target) { Ok "link ok $href" } else { Fail "broken link $href" }
}

# --- tech contract markers in SKILL + recipes ---
$recipes = Get-Content (Join-Path $Root "reference/recipes.md") -Raw
$patterns = Get-Content (Join-Path $Root "reference/patterns.md") -Raw
$aesthetics = Get-Content (Join-Path $Root "reference/aesthetics.md") -Raw

foreach ($pair in @(
  @{ File = "SKILL.md"; Text = $raw; Needle = "animateMotion" },
  @{ File = "SKILL.md"; Text = $raw; Needle = "prefers-reduced-motion" },
  @{ File = "SKILL.md"; Text = $raw; Needle = "GSAP" },
  @{ File = "recipes.md"; Text = $recipes; Needle = "animateMotion" },
  @{ File = "recipes.md"; Text = $recipes; Needle = "prefers-reduced-motion" },
  @{ File = "patterns.md"; Text = $patterns; Needle = "AgentOrb" },
  @{ File = "patterns.md"; Text = $patterns; Needle = "Phase loop" },
  @{ File = "aesthetics.md"; Text = $aesthetics; Needle = "oklch" }
)) {
  if ($pair.Text -match [regex]::Escape($pair.Needle)) { Ok "$($pair.File) contains $($pair.Needle)" }
  else { Fail "$($pair.File) missing $($pair.Needle)" }
}

# Forbidden libs must appear only as forbid list, not as recommended install
$forbidLibs = @("framer-motion", "lottie-web", "three.js", "@react-three")
foreach ($lib in $forbidLibs) {
  if ($recipes -match [regex]::Escape($lib) -or $patterns -match [regex]::Escape($lib)) {
    Fail "recipes/patterns should not recommend $lib"
  } else {
    Ok "no $lib recommendation in recipes/patterns"
  }
}

# --- pattern catalog completeness ---
foreach ($p in @("AgentOrb", "timeline", "stepper", "Progress ring", "Floating status", "Phase loop")) {
  if ($patterns -match [regex]::Escape($p) -or $patterns -match $p) { Ok "pattern catalog: $p" }
  else { Fail "patterns.md missing $p" }
}

# --- examples cover 3 briefs ---
$examples = Get-Content (Join-Path $Root "examples.md") -Raw
$exampleCount = ([regex]::Matches($examples, '(?m)^## Example ')).Count
if ($exampleCount -ge 3) { Ok "examples.md has $exampleCount examples" } else { Fail "examples.md needs >= 3 examples (found $exampleCount)" }

# --- README harness section ---
$readme = Get-Content (Join-Path $Root "README.md") -Raw
foreach ($h in @("Claude Code", "Codex", "Cursor", "OpenCode", "/svg-motion")) {
  if ($readme -match [regex]::Escape($h)) { Ok "README mentions $h" } else { Fail "README missing $h" }
}

# --- line budget ---
$skillLines = (Get-Content $skillPath).Count
if ($skillLines -le 500) { Ok "SKILL.md line count $skillLines (<=500)" } else { Fail "SKILL.md too long: $skillLines" }

Write-Host ""
if ($failures.Count -eq 0) {
  Write-Host "ALL GREEN ($(($required).Count)+ checks)" -ForegroundColor Green
  exit 0
} else {
  Write-Host "$($failures.Count) FAILURE(S)" -ForegroundColor Red
  $failures | ForEach-Object { Write-Host " - $_" }
  exit 1
}
