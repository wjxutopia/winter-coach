#!/usr/bin/env bash
set -euo pipefail

REPO="wjxutopia/winter-coach"
REF="v4.1.0"   # 固定标签版本，不跟随 main
SKILLS_DIR="${OFFICE_RACCOON_SKILLS_DIR:-${SKILL_INSTALL_DIR:-$HOME/.office-raccoon/agent/skills}}"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

command -v curl >/dev/null 2>&1 || { echo "需要 curl，请先安装。" >&2; exit 1; }
command -v tar >/dev/null 2>&1 || { echo "需要 tar，请先安装。" >&2; exit 1; }

# SHA256 工具：Linux 用 sha256sum，macOS 用 shasum
SHA_CMD=""
if command -v sha256sum >/dev/null 2>&1; then
  SHA_CMD="sha256sum"
elif command -v shasum >/dev/null 2>&1; then
  SHA_CMD="shasum -a 256"
fi

echo "下载 winter-coach ${REF} ..."
curl -fsSL "https://github.com/${REPO}/archive/refs/tags/${REF}.tar.gz" | tar -xz -C "$TMP_DIR"

SRC="$(find "$TMP_DIR" -type d -name winter-coach -print | sed -n '1p')"
if [ -z "$SRC" ]; then
  echo "未在压缩包中找到 winter-coach 目录。" >&2
  exit 1
fi

# 逐文件 SHA256 清单（与标签内容一致；CI 会校验清单未过期）
MANIFEST="
b0c2133e942c1c119a9e92f6d56deb69e6b3a298084ca603c24199a85848515b  README.md
c69db9ca6c33cffd7790d88ca7d440f103d121491e826547a690945a2514b2a6  references/checklist.md
739bba1b7c4342ec67507c764c0a7a6d53cd0d1a561f0c478067924a43607599  references/discrepancies.md
b2c57ea751317ee42560d4265088e89adf40c543c9710807c2bc40e7f28bd3ae  references/ideation.md
df0ab6bc53dee9dbdaf49189af2bfdcd7a534f0f46cea0008622b9dc78ca4d67  references/playbook.md
6503eed72a56f3dee4266b41b9b791216c1a8faff9ae6e6c2c7680ea82805fc8  references/rules-baseline.md
5a1a4f0677adcdc3368eb666061f623b5a2fac0dc9fb4fa4b4dd48ec615ee3e8  references/templates.md
a42be5acad442ec86f7b3b45d0eb4f5dec19e69829c1435ccb6acb69cd41bb44  SKILL.md
591ab37fb5a352b2936a1b77760f207115eab326a55dc6c745a99b44b72129a0  VERSION
"

verify() {
  local dir="$1" hash rel actual
  while read -r hash rel; do
    if [ -z "$hash" ]; then continue; fi
    if [ ! -f "$dir/$rel" ]; then
      echo "校验失败：缺少文件 $rel" >&2
      return 1
    fi
    if [ -n "$SHA_CMD" ]; then
      actual="$($SHA_CMD "$dir/$rel" | cut -d' ' -f1)"
      if [ "$actual" != "$hash" ]; then
        echo "校验失败：$rel SHA256 不匹配" >&2
        return 1
      fi
    fi
  done <<< "$MANIFEST"
  if [ ! -f "$dir/SKILL.md" ]; then
    echo "校验失败：SKILL.md 不存在" >&2
    return 1
  fi
  return 0
}

if [ -z "$SHA_CMD" ]; then
  echo "警告：未找到 sha256sum/shasum，跳过完整性校验。" >&2
fi

if ! verify "$SRC"; then
  echo "安装包完整性校验未通过，已中止（未改动现有安装）。" >&2
  exit 1
fi

mkdir -p "$SKILLS_DIR"
DEST="$SKILLS_DIR/winter-coach"
BACKUP=""
if [ -d "$DEST" ]; then
  BACKUP="$SKILLS_DIR/winter-coach.bak-$(date +%Y%m%d-%H%M%S)-$$"
  mv "$DEST" "$BACKUP"
  echo "已备份旧版本：$BACKUP"
fi

if cp -R "$SRC" "$DEST" && verify "$DEST"; then
  echo "已安装：$DEST"
  if [ -f "$DEST/VERSION" ]; then
    echo "版本：$(cat "$DEST/VERSION")"
  fi
  echo "请重启或新开一个会话，然后试一句：我打卡 3 天了，后面漏 8 天，21 天还有戏吗？"
else
  echo "安装失败，正在回滚..." >&2
  rm -rf "$DEST"
  if [ -n "$BACKUP" ] && [ -d "$BACKUP" ]; then
    mv "$BACKUP" "$DEST"
    echo "已恢复旧版本。" >&2
  fi
  exit 1
fi