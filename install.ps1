$ErrorActionPreference = "Stop"

# Windows PowerShell 5.1: enable TLS 1.2 for GitHub downloads (PS 7 unaffected)
if ($PSVersionTable.PSVersion.Major -lt 6) {
  [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
}

$repo = "wjxutopia/winter-coach"
$ref  = "v4.1.0"   # pinned tag, never follows main
$skillsDir = if ($env:OFFICE_RACCOON_SKILLS_DIR) { $env:OFFICE_RACCOON_SKILLS_DIR } elseif ($env:SKILL_INSTALL_DIR) { $env:SKILL_INSTALL_DIR } else { Join-Path $HOME ".office-raccoon\agent\skills" }
$tmp = Join-Path $env:TEMP ("winter-coach-" + [guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $tmp -Force | Out-Null

# Expected SHA256 per file (lowercase). CI checks this manifest stays in sync.
$manifest = [ordered]@{
  "README.md" = "b0c2133e942c1c119a9e92f6d56deb69e6b3a298084ca603c24199a85848515b"
  "references/checklist.md" = "c69db9ca6c33cffd7790d88ca7d440f103d121491e826547a690945a2514b2a6"
  "references/discrepancies.md" = "739bba1b7c4342ec67507c764c0a7a6d53cd0d1a561f0c478067924a43607599"
  "references/ideation.md" = "b2c57ea751317ee42560d4265088e89adf40c543c9710807c2bc40e7f28bd3ae"
  "references/playbook.md" = "df0ab6bc53dee9dbdaf49189af2bfdcd7a534f0f46cea0008622b9dc78ca4d67"
  "references/rules-baseline.md" = "6503eed72a56f3dee4266b41b9b791216c1a8faff9ae6e6c2c7680ea82805fc8"
  "references/templates.md" = "5a1a4f0677adcdc3368eb666061f623b5a2fac0dc9fb4fa4b4dd48ec615ee3e8"
  "SKILL.md" = "a42be5acad442ec86f7b3b45d0eb4f5dec19e69829c1435ccb6acb69cd41bb44"
  "VERSION" = "591ab37fb5a352b2936a1b77760f207115eab326a55dc6c745a99b44b72129a0"
}

function Test-Manifest([string]$Dir) {
  foreach ($rel in $manifest.Keys) {
    $p = Join-Path $Dir $rel
    if (-not (Test-Path -LiteralPath $p)) { throw "Missing file: $rel" }
    $h = (Get-FileHash -LiteralPath $p -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($h -ne $manifest[$rel]) { throw "SHA256 mismatch: $rel" }
  }
  if (-not (Test-Path -LiteralPath (Join-Path $Dir "SKILL.md"))) { throw "SKILL.md not found" }
}

try {
  $zip = Join-Path $tmp "repo.zip"
  Write-Host "Downloading winter-coach $ref ..."
  Invoke-WebRequest -Uri "https://github.com/$repo/archive/refs/tags/$ref.zip" -OutFile $zip -UseBasicParsing
  Expand-Archive -Path $zip -DestinationPath $tmp -Force

  $src = Get-ChildItem -LiteralPath $tmp -Directory |
    Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName "winter-coach") } |
    Select-Object -First 1
  if (-not $src) { throw "winter-coach folder not found in archive." }
  $srcSkill = Join-Path $src.FullName "winter-coach"
  Test-Manifest $srcSkill

  New-Item -ItemType Directory -Path $skillsDir -Force | Out-Null
  $dest = Join-Path $skillsDir "winter-coach"
  $backup = $null
  if (Test-Path -LiteralPath $dest) {
    $backup = Join-Path $skillsDir ("winter-coach.bak-" + (Get-Date -Format "yyyyMMdd-HHmmss") + "-" + $PID)
    Move-Item -LiteralPath $dest -Destination $backup
    Write-Host "Backed up old version: $backup"
  }
  try {
    Copy-Item -Recurse -Force -LiteralPath $srcSkill -Destination $dest
    Test-Manifest $dest
    Write-Host "Installed: $dest"
    $vf = Join-Path $dest "VERSION"
    if (Test-Path -LiteralPath $vf) { Write-Host ("Version: " + (Get-Content -LiteralPath $vf -Raw).Trim()) }
    Write-Host "Restart the app or open a new session, then try: I checked in 3 days, may miss 8 days; is the 21-day reward still possible?"
  } catch {
    Write-Host "Install failed, rolling back..."
    if (Test-Path -LiteralPath $dest) { Remove-Item -Recurse -Force -LiteralPath $dest }
    if ($backup -and (Test-Path -LiteralPath $backup)) {
      Move-Item -LiteralPath $backup -Destination $dest
      Write-Host "Old version restored."
    }
    throw
  }
}
finally {
  if (Test-Path -LiteralPath $tmp) { Remove-Item -Recurse -Force -LiteralPath $tmp }
}