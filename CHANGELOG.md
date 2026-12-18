# Changelog

## v4.1.0 - 2026-12-19

基于全量审计的修复版（审计范围：全部文件 + 官方页面交叉核验 + 安装链路实测）。

### 范围与口径
- OPC/FDE 专业赛事移出指导范围：问及时仅给官方赛事规则链接（/2026-winter/rules/competition），移除基线中的 FAQ 级细节与路由展开。
- 补卡额度改为保守口径实算：可用次数 = (2 − 本周已用) + 2 × 未来整周数；需补张数 N = min(缺口, 可补漏签数, 可用次数)；新增自报数⑥本周已用补卡次数、⑦已购未用张数；"最大可达"不再与目标 T 取 min；计划漏签 m 同步进入含补卡公式；新增 discrepancies #7（"剩余次数跨周保留"两种解读待核）。
- 剩余机会 R 显式公式化并附已打/未打算例；输入校验与"今天是否已打"联动；日期与额度要求优先用工具实算。
- 获奖后投稿节奏补全：每轮转盘上限 2 次，拿满后再投不再产生额外奖励收益。

### 时效与维护
- 时效性事实改为"截至读取日"表述（奖池、W1 池内容）。
- 新增 VERSION 文件与 CHANGELOG；README 增加维护节奏（每周日核对奖池/公示，切换点 12/21、12/28、1/4）与赛后归档声明。

### 安装链路
- 安装固定 v4.1.0 标签，不再跟随 main；README 一键命令、Agent 安装提示词、手动 clone 全部锁版本。
- 安装脚本内置逐文件 SHA256 清单校验，失败中止；安装后校验 SKILL.md 与清单并打印版本。
- 覆盖安装前自动备份旧目录为 winter-coach.bak-<时间戳>；安装失败自动回滚恢复旧版。
- install.ps1 显式启用 TLS 1.2（Windows PowerShell 5.1 兼容）；Get-ChildItem 改 -LiteralPath。
- install.sh 的 find|head 改为 find|sed，避免 pipefail 下 SIGPIPE 中断。
- 新增 uninstall.sh / uninstall.ps1：校验目录名与 SKILL.md 后才删除，防误删。
- README 增加一键安装安全提示（执行远程脚本，介意者先审查）。

### 工程
- 新增 scripts/check-consistency.ps1 与 GitHub Actions CI：frontmatter、references 齐全、18 项/9 坑/5 版计数、四话题一致性、关键数字、日期数学、版本一致性、OPC 边界、安装脚本回归、SHA256 清单同步。
- .gitignore 补充 .vscode/、.idea/。

## v4 及更早

见 git 历史（513a473 feat: winter-coach skill v4 with one-line install 等）。