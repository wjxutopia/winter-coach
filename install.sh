#!/usr/bin/env bash
set -euo pipefail

REPO="wjxutopia/winter-coach"
BRANCH="main"
SKILLS_DIR="${OFFICE_RACCOON_SKILLS_DIR:-${SKILL_INSTALL_DIR:-$HOME/.office-raccoon/agent/skills}}"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

command -v curl >/dev/null 2>&1 || { echo "需要 curl，请先安装。" >&2; exit 1; }
command -v tar >/dev/null 2>&1 || { echo "需要 tar，请先安装。" >&2; exit 1; }

echo "下载 winter-coach ..."
curl -fsSL "https://github.com/${REPO}/archive/refs/heads/${BRANCH}.tar.gz" | tar -xz -C "$TMP_DIR"

SRC="$(find "$TMP_DIR" -type d -name winter-coach | head -n 1)"
if [ -z "$SRC" ]; then
  echo "未在压缩包中找到 winter-coach 目录。" >&2
  exit 1
fi

mkdir -p "$SKILLS_DIR"
rm -rf "$SKILLS_DIR/winter-coach"
cp -R "$SRC" "$SKILLS_DIR/winter-coach"

echo "已安装：$SKILLS_DIR/winter-coach"
echo "请重启小浣熊或新开一个会话，然后试一句：我打卡 3 天了，后面漏 8 天，21 天还有戏吗？"
