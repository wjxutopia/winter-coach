$ErrorActionPreference = "Stop"

$repo = "wjxutopia/winter-coach"
$branch = "main"
$skillsDir = if ($env:OFFICE_RACCOON_SKILLS_DIR) { $env:OFFICE_RACCOON_SKILLS_DIR } elseif ($env:SKILL_INSTALL_DIR) { $env:SKILL_INSTALL_DIR } else { Join-Path $HOME ".office-raccoon\agent\skills" }
$tmp = Join-Path $env:TEMP ("winter-coach-" + [guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $tmp -Force | Out-Null

try {
  $zip = Join-Path $tmp "repo.zip"
  Write-Host "Downloading winter-coach ..."
  Invoke-WebRequest -Uri "https://github.com/$repo/archive/refs/heads/$branch.zip" -OutFile $zip -UseBasicParsing
  Expand-Archive -Path $zip -DestinationPath $tmp -Force

  $src = Get-ChildItem -Path $tmp -Directory |
    Where-Object { Test-Path (Join-Path $_.FullName "winter-coach") } |
    Select-Object -First 1
  if (-not $src) { throw "winter-coach folder not found in archive." }

  New-Item -ItemType Directory -Path $skillsDir -Force | Out-Null
  $dest = Join-Path $skillsDir "winter-coach"
  if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
  Copy-Item -Recurse -Force (Join-Path $src.FullName "winter-coach") $dest

  Write-Host "Installed: $dest"
  Write-Host "Restart the app or open a new session, then try: I checked in 3 days, may miss 8 days; is the 21-day reward still possible?"
}
finally {
  if (Test-Path $tmp) { Remove-Item -Recurse -Force $tmp }
}
