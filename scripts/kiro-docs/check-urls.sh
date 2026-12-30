#!/usr/bin/env bash
# check-urls.sh - kiro-docs 外部URL実在性チェック
#
# 使用方法:
#   ./scripts/kiro-docs/check-urls.sh              # kiro-docs 内の全URLをチェック
#   ./scripts/kiro-docs/check-urls.sh --dry-run    # URL抽出のみ
#   ./scripts/kiro-docs/check-urls.sh --sample 10  # 先頭10件のみ
#   ./scripts/kiro-docs/check-urls.sh --important  # v2.7.x 重要公式URLのみ確実にチェック
#
# 機能:
#   - kiro-docs/**/*.md とルート README.md の外部URLを抽出し HTTP ステータス（2xx/3xx）を確認
#   - 除外: .bak / *_update_plan.md / 06_embedded-docs / 05_meta / localhost / プレースホルダ / GitHub API

set -euo pipefail

MODE="all"
SAMPLE_SIZE=0
case "${1:-}" in
    --dry-run)   MODE="dry-run" ;;
    --sample)    MODE="sample"; SAMPLE_SIZE="${2:-10}" ;;
    --important) MODE="important" ;;
esac

cd "$(dirname "$0")/../.."

echo "=== kiro-docs 外部URL実在性チェック（mode=$MODE） ==="
echo ""

TEMP_URLS="/tmp/check-kiro-urls-$$.txt"
trap "rm -f $TEMP_URLS" EXIT

check_one() {
    # $1=URL  -> echo status, return 0 if 2xx/3xx
    local url="$1" status
    status=$(curl -I -s -o /dev/null -w "%{http_code}" "$url" \
        --max-time 15 --retry 2 --retry-delay 1 -L 2>/dev/null || echo "000")
    echo "$status"
}

# 移転スタブ検出: 本文に "moved to <a href=" が含まれる場合、実体のない移転案内ページと判定する。
# 200 を返すが実体を持たないページ（例: 旧URL体系のスタブ）を検出する目的。
# 戻り値: 移転先URLがあれば標準出力に出力（1行）、なければ何も出力しない。
check_moved_stub() {
    local url="$1" body target
    body=$(curl -s "$url" --max-time 15 --retry 2 --retry-delay 1 -L 2>/dev/null || echo "")
    target=$(printf '%s' "$body" | grep -oE 'moved to <a href="[^"]+"' | head -1 | sed -E 's/.*href="([^"]+)".*/\1/')
    if [ -n "$target" ]; then
        echo "$target"
    fi
}

# ---- important モード: 厳選した公式URL ----
if [ "$MODE" = "important" ]; then
    IMPORTANT_URLS=(
        "https://kiro.dev/changelog/cli/"
        "https://kiro.dev/changelog/cli/3-13/"
        "https://kiro.dev/changelog/cli/3-12/"
        "https://kiro.dev/changelog/cli/3-11-1/"
        "https://kiro.dev/changelog/cli/3-11/"
        "https://kiro.dev/changelog/cli/3-10/"
        "https://kiro.dev/changelog/cli/3-9/"
        "https://kiro.dev/changelog/cli/3-8-1/"
        "https://kiro.dev/changelog/cli/memory-sync-in-kiro-cli/"
        "https://kiro.dev/changelog/cli/introducing-kiro-reviewer-preview-cli/"
        "https://kiro.dev/changelog/cli/3-7/"
        "https://kiro.dev/changelog/cli/3-6/"
        "https://kiro.dev/changelog/cli/3-5/"
        "https://kiro.dev/changelog/cli/3-4/"
        "https://kiro.dev/changelog/cli/3-3/"
        "https://kiro.dev/changelog/cli/3-2-1/"
        "https://kiro.dev/changelog/cli/3-2/"
        "https://kiro.dev/changelog/cli/3-1/"
        "https://kiro.dev/changelog/cli/3-0/"
        "https://kiro.dev/changelog/cli/2-37/"
        "https://kiro.dev/changelog/cli/2-36/"
        "https://kiro.dev/changelog/cli/2-35/"
        "https://kiro.dev/changelog/cli/2-34/"
        "https://kiro.dev/changelog/cli/2-33-1/"
        "https://kiro.dev/changelog/cli/2-33/"
        "https://kiro.dev/changelog/cli/2-32/"
        "https://kiro.dev/changelog/cli/2-31-1/"
        "https://kiro.dev/changelog/cli/2-31/"
        "https://kiro.dev/changelog/cli/2-30/"
        "https://kiro.dev/changelog/cli/2-29/"
        "https://kiro.dev/changelog/cli/2-28/"
        "https://kiro.dev/changelog/cli/2-27/"
        "https://kiro.dev/changelog/cli/2-26/"
        "https://kiro.dev/changelog/cli/2-25/"
        "https://kiro.dev/changelog/cli/2-24/"
        "https://kiro.dev/changelog/cli/2-23/"
        "https://kiro.dev/changelog/cli/2-22/"
        "https://kiro.dev/changelog/cli/2-21/"
        "https://kiro.dev/changelog/cli/2-20/"
        "https://kiro.dev/changelog/cli/2-19/"
        "https://kiro.dev/changelog/cli/2-18/"
        "https://kiro.dev/changelog/cli/2-17/"
        "https://kiro.dev/changelog/cli/2-16/"
        "https://kiro.dev/changelog/cli/2-15/"
        "https://kiro.dev/changelog/cli/2-14/"
        "https://kiro.dev/changelog/cli/2-13/"
        "https://kiro.dev/changelog/cli/2-12/"
        "https://kiro.dev/changelog/cli/2-11/"
        "https://kiro.dev/changelog/cli/2-10/"
        "https://kiro.dev/changelog/cli/2-9/"
        "https://kiro.dev/changelog/cli/2-8/"
        "https://kiro.dev/changelog/cli/2-7/"
        "https://kiro.dev/changelog/cli/2-6/"
        "https://kiro.dev/docs/cli/chat/goal/"
        "https://kiro.dev/docs/cli/chat/queue-steering/"
        "https://kiro.dev/docs/checkpoints/"
        "https://kiro.dev/docs/cli/chat/settings/"
        "https://kiro.dev/docs/reference/settings/"
        "https://kiro.dev/docs/reference/slash-commands/"
        "https://kiro.dev/docs/mcp/configuration/"
        "https://kiro.dev/docs/custom-agents/configuration-reference/"
        "https://kiro.dev/docs/cli/v3/"
        "https://kiro.dev/docs/specs/"
        "https://kiro.dev/docs/cli/v3/permissions/"
        "https://kiro.dev/docs/cli/v3/hooks-migration/"
        "https://kiro.dev/docs/cli/v3/upgrade-agent/"
        "https://kiro.dev/docs/cli/agent-harness/"
        "https://kiro.dev/docs/models/effort/"
        "https://kiro.dev/docs/cli/fullscreen/"
        "https://kiro.dev/docs/workflows/"
        "https://kiro.dev/docs/cli/chat/session-management/"
        "https://kiro.dev/docs/steering/"
        "https://kiro.dev/docs/cli/chat/manage-prompts/"
        "https://kiro.dev/docs/reference/exit-codes/"
        "https://kiro.dev/docs/hooks/types/"
        "https://kiro.dev/docs/memory/"
        "https://kiro.dev/docs/cloud-sessions/"
        "https://kiro.dev/docs/cloud-sessions/vpc/"
        "https://kiro.dev/docs/reference/cli-commands/"
        "https://kiro.dev/docs/permissions/"
        "https://kiro.dev/docs/sandbox/"
        "https://kiro.dev/docs/skills/"
        "https://kiro.dev/docs/compaction/"
        "https://kiro.dev/docs/cli/headless/"
        "https://kiro.dev/docs/cli/terminal-ui/"
    )
    errors=0
    for url in "${IMPORTANT_URLS[@]}"; do
        status=$(check_one "$url")
        if [[ "$status" =~ ^[23] ]]; then
            moved_to=$(check_moved_stub "$url")
            if [ -n "$moved_to" ]; then
                echo "❌ $status  $url  → 移転スタブを検出（実体は $moved_to）"
                errors=$((errors + 1))
            else
                echo "✅ $status  $url"
            fi
        else
            echo "❌ $status  $url"
            errors=$((errors + 1))
        fi
    done
    echo ""
    echo "=== チェック結果 === 重要URL ${#IMPORTANT_URLS[@]} 件 / エラー $errors 件"
    [ "$errors" -gt 0 ] && { echo "❌ 重要URLチェックに失敗しました"; exit 1; }
    echo "✅ すべての重要URLが有効です"; exit 0
