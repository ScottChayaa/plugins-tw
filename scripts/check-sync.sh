#!/usr/bin/env bash
set -euo pipefail

UPSTREAM_DIR="${UPSTREAM_DIR:-/home/scott/github/plugins}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
LOG_FILE="$REPO_DIR/TRANSLATION_LOG.md"

if [[ ! -d "$UPSTREAM_DIR/.git" ]]; then
  echo "找不到原版 git 倉庫：$UPSTREAM_DIR" >&2
  exit 1
fi

BASE_COMMIT="$(grep -E '^-\s*\*\*基準 Commit\*\*：' "$LOG_FILE" | head -n1 | grep -oE '[0-9a-f]{7,40}' | head -n1 || true)"
if [[ -z "$BASE_COMMIT" ]]; then
  echo "無法從 $LOG_FILE 解析基準 Commit" >&2
  exit 1
fi

HEAD_COMMIT="$(git -C "$UPSTREAM_DIR" rev-parse --short HEAD)"
echo "原版倉庫：$UPSTREAM_DIR"
echo "上次同步 Commit：$BASE_COMMIT"
echo "目前原版 HEAD：$HEAD_COMMIT"
echo ""

if [[ "${1:-}" == "--diff" ]]; then
  git -C "$UPSTREAM_DIR" diff "$BASE_COMMIT..HEAD" -- pstack/skills/
else
  CHANGES="$(git -C "$UPSTREAM_DIR" diff --name-status "$BASE_COMMIT..HEAD" -- pstack/skills/)"
  if [[ -z "$CHANGES" ]]; then
    echo "✅ pstack/skills/ 自 $BASE_COMMIT 以來沒有任何變更。"
  else
    echo "⚠️ 以下 pstack/skills/ 檔案有變更："
    echo "$CHANGES"
    echo ""
    echo "執行 ./scripts/check-sync.sh --diff 可檢視完整差異。"
  fi
fi
