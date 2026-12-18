# winter-coach 一致性自检（本地与 CI 同款）
# 用法: pwsh scripts/check-consistency.ps1   （任意平台，路径相对仓库根）
# 任一 FAIL 时退出码 1。
$ErrorActionPreference = 'Stop'
$repo  = Split-Path -Parent $PSScriptRoot
$skill = Join-Path $repo 'winter-coach'
$ref   = Join-Path $skill 'references'
$out = [System.Collections.Generic.List[string]]::new()

function Check([string]$name, [bool]$cond, [string]$detail) {
  $script:out.Add(('{0,-5} {1} :: {2}' -f $(if ($cond) { 'PASS' } else { 'FAIL' }), $name, $detail))
}

# 1. SKILL.md frontmatter
$skillMd = Join-Path $skill 'SKILL.md'
$raw = Get-Content -LiteralPath $skillMd -Raw
$fmOk = $raw -match '(?s)^---\r?\n(.*?)\r?\n---'
Check 'frontmatter存在' $fmOk 'YAML 头可解析'
$nameVal = ''; $descVal = ''
if ($fmOk) {
  $fm = $Matches[1]
  if ($fm -match '(?m)^name:\s*(.+)$')        { $nameVal = $Matches[1].Trim() }
  if ($fm -match '(?m)^description:\s*(.+)$') { $descVal = $Matches[1].Trim() }
}
Check 'name格式' ($nameVal -match '^[a-z0-9]+(-[a-z0-9]+)*$' -and $nameVal.Length -le 64) "name='$nameVal'"
Check 'description长度' ($descVal.Length -gt 0 -and $descVal.Length -le 1024) "len=$($descVal.Length)"
Check 'SKILL.md行数' ((Get-Content -LiteralPath $skillMd).Count -le 500) "lines=$((Get-Content -LiteralPath $skillMd).Count)"

# 2. references 齐全
$need = @('rules-baseline.md','discrepancies.md','playbook.md','ideation.md','templates.md','checklist.md')
$missing = @($need | Where-Object { -not (Test-Path -LiteralPath (Join-Path $ref $_)) })
Check 'references齐全' ($missing.Count -eq 0) "缺失: $($missing -join ',')"

# 3. 计数: 18项 / 9坑 / 5版
$clCount = @(Select-String -LiteralPath (Join-Path $ref 'checklist.md') -Pattern '^\d+\.').Count
Check '预审清单18项' ($clCount -eq 18) "实际=$clCount"
$disRaw = Get-Content -LiteralPath (Join-Path $ref 'discrepancies.md') -Raw
$pitSection = ($disRaw -split '高频坑速答')[1]
$pitCount = @([regex]::Matches($pitSection, '(?m)^\d+\.')).Count
Check '高频坑9个' ($pitCount -eq 9) "实际=$pitCount"
$tplCount = @(Select-String -LiteralPath (Join-Path $ref 'templates.md') -Pattern '^## .*版').Count
Check '平台模板5版' ($tplCount -eq 5) "实际=$tplCount"

# 4. 四话题跨文件一致
$tag = '#商汤小浣熊 #Datawhale #AI全民出道赛 #百业千企AI实战季'
$mdFiles = Get-ChildItem -LiteralPath $repo -Recurse -Filter '*.md' -File | Where-Object { $_.FullName -notmatch '\\\.git\\|/\.git/' }
$fullTotal = 0; $partTotal = 0
foreach ($f in $mdFiles) {
  $t = Get-Content -LiteralPath $f.FullName -Raw
  $fullTotal += ([regex]::Matches($t, [regex]::Escape($tag))).Count
  $partTotal += ([regex]::Matches($t, '#商汤小浣熊')).Count
}
Check '四话题无变体' ($fullTotal -eq $partTotal -and $fullTotal -ge 5) "完整串=$fullTotal, 首话题出现=$partTotal"

