# Re-link svg-motion into Claude Code, Codex, and OpenCode skill paths (Windows).
# Canonical skill lives at ~/.cursor/skills/svg-motion/

$ErrorActionPreference = "Stop"
$src = Join-Path $env:USERPROFILE ".cursor\skills\svg-motion"
if (-not (Test-Path (Join-Path $src "SKILL.md"))) {
  throw "Canonical skill missing: $src"
}

$targets = @(
  (Join-Path $env:USERPROFILE ".claude\skills\svg-motion"),
  (Join-Path $env:USERPROFILE ".agents\skills\svg-motion"),
  (Join-Path $env:USERPROFILE ".codex\skills\svg-motion"),
  (Join-Path $env:USERPROFILE ".config\opencode\skills\svg-motion")
)

foreach ($t in $targets) {
  $parent = Split-Path $t -Parent
  if (-not (Test-Path $parent)) {
    New-Item -ItemType Directory -Force -Path $parent | Out-Null
  }
  if (Test-Path $t) {
    $item = Get-Item $t -Force
    if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
      cmd /c "rmdir `"$t`""
    } else {
      Write-Host "SKIP existing real directory (remove manually if you want a junction): $t"
      continue
    }
  }
  New-Item -ItemType Junction -Path $t -Target $src | Out-Null
  Write-Host "LINKED $t"
}

Write-Host "Done. Restart Claude Code / Codex / OpenCode if the skill is not listed yet."