fi

# ---- URL抽出（kiro-docs/ とルート README.md、除外適用） ----
echo "🔍 URLを抽出中..."
find kiro-docs README.md -name "*.md" -type f \
    ! -name "*.bak" ! -name "*_update_plan.md" \
    -not -path "*/06_embedded-docs/*" \
    -not -path "*/05_meta/*" \
    -exec grep -hoE "https?://[^][:space:])'\"\`><]+" {} \; \
    | sed 's/[,;:."'\''`]*$//' \
    | grep -v -E '(localhost|127\.0\.0\.1|0\.0\.0\.0|example\.(com|org)|[「」（）`]|\$|XXXX|vX\.Y\.Z|api\.github\.com)' \
    | sort -u > "$TEMP_URLS"

total=$(wc -l < "$TEMP_URLS")
echo "   抽出したURL数: $total"
echo ""

if [ "$MODE" = "dry-run" ]; then
    echo "=== ドライラン（抽出のみ、最初の10件） ==="
    head -10 "$TEMP_URLS" | sed 's/^/  /'
    echo "✅ URL抽出完了"; exit 0
fi

if [ "$MODE" = "sample" ]; then
    head -n "$SAMPLE_SIZE" "$TEMP_URLS" > "${TEMP_URLS}.s" && mv "${TEMP_URLS}.s" "$TEMP_URLS"
    total=$(wc -l < "$TEMP_URLS")
    echo "=== サンプルモード（先頭 ${SAMPLE_SIZE} 件） ==="
fi

errors=0; checked=0
echo "🔍 URLをチェック中..."
while IFS= read -r url; do
    [ -z "$url" ] && continue
    checked=$((checked + 1))
    [ $((checked % 10)) -eq 0 ] && echo "   進捗: $checked/$total"
    status=$(check_one "$url")
    if [[ "$status" =~ ^[23] ]]; then
        # kiro.dev の /docs/ ページのみ移転スタブ検出を実施（他ドメインは対象外）
        if [[ "$url" == https://kiro.dev/docs/* ]]; then
            moved_to=$(check_moved_stub "$url")
            if [ -n "$moved_to" ]; then
                echo "❌ 移転スタブ検出: $url → 実体は $moved_to"
                errors=$((errors + 1))
            fi
        fi
    elif [ "$status" = "000" ]; then
        echo "❌ タイムアウト: $url"; errors=$((errors + 1))
    else
        echo "❌ エラー ($status): $url"; errors=$((errors + 1))
    fi
done < "$TEMP_URLS"

echo ""
echo "=== チェック結果 === 対象 $total / 実施 $checked / エラー $errors"
if [ "$errors" -gt 0 ]; then
    echo "❌ URLチェックに失敗しました"; exit 1
fi
echo "✅ すべてのURLが有効です"; exit 0
