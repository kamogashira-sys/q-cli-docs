#!/usr/bin/env bash
# check-notation.sh - kiro-docs コマンド・フラグ表記の禁止パターンチェック
#
# 使用方法:
#   ./scripts/kiro-docs/check-notation.sh
#
# 機能:
#   実機（kiro-cli 2.10.0, 2026-07-04 検証。(a) は kiro-cli 3.8.0 で再確認）に
#   存在しない、または本プロジェクトの標準表記に反するコマンド・フラグ表記の混入を検出する。
#
# 禁止パターンと正表記:
#   (a) --legacy-ui の単独使用   → --classic（または「`--legacy-ui`（別名 `--classic`）」の併記）
#       ※ 実機 3.8.0 では、ルートの kiro-cli --help・--help-all と chat --help のいずれも
#         `--legacy-ui [aliases: --classic]`（--legacy-ui が正式名、--classic は別名）。
#         3.0.0 以降このフラグは Classic の移行画面（Classic upgrade prompt）を出すだけ。
#         本プロジェクトは --classic を主表記とし、--legacy-ui は「`--legacy-ui`（別名 `--classic`）」
#         の併記に限って許容する（併記でない --legacy-ui を禁止）
#   (b) kiro auth              → kiro-cli login（auth サブコマンドは存在しない）
#   (c) settings set KEY       → kiro-cli settings KEY VALUE（set サブコマンドは存在しない）
#   (d) kiro chat / kiro login → kiro-cli chat / kiro-cli login
#       （`kiro` 単体は kiro-command-router 導入後のみ有効）
#
# 設計メモ:
#   - 除外: .bak / *_update_plan.md / 06_embedded-docs / 05_meta（手順書・テンプレ・事例集）
#     （check-consistency.sh と同一の除外ルール）
#   - `kiro chat` の検索は `kiro-cli chat` に誤マッチしない（`kiro` 直後が `-` のため）

set -euo pipefail

cd "$(dirname "$0")/../.."

echo "=== kiro-docs コマンド表記チェック ==="
echo ""

errors=0

exclude_paths() {
    grep -v '\.bak' \
        | grep -v '_update_plan' \
        | grep -v '06_embedded-docs' \
        | grep -v 'kiro-docs/05_meta'
}

check_pattern() {
    local pattern="$1"
    local correct="$2"
    local hits
    hits=$(grep -rnE --include="*.md" -e "$pattern" kiro-docs/ README.md \
        | exclude_paths || true)
    if [ -n "$hits" ]; then
        echo "❌ 禁止パターン '$pattern' を検出（正表記: $correct）:"
        echo "$hits" | sed 's/^/     /'
        errors=$((errors + 1))
    fi
}

echo "🔍 (a) --legacy-ui（単独使用は禁止。主表記は --classic、併記は「\`--legacy-ui\`（別名 \`--classic\`）」のみ許容）を検証中..."
# 許容する併記を取り除いた後も --legacy-ui が残る行だけを違反とする
ALLOWED_LEGACY='`--legacy-ui`（別名 `--classic`）'
hits_a=$(grep -rnF --include="*.md" -e '--legacy-ui' kiro-docs/ README.md \
    | exclude_paths \
    | while IFS= read -r line; do
        rest="${line//"$ALLOWED_LEGACY"/}"
        case "$rest" in
            *--legacy-ui*) echo "$line" ;;
        esac
    done || true)
if [ -n "$hits_a" ]; then
    echo "❌ 禁止パターン '--legacy-ui' の単独使用を検出（正表記: --classic、または ${ALLOWED_LEGACY}）:"
    echo "$hits_a" | sed 's/^/     /'
    errors=$((errors + 1))
fi

echo "🔍 (b) kiro auth（存在しないサブコマンド）を検証中..."
check_pattern 'kiro(-cli)? auth' 'kiro-cli login'

echo "🔍 (c) settings set（存在しないサブコマンド）を検証中..."
check_pattern 'settings set [a-zA-Z]' 'kiro-cli settings KEY VALUE'

echo "🔍 (d) kiro 単体コマンド（kiro chat / kiro login 等）を検証中..."
check_pattern 'kiro (chat|login|logout|settings|agent|mcp|update|doctor)\b' 'kiro-cli <subcommand>'

echo ""
echo "=== チェック結果 ==="
echo "検出カテゴリ数: $errors"

if [ "$errors" -gt 0 ]; then
    echo ""
    echo "❌ コマンド表記チェックに失敗しました"
    exit 1
else
    echo ""
    echo "✅ コマンド表記は問題ありません"
    exit 0
fi
