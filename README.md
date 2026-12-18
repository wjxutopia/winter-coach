<div align="center">

# 🦝 winter-coach

**把 21 天打卡、AI 全民出道赛和 28 天参赛节奏，交给一个会算账、会改稿、会预审的参赛教练。**

商汤小浣熊 2026 冬季「百业千企 AI 实战季」· 个人参赛作品 · 非官方

[![License](https://img.shields.io/badge/license-MIT-green)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20macOS%20%7C%20Linux-lightgrey)](#install)
[![Agent Skill](https://img.shields.io/badge/agent-skill-8b5cf6)](#features)
[![Status](https://img.shields.io/badge/status-v4.1.0-blue)](#update)
[![GitHub stars](https://img.shields.io/github/stars/wjxutopia/winter-coach?style=social)](https://github.com/wjxutopia/winter-coach/stargazers)

[⚡ 一键安装](#install) · [✨ 能力](#features) · [🚀 使用](#usage) · [🧩 五版模板](#templates) · [🧠 工作原理](#how) · [❓ 排错](#faq) · [🛡 边界](#safety)

</div>

---

## ✨ 为什么是它

> 官方活动页负责「打卡、投稿、抽奖」；它负责官方没做的四件事：**解释、规划、辅导、预审**。

- 🧭 **规则不再散落**：规则页 / 活动页 / FAQ 三来源合并，逐条带来源；口径冲突双口径并列，不替官方裁决
- 🧮 **规划不是拍脑袋**：可达性、缺口、补卡周额度、计划漏签，全部按日期实算
- ✍️ **投稿不用从零想**：知乎 / 小红书 / 公众号 / B站 / 其他，五版模板 + 标题 3 选 1
- ✅ **提交前先自查**：18 项清单逐项 ✅/❌，直接给「可提交 / 需修改（N 项）」
- 💡 **没点子也能开工**：场景盘点 → ≥10 张候选卡 → 四维评分 → 可行性检查
- 🔍 **查不到就说查不到**：基线没有就回官方页面溯源；不编造、不猜概率
- 🛡 **克制**：不代做、不自动打卡、不自动投稿、不抓登录态；个人数据由你自报

## 🎥 效果一览

```text
你：我打卡 3 天了，后面可能漏 8 天，21 天盲盒还有戏吗？
教练：以 2026-12-19 为例：R=23（含今天），从今天起每天打满可到 26 天，21 天稳达。
      若确定漏 8 天 → 最大 18 天，缺口 3；需 3 张补卡（264 坚果），每周≤2 次。
      补卡不预购，漏签后买；不想买卡就从今天起每天打满。
```

<a id="install"></a>

## ⚡ 一键安装

### 给 Agent 的一句话（推荐，不用敲代码）

把下面这一行复制给商汤小浣熊（或其他 Agent），让它自己装：

> 帮我安装这个 Skill 的 v4.1.0 版本：https://github.com/wjxutopia/winter-coach/tree/v4.1.0 。按该版本 README 装到你所在 Agent 的 Skill 目录（不要写死路径，按你的规范选择），装完确认 SKILL.md 已就位，并用一句话告诉我它能做什么。

### 自己敲命令（小浣熊用户）

macOS / Linux / Git Bash：

```bash
curl -fsSL https://raw.githubusercontent.com/wjxutopia/winter-coach/v4.1.0/install.sh | bash
```

Windows PowerShell：

```powershell
irm https://raw.githubusercontent.com/wjxutopia/winter-coach/v4.1.0/install.ps1 | iex
```

这两个脚本默认装到小浣熊的 Skill 目录（可用 `OFFICE_RACCOON_SKILLS_DIR` 或 `SKILL_INSTALL_DIR` 覆盖）。其他 Agent 请按自己的 Skill 目录规范安装，或设置 `SKILL_INSTALL_DIR` 指向目标目录。

安装说明：

- 固定下载 **v4.1.0 标签**版本（不跟随 main），内置逐文件 SHA256 校验，校验失败会中止并回滚。
- 覆盖安装前自动把旧目录备份为 `winter-coach.bak-<时间戳>`，装完打印实际路径与版本。
- 一键安装会下载并执行远程脚本；介意者先 `git clone` 审查后手动复制。
- `install.ps1` 输出为英文：为兼容 Windows PowerShell 5.1 保持纯 ASCII，属有意取舍。

### 手动安装

```bash
git clone --branch v4.1.0 --depth 1 https://github.com/wjxutopia/winter-coach.git
cp -R winter-coach/winter-coach "<你的 Skill 目录>/winter-coach"
```

Windows PowerShell：

```powershell
git clone --branch v4.1.0 --depth 1 https://github.com/wjxutopia/winter-coach.git
Copy-Item -Recurse winter-coach\winter-coach "<你的 Skill 目录>\winter-coach"
```

装完重启或新开一个会话，试一句：**“漏签会清零吗？补卡值不值？”**

<a id="features"></a>

## ✨ 它能做什么

| 能力 | 你问一句 | 它给你 |
|---|---|---|
| 🧭 规则问答 + 避坑 | “漏签会清零吗？”“补卡值不值？” | 带来源的答案 + 9 个高频坑速答；三来源差异双口径并列 |
| 🧮 28 天作战规划 | “我打了 3 天，21 天盲盒怎么保？” | 实算排期：可达性、缺口、补卡经济账、每周投稿节奏 |
| 💡 没点子？选题发散 | “想参赛但不知道做什么” | 场景盘点 → ≥10 张候选卡 → 四维评分收敛 top3 → 可行性检查 |
| ✍️ 投稿创作辅导 | “帮我写知乎 / 小红书 / 公众号 / B站 / 其他版” | 五版模板 + 标题 3 选 1 + 真实截图清单 |
| ✅ 提交前预审 | “这篇能交吗？” | 18 项清单逐项 ✅/❌，结论“可提交 / 需修改（N 项）” |
| ⏰ 节奏提醒 | “这周要注意什么？” | 周切换奖池 / 额度 / 公示要点、1/10 抽奖截止、领奖 14/7 天 |
| 🔍 溯源核验 | “官方到底怎么说的？” | 基线没有就重读官方规则页/活动页/商城；查不到如实说，不编造 |

<a id="usage"></a>

## 🚀 使用

装好后，直接对 Agent 说：

- “我打卡 3 天了，后面可能漏 8 天，盲盒还有戏吗？”→ 规划 + 补卡决策
- “完全没点子，帮我发散一下。”→ 选题卡片 + 评分收敛
- “帮我写小红书 / B站 / 微博版。”→ 对应平台模板
- “预审我这篇草稿。”→ 18 项清单结论
- “这周要注意什么？”→ 周切换与截止日提醒

<a id="templates"></a>

## 🧩 五版平台模板

| 平台 | 适合 | 关键动作 |
|---|---|---|
| 知乎 | 长文、重过程与可核验 | 背景 → 过程截图 + 提示词 → 成果 → 复盘 |
| 小红书 | 图文、重首图与清单感 | 6–9 图；首图强利益；正文≤1000 字（按平台规则） |
| 公众号 | 叙事、重完整与转载性 | 引子 → 任务拆解 → 实录 → 方法小结 |
| B站 | 视频优先、录屏证据最强 | 3–6 分钟（教练建议）；简介第一行四话题 |
| 其他 | 微博 / 抖音 / 掘金 / 豆瓣等 | 先问平台与形态；通用结构 + 平台速查 |

四话题原样带：`#商汤小浣熊 #Datawhale #AI全民出道赛 #百业千企AI实战季`

<a id="how"></a>

## 🧠 工作原理

```text
你的问题
  → SKILL.md 路由
  → rules-baseline / discrepancies    # 规则与口径
  → playbook / ideation / templates   # 规划、选题、改稿
  → checklist                         # 18 项提交前预审
  → 带来源的回答 / 可执行清单
```

规则基线读取日期 **2026-12-17**；官方可修订规则，“最新”类问题会先溯源再答。查不到就明确说“官方页面未找到”，给核验渠道，不填空编造。

<a id="faq"></a>

## ❓ 排错

| 症状 | 处理 |
|---|---|
| 一键安装 404 / 网络失败 | 检查 raw.githubusercontent.com 是否可访问；或 `git clone` 后手动复制 |
| `curl` / `tar` 缺失 | 先安装 curl 与 tar；Windows 用 PowerShell 脚本 |
| PowerShell 不让执行 | 在当前会话允许脚本执行，或改用 Git Bash 的 `install.sh` |
| 装完 Skill 不出现 | 重启或新开会话；脚本会打印实际安装路径，按路径核对 |
| 想回退到旧版本 | 覆盖安装时旧目录已备份为 `winter-coach.bak-<时间戳>`；删除新目录后把备份改回 `winter-coach` 即可 |
| 想装到其他 Agent | 设 `SKILL_INSTALL_DIR`，或手动复制到它的 Skill 目录 |
| 问规则答“未找到” | 该细节官方页面未载；按提示去规则页/客服/交流群核验 |
| 能自动打卡 / 投稿吗 | 不能；它只辅导，不代做 |
| 能保证获奖吗 | 不能；只给对照评选标准的自查意见 |

<a id="update"></a>

## 🔄 更新与卸载

重新运行安装命令即可覆盖更新（旧目录自动备份为 `winter-coach.bak-<时间戳>`，确认新版无误后可自行删除备份）。

卸载脚本（校验目录名与 SKILL.md 后才删除，防误删；支持与安装相同的目录覆盖变量）：

```bash
curl -fsSL https://raw.githubusercontent.com/wjxutopia/winter-coach/v4.1.0/uninstall.sh | bash
```

```powershell
irm https://raw.githubusercontent.com/wjxutopia/winter-coach/v4.1.0/uninstall.ps1 | iex
```

或手动卸载（把 `<你的 Skill 目录>` 换成实际安装目录）：

```bash
rm -rf "<你的 Skill 目录>/winter-coach"
```

Windows PowerShell：

```powershell
Remove-Item -Recurse -Force "<你的 Skill 目录>\winter-coach"
```

<a id="safety"></a>

## 🛡 边界与合规

- 个人参赛作品，**非官方出品**，不代表主办方口径；规则以官方页面为准。
- 不代做每日任务、不自动打卡、不自动投稿、不抓取登录态；个人数据由你自报。
- 不承诺获奖、不编造中奖概率；评选结论只给对照标准的自查意见。
- 真实截图、真实成果是底线；AI 生图 / 修图冒充使用记录会被取消资格并追回奖励。
- 涉及客户、企业、个人信息请脱敏；敏感内容先获授权。
- OPC / FDE 专业赛事不在指导范围；问及时仅给官方赛事规则页链接：https://community.xiaohuanxiong.com/2026-winter/rules/competition ，细节以官方页面为准。

<a id="maintenance"></a>

## 🗓 维护与时效

- 基线读取日期 2026-12-17；奖池、公示名单等时效性信息以官方最新公布为准，回答"当前"类问题先溯源。
- 维护节奏：每周日核对新奖池与上一周优秀公示并更新基线（周切换点 12/21、12/28、1/4）；改动基线须附官方链接与读取日期。
- 版本记录见 [CHANGELOG.md](CHANGELOG.md)；Skill 目录内 `VERSION` 文件标识当前版本，安装脚本会打印。
- 挑战期 2027-01-10 结束（实战季整体至 2027-02-28）；活动结束后本仓库将加归档声明，规则以官方历史页面为准。

## 📁 项目结构

```text
winter-coach/
├── README.md                 # 你正在看的这份
├── LICENSE                   # MIT
├── CHANGELOG.md              # 版本记录
├── install.sh                # macOS / Linux 安装（固定标签 + SHA256 校验）
├── install.ps1               # Windows PowerShell 安装
├── uninstall.sh              # 卸载（校验后删除）
├── uninstall.ps1
├── scripts/
│   └── check-consistency.ps1 # 一致性自检（CI 同款）
├── .github/workflows/check.yml
└── winter-coach/
    ├── SKILL.md              # 路由与原则
    ├── README.md             # Skill 自述
    ├── VERSION               # 版本标识
    └── references/
        ├── rules-baseline.md # 三来源规则基线
        ├── discrepancies.md  # 多来源差异表
        ├── playbook.md       # 规划 / 创作 / 节奏
        ├── ideation.md       # 选题发散
        ├── templates.md      # 五版平台模板
        └── checklist.md      # 18 项提交前预审
```

## 📚 规则来源

- 规则页：https://community.xiaohuanxiong.com/2026-winter/rules/activity
- 活动页：https://community.xiaohuanxiong.com/2026-winter
- 坚果商城：https://community.xiaohuanxiong.com/shop?activity=2026-winter
- 专业赛事规则（OPC/FDE 仅指引链接，不在辅导范围）：https://community.xiaohuanxiong.com/2026-winter/rules/competition

## 🤝 贡献

欢迎 Issue / PR。改动规则基线时请附官方链接与读取日期；新增模板请保持“真实、可核验、不夸大”；安装脚本请同时验证 macOS / Linux 与 Windows PowerShell。改动后请运行 `pwsh scripts/check-consistency.ps1`（CI 会自动执行同款检查）。

## 📄 License

MIT

<div align="center">

**如果它帮你少踩一个坑，欢迎点一个 ⭐ Star。**

</div>
