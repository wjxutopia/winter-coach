# winter-coach · 实战季参赛教练

> 商汤小浣熊 2026 冬季「百业千企 AI 实战季」参赛教练 Skill。
> 个人参赛作品，非官方出品，不代表主办方口径；规则以官方页面为准。

## 傻瓜式安装（不用敲代码）

把下面这一行复制给商汤小浣熊（或其他 Agent），让它自己装：

> 帮我安装这个 Skill：https://github.com/wjxutopia/winter-coach 。按 README 装到你所在 Agent 的 Skill 目录（不要写死路径，按你的规范选择），装完确认 SKILL.md 已就位，并用一句话告诉我它能做什么。

## 一句话安装（小浣熊用户，自己敲命令）

macOS / Linux / Git Bash：

```bash
curl -fsSL https://raw.githubusercontent.com/wjxutopia/winter-coach/main/install.sh | bash
```

Windows PowerShell：

```powershell
irm https://raw.githubusercontent.com/wjxutopia/winter-coach/main/install.ps1 | iex
```

这两个脚本默认装到小浣熊的 Skill 目录（可用 `OFFICE_RACCOON_SKILLS_DIR` 或 `SKILL_INSTALL_DIR` 覆盖）。其他 Agent 请按自己的 Skill 目录规范安装，或设置 `SKILL_INSTALL_DIR` 指向目标目录。

## 它能做什么

| 能力 | 你问一句 | 它给你 |
|---|---|---|
| 规则问答+避坑 | “漏签会清零吗？”“补卡值不值？” | 带来源的答案+9 个高频坑速答；三来源口径差异双口径并列 |
| 28 天作战规划 | “我打了 3 天，21 天盲盒怎么保？” | 实算排期：可达性、缺口、补卡经济账、每周投稿节奏 |
| 没点子？选题发散 | “想参赛但不知道做什么” | 场景盘点→≥10 张候选卡→四维评分收敛 top3→可行性检查 |
| 投稿创作辅导 | “帮我写知乎/小红书/公众号/B站/其他版” | 五版模板（含其他通用）+标题 3 选 1+真实截图清单 |
| 提交前预审 | “这篇能交吗？” | 18 项清单逐项 ✅/❌，结论“可提交/需修改(N 项)” |
| 节奏提醒 | “这周要注意什么？” | 周切换奖池/额度/公示要点、1/10 抽奖截止、领奖 14/7 天 |
| 溯源核验 | “官方到底怎么说的？” | 基线没有就重读官方四页面；查不到如实说，不编造 |
| OPC/FDE 入口 | “OPC 怎么参加？” | FAQ 级入口+已知限制；细节先读官方赛事页 |

## 安装后试一句

- “我打卡 3 天了，后面可能漏 8 天，盲盒还有戏吗？”
- “完全没点子，帮我发散一下。”
- “我发在微博，帮我改成通用版。”
- “预审我这篇小红书草稿。”

## 文件结构

```text
winter-coach/
  SKILL.md                 # 路由与原则
  README.md                # 自述
  references/
    rules-baseline.md      # 规则基线（三来源）
    discrepancies.md       # 多来源差异表
    playbook.md            # 规划/创作/节奏
    ideation.md            # 选题发散
    templates.md           # 五版平台模板
    checklist.md           # 18 项提交前预审
install.sh                 # macOS/Linux 安装
install.ps1                # Windows 安装
```

## 更新与卸载

重新运行安装命令即可覆盖更新。

卸载（把 `<你的 Skill 目录>` 换成实际安装目录；小浣熊默认目录见安装说明）：

```bash
rm -rf "<你的 Skill 目录>/winter-coach"
```

Windows PowerShell：

```powershell
Remove-Item -Recurse -Force "<你的 Skill 目录>\winter-coach"
```

## 边界

- 个人参赛作品，非官方出品；规则以官方页面为准，基线读取日期 2026-12-17。
- 不代做每日任务、不自动打卡、不自动投稿、不抓取登录态；个人数据由你自报。
- 不承诺获奖、不编造中奖概率；评选结论只给对照标准的自查意见。
- 真实截图、真实成果是底线；AI 生图/修图冒充使用记录会被取消资格并追回奖励。
- 专业赛事（OPC/FDE）仅给 FAQ 级入口，详情先读官方赛事页。

## 规则来源

- 规则页：https://community.xiaohuanxiong.com/2026-winter/rules/activity
- 活动页：https://community.xiaohuanxiong.com/2026-winter
- 赛事详情：https://community.xiaohuanxiong.com/2026-winter/competition
- 坚果商城：https://community.xiaohuanxiong.com/shop?activity=2026-winter

## License

MIT
