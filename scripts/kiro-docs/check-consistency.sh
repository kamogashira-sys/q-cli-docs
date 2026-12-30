#!/usr/bin/env bash
# check-consistency.sh - kiro-docs 用語・日付整合チェック
#
# 使用方法:
#   ./scripts/kiro-docs/check-consistency.sh
#
# 機能:
#   (a) 取得日混入: 公開テキストに `YYYY-MM-DD取得` を書かない（編集注記の「取得時点」は許可）
#   (b) バージョンタグ鮮度: `（vX.Y.Z対応）` が changelog 最新版と一致するか
#   (c) 出典日書式: リファレンス文書に「公式ページ最終更新/ Page updated: YYYY-MM-DD」が存在するか
#   (d) 更新日書式: フッターの「最終更新/Page updated」は ISO（YYYY-MM-DD）に統一（YYYY年M月D日 は禁止）
#   (e) 裸URL直後の全角文字: GitHub autolink が全角文字まで URL に含めてリンク切れになるため禁止
#   (f) 変更したファイルのフッター: HEAD から変更した kiro-docs/・README.md の文書は、フッター（末尾 12 行の `**ラベル**: 日付` 行）の日付集合が HEAD の値から変わっているか
#       （HEAD の値が当日なら同じでよい）。`**対象バージョン**` の最初の版が changelog 最新版を超えていないか
#
# 設計メモ:
#   - 用語の表記揺れ検出は誤検知を避けるため初版では最小限（明確な違反のみ）。
#     "時点"（as-of 日付）は正当なので取得日チェックの対象外。
#   - 除外: .bak / *_update_plan.md / 06_embedded-docs / 05_meta（手順書・テンプレ・事例集）

set -euo pipefail

cd "$(dirname "$0")/../.."

CHANGELOG="kiro-docs/02_update/01_changelog.md"

echo "=== kiro-docs 用語・日付整合チェック ==="
echo ""

errors=0

exclude_paths() {
    grep -v '\.bak' \
        | grep -v '_update_plan' \
        | grep -v '06_embedded-docs' \
        | grep -v 'kiro-docs/05_meta'
}

# ---- (a) 取得日混入 ----
echo "🔍 (a) 取得日混入を検証中..."
acq=$(grep -rnE '[0-9]{4}-[0-9]{2}-[0-9]{2}取得' kiro-docs/ README.md --include="*.md" \
    | exclude_paths | grep -v '取得時点' || true)
if [ -n "$acq" ]; then
    echo "❌ 公開テキストに取得日（YYYY-MM-DD取得）が混入:"
    echo "$acq" | sed 's/^/     /'
    errors=$((errors + 1))
fi

# ---- (b) バージョンタグ鮮度 ----
echo "🔍 (b) （vX.Y.Z対応）の鮮度を検証中..."
LATEST=$(grep -oE '^### v[0-9]+\.[0-9]+\.[0-9]+' "$CHANGELOG" | head -1 | sed 's/^### //')
echo "   changelog 最新版 = $LATEST"
tag_lines=$(grep -rnoE '（v[0-9]+\.[0-9]+\.[0-9]+対応）' kiro-docs/ README.md --include="*.md" \
    | exclude_paths || true)
tag_bad=""
if [ -n "$tag_lines" ]; then
    while IFS= read -r line; do
        [ -z "$line" ] && continue
        ver=$(echo "$line" | grep -oE 'v[0-9]+\.[0-9]+\.[0-9]+')
        if [ "$ver" != "$LATEST" ]; then
            tag_bad+="$line"$'\n'
        fi
    done <<< "$tag_lines"
fi
if [ -n "$tag_bad" ]; then
    echo "❌ 最新版（$LATEST）と異なる（vX.Y.Z対応）タグ:"
    echo "$tag_bad" | sed '/^$/d' | sed 's/^/     /'
    errors=$((errors + 1))
fi

# ---- (c) 出典日書式 ----
echo "🔍 (c) リファレンス出典日の書式存在を検証中..."
for ref in kiro-docs/04_reference/02_slash-commands.md kiro-docs/04_reference/01_settings.md; do
    if ! grep -qE '(公式ページ最終更新|Page updated|公式更新日)[:： ].*[0-9]{4}-[0-9]{2}-[0-9]{2}' "$ref"; then
        echo "❌ 出典日（公式ページ最終更新/Page updated: YYYY-MM-DD）が見つからない: $ref"
        errors=$((errors + 1))
    fi
done

# ---- (d) 更新日書式（ISO 統一） ----
echo "🔍 (d) フッター更新日の ISO 書式（YYYY-MM-DD）を検証中..."
noniso=$(grep -rnE '\*\*(最終更新|Page updated)\*\*[:： ]+[0-9]{4}年' kiro-docs/ README.md --include="*.md" \
    | exclude_paths || true)
