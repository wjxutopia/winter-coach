$ErrorActionPreference = "Stop"

$repo = "wjxutopia/winter-coach"
$branch = "main"
$skillsDir = if ($env:OFFICE_RACCOON_SKILLS_DIR) { $env:OFFICE_RACCOON_SKILLS_DIR } else { Join-Path $HOME ".office-raccoon\agent\skills" }
$tmp = Join-Path $env:TEMP ("winter-coach-" + [guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $tmp -Force | Out-Null

try {
  $zip = Join-Path $tmp "repo.zip"
  Write-Host "下载 winter-coach ..."
  Invoke-WebRequest -Uri "https://github.com/$repo/archive/refs/heads/$branch.zip" -OutFile $zip
  Expand-Archive -Path $zip -DestinationPath $tmp -Force

  $src = Get-ChildItem -Path $tmp -Directory |
    Where-Object { Test-Path (Join-Path $_.FullName "winter-coach") } |
    Select-Object -First 1
  if (-not $src) { throw "未在压缩包中找到 winter-coach 目录。" }

  New-Item -ItemType Directory -Path $skillsDir -Force | Out-Null
  $dest = Join-Path $skillsDir "winter-coach"
  if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
  Copy-Item -Recurse -Force (Join-Path $src.FullName "winter-coach") $dest

  Write-Host "已安装：$dest"
  Write-Host "请重启小浣熊或新开一个会话，然后试一句：我打卡 3 天了，后面漏 8 天，21 天还有戏吗？"
}
finally {
  if (Test-Path $tmp) { Remove-Item -Recurse -Force $tmp }
}
