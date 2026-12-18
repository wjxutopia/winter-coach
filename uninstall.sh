#!/usr/bin/env bash
set -euo pipefail

SKILLS_DIR="${OFFICE_RACCOON_SKILLS_DIR:-${SKILL_INSTALL_DIR:-$HOME/.office-raccoon/agent/skills}}"
TARGET="$SKILLS_DIR/winter-coach"

if [ ! -d "$TARGET" ]; then
  echo "未找到已安装的 winter-coach：$TARGET" >&2
  exit 1
fi
if [ ! -f "$TARGET/SKILL.md" ]; then
  echo "目标目录不含 SKILL.md，为防误删已中止：$TARGET" >&2
  exit 1
fi

rm -rf "$TARGET"
echo "已卸载：$TARGET"
echo "如有 winter-coach.bak-* 备份目录，未做改动，可自行删除。"