if [ -n "$noniso" ]; then
    echo "❌ 更新日が ISO 書式（YYYY-MM-DD）でないフッター:"
    echo "$noniso" | sed 's/^/     /'
    errors=$((errors + 1))
fi

# ---- (e) 裸URL直後の全角文字（GitHub autolink 境界事故） ----
# 裸 URL（[text](URL) や <URL> や `URL` で囲まれていないもの）の直後に全角文字があると、
# GitHub の autolink は空白まで URL とみなすため全角文字込みのリンクになり 404 になる。
# URL 文字クラスは ASCII 印字文字から ) > ] ` を除外（明示リンク・<URL>・コードは末尾が
# これらの ASCII 文字で終わるため誤検知しない）。
echo "🔍 (e) 裸 URL 直後の全角文字（autolink 境界）を検証中..."
# BSD grep には -P がないため ERE で書く。[^[:print:][:cntrl:]] は C ロケールでのみ「非 ASCII バイト」になるので LC_ALL=C を付ける
autolink=$(LC_ALL=C grep -rnE 'https?://[!-(*-=?-\\^_a-~]*[^[:print:][:cntrl:]]' kiro-docs/ README.md --include="*.md" \
    | exclude_paths || true)
if [ -n "$autolink" ]; then
    echo "❌ 裸 URL の直後に全角文字（GitHub 上で全角文字まで URL 扱いになりリンク切れ）:"
    echo "$autolink" | sed 's/^/     /'
    echo "   → [URL](URL) の明示リンク、<URL>、または \`URL\` に修正してください"
    errors=$((errors + 1))
fi

# ---- (f) 変更したファイルのフッター（最終更新・対象バージョン） ----
echo "🔍 (f) 変更したファイルのフッター（最終更新が更新されている・対象バージョンが最新版を超えない）を検証中..."
if git rev-parse --verify -q HEAD >/dev/null 2>&1; then
    TODAY=$(date +%F)
    changed=$( { git diff --name-only HEAD -- kiro-docs README.md; git ls-files -o --exclude-standard -- kiro-docs README.md; } \
        | grep '\.md$' | exclude_paths | sort -u || true)
    footer_bad=""
    while IFS= read -r f; do
        [ -z "$f" ] && continue
        [ -f "$f" ] || continue
        # フッターの日付集合（末尾 12 行のうち `**ラベル**:` で始まる行の ISO 日付）が HEAD から変わっていること。
        # 「初版」の日付を残して `**…対応の追記**: 日付` 行を足す書式も更新として扱う。
        new_dates=$(tail -n 12 "$f" | grep -E '^\*\*[^*]+\*\*[:：]' | grep -oE '[0-9]{4}-[0-9]{2}-[0-9]{2}' | sort -u || true)
        if [ -n "$new_dates" ] && git cat-file -e "HEAD:$f" 2>/dev/null; then
            old_dates=$(git show "HEAD:$f" | tail -n 12 | grep -E '^\*\*[^*]+\*\*[:：]' | grep -oE '[0-9]{4}-[0-9]{2}-[0-9]{2}' | sort -u || true)
            if [ "$new_dates" = "$old_dates" ] && ! grep -qx "$TODAY" <<< "$old_dates"; then
                footer_bad+="$f: 変更済みだがフッターの日付が HEAD のまま"$'\n'
            fi
        fi
        tv=$(grep -E '^\*\*対象バージョン\*\*' "$f" | tail -1 | grep -oE 'v?[0-9]+\.[0-9]+\.[0-9]+' | head -1 || true)
        if [ -n "$tv" ]; then
            tv_n=${tv#v}; latest_n=${LATEST#v}
            top=$(printf '%s\n%s\n' "$tv_n" "$latest_n" | sort -V | tail -1)
            if [ "$top" != "$latest_n" ]; then
                footer_bad+="$f: 対象バージョン（$tv）が changelog 最新版（$LATEST）より新しい"$'\n'
            fi
        fi
    done <<< "$changed"
    if [ -n "$footer_bad" ]; then
        echo "❌ フッターの不整合:"
        echo "$footer_bad" | sed '/^$/d' | sed 's/^/     /'
        errors=$((errors + 1))
    fi
else
    echo "   （git の HEAD がないためスキップ）"
fi

echo ""
echo "=== チェック結果 ==="
echo "不一致カテゴリ数: $errors"

if [ "$errors" -gt 0 ]; then
    echo ""
    echo "❌ 用語・日付整合チェックに失敗しました"
    exit 1
else
    echo ""
    echo "✅ 用語・日付整合は問題ありません"
    exit 0
fi