# 5. 关键数字
$baseRaw = Get-Content -LiteralPath (Join-Path $ref 'rules-baseline.md') -Raw
$pbRaw   = Get-Content -LiteralPath (Join-Path $ref 'playbook.md') -Raw
$rdRaw   = Get-Content -LiteralPath (Join-Path $repo 'README.md') -Raw
$tplRaw  = Get-Content -LiteralPath (Join-Path $ref 'templates.md') -Raw
$clRaw   = Get-Content -LiteralPath (Join-Path $ref 'checklist.md') -Raw
Check '补卡单价88' ($baseRaw -match '88 坚果' -and $pbRaw -match '88') 'baseline/playbook'
Check '示例成本264' ($rdRaw -match '264 坚果') 'README 3x88'
Check '投稿上限15' ($baseRaw -match '15 件' -and $pbRaw -match '15 件') 'baseline/playbook'
Check '领奖14/7天' ($baseRaw -match '14 自然日' -and $baseRaw -match '7 自然日') 'baseline'
Check '截图10MB' ($baseRaw -match '10MB' -and $raw -match '10MB' -and $tplRaw -match '10MB' -and $clRaw -match '10MB') '四处一致'
Check '周优秀66元+1000积分' ($baseRaw -match '66 元' -and $baseRaw -match '1000 积分') 'baseline'

# 6. 日期数学
$start = [datetime]'2026-12-14'; $end = [datetime]'2027-01-10'; $today = [datetime]'2026-12-19'
Check '挑战期28天' ((($end - $start).Days + 1) -eq 28) '含端点'
$weeksOk = $true
foreach ($w in @(@('2026-12-14','2026-12-20'),@('2026-12-21','2026-12-27'),@('2026-12-28','2027-01-03'),@('2027-01-04','2027-01-10'))) {
  if ((([datetime]$w[1]) - ([datetime]$w[0])).Days + 1 -ne 7) { $weeksOk = $false }
}
Check '四轮各7天' $weeksOk 'W1~W4'
Check '12/14为周一' ($start.DayOfWeek -eq 'Monday') "$($start.DayOfWeek)"
$R = ($end - $today).Days + 1
Check 'README示例数学' ($R -eq 23 -and (3 + $R -eq 26) -and (26 - 8 -eq 18) -and (21 - 18 -eq 3) -and (3 * 88 -eq 264)) "R=$R, 26/18/3/264"

# 7. 版本一致性
$verFile = Join-Path $skill 'VERSION'
$ver = if (Test-Path -LiteralPath $verFile) { (Get-Content -LiteralPath $verFile -Raw).Trim() } else { '' }
Check 'VERSION存在' ($ver -match '^v\d+\.\d+\.\d+$') "ver='$ver'"
$chRaw = Get-Content -LiteralPath (Join-Path $repo 'CHANGELOG.md') -Raw
Check 'CHANGELOG含当前版本' ($chRaw -match [regex]::Escape("## $ver")) $ver
Check 'README徽章含当前版本' ($rdRaw -match [regex]::Escape("status-$ver")) $ver

# 8. OPC/FDE 边界（不在指导范围，仅给链接）
$compUrl = 'https://community.xiaohuanxiong.com/2026-winter/rules/competition'
Check 'OPC边界路由' ($raw.Contains($compUrl) -and $raw -match '不在指导范围') 'SKILL.md 仅给链接'
Check 'OPC细节已移除' ($raw -notmatch 'OPC 5 件' -and $baseRaw -notmatch '跨端合计') '无 FAQ 级展开'

# 9. R 显式公式与校验联动
Check 'R显式公式' ($pbRaw -match '2027-01-10 − 今天' -and $pbRaw -match '今天未打 \? 1 : 0') 'playbook'
Check 'd校验联动今天是否已打' ($pbRaw -match '今天未打时 d ≤ 该天数 − 1') 'playbook'
Check '补卡保守口径' ($pbRaw -match '2 − 本周已用次数' -and $pbRaw -match '不与目标 T 取 min') 'playbook'

