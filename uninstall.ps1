$ErrorActionPreference = "Stop"

$skillsDir = if ($env:OFFICE_RACCOON_SKILLS_DIR) { $env:OFFICE_RACCOON_SKILLS_DIR } elseif ($env:SKILL_INSTALL_DIR) { $env:SKILL_INSTALL_DIR } else { Join-Path $HOME ".office-raccoon\agent\skills" }
$target = Join-Path $skillsDir "winter-coach"

if (-not (Test-Path -LiteralPath $target)) {
  throw "winter-coach not found: $target"
}
if (-not (Test-Path -LiteralPath (Join-Path $target "SKILL.md"))) {
  throw "Target has no SKILL.md; aborting to avoid accidental deletion: $target"
}

Remove-Item -Recurse -Force -LiteralPath $target
Write-Host "Uninstalled: $target"
Write-Host "Backup folders named winter-coach.bak-* were left untouched; remove them manually if desired."