# 10. 安装脚本回归
$ps1 = Get-Content -LiteralPath (Join-Path $repo 'install.ps1') -Raw
$sh  = Get-Content -LiteralPath (Join-Path $repo 'install.sh') -Raw
Check '安装锁定标签' ($ps1.Contains('refs/tags/$ref')) 'ps1 使用 refs/tags/$ref'
Check 'sh锁定标签' ($sh.Contains('refs/tags/${REF}')) 'sh 使用 refs/tags/${REF}'
Check '不跟随main' ($ps1 -notmatch 'refs/heads' -and $sh -notmatch 'refs/heads') '两脚本'
$ps1Need = '$ref  = "' + $ver + '"'
$shNeed  = 'REF="' + $ver + '"'
Check '标签==VERSION' ($ps1.Contains($ps1Need) -and $sh.Contains($shNeed)) "ver=$ver"
Check 'ps1 TLS1.2' ($ps1 -match 'SecurityProtocol') 'PS5.1 兼容'
Check '覆盖前备份' ($ps1 -match 'bak-' -and $sh -match 'bak-') '两脚本'
Check 'sh无SIGPIPE隐患' ($sh -match "sed -n '1p'" -and $sh -notmatch '\| head') 'find|sed'
Check 'ps1 LiteralPath' ($ps1 -match 'Get-ChildItem -LiteralPath') '安装脚本'
Check '安装后校验SKILL.md' ($ps1 -match 'Test-Manifest' -and $sh -match 'verify') '两脚本'
$us = Join-Path $repo 'uninstall.sh'; $up = Join-Path $repo 'uninstall.ps1'
Check '卸载脚本存在且防误删' ((Test-Path -LiteralPath $us) -and (Test-Path -LiteralPath $up) -and (Get-Content -LiteralPath $us -Raw) -match 'SKILL.md' -and (Get-Content -LiteralPath $up -Raw) -match 'SKILL.md') '校验后才删除'

# 11. SHA256 清单与仓库内容同步
$actual = @{}
Get-ChildItem -LiteralPath $skill -Recurse -File | ForEach-Object {
  $rel = $_.FullName.Substring($skill.Length + 1).Replace('\','/')
  $actual[$rel] = (Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
}
$ps1Manifest = @{}
foreach ($m in [regex]::Matches($ps1, '"([^"]+)"\s*=\s*"([0-9a-f]{64})"')) { $ps1Manifest[$m.Groups[1].Value] = $m.Groups[2].Value }
$shManifest = @{}
foreach ($m in [regex]::Matches($sh, '(?m)^([0-9a-f]{64})  ([^\r\n]+)$')) { $shManifest[$m.Groups[2].Value.Trim()] = $m.Groups[1].Value }
$setOk = ($ps1Manifest.Count -eq $actual.Count) -and ($shManifest.Count -eq $actual.Count)
$hashOk = $true
foreach ($k in $actual.Keys) {
  if (-not $ps1Manifest.ContainsKey($k) -or $ps1Manifest[$k] -ne $actual[$k]) { $hashOk = $false }
  if (-not $shManifest.ContainsKey($k) -or $shManifest[$k] -ne $actual[$k]) { $hashOk = $false }
}
Check '清单覆盖全部文件' $setOk "actual=$($actual.Count) ps1=$($ps1Manifest.Count) sh=$($shManifest.Count)"
Check '清单哈希同步' $hashOk '改动 Skill 内容后须同步更新两安装脚本的清单'

$out | ForEach-Object { $_ }
$fails = @($out | Where-Object { $_ -match '^FAIL' }).Count
"`n汇总: PASS=$(@($out | Where-Object { $_ -match '^PASS' }).Count) FAIL=$fails"
if ($fails -gt 0) { exit 1 } else { exit 0 }