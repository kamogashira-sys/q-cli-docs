#!/usr/bin/env bash
# check-freshness.sh - Kiro CLI 新バージョン検知（公式フィード vs ドキュメント）
#
# 使用方法:
#   ./scripts/kiro-docs/check-freshness.sh
#   make check-kiro-freshness
#
# 機能:
#   - 公式 Atom フィードの最新 CLI エントリ（link/id の changelog/cli/X-Y）と
#     kiro-docs/02_update/01_changelog.md 先頭の ### vX.Y.Z を major.minor で比較
#   - 一致: exit 0 ／ フィードの方が新しい（新バージョン掲載済み）: exit 1
#   - ドキュメントの方が新しい（公式未掲載の版を CLI 内蔵 changelog で反映済み）: 注記して exit 0
#     （2026-10-29 以前は等値比較のため、この場合も exit 1 で「新バージョン掲載済み」と誤表示していた）
#     ただし、その版の系列ページ（changelog/cli/X-Y/）が HTTP 200 になっていれば公式掲載済みとして exit 1
#   - フィード取得失敗: 手動確認を促して exit 0（fail-safe。外部依存で CI を壊さない）
#
# 設計メモ:
#   - フィードのエントリタイトルにはバージョン番号が含まれないため、
#     link/id の changelog/cli/X-Y パスからバージョンを特定する
#   - patch 版はフィード URL に現れない（X-Y 単位）ため major.minor 比較のみ
#   - check-kiro-all / CI には含めない（ネットワーク依存で flaky なため独立ターゲット）

set -euo pipefail

cd "$(dirname "$0")/../.."

FEED_URL="https://kiro.dev/changelog/feed.atom"
CHANGELOG="kiro-docs/02_update/01_changelog.md"

echo "=== Kiro CLI 新バージョン検知（フィード vs ドキュメント） ==="
echo ""

# ---- ドキュメント側の最新版（SSoT: changelog 先頭の ### vX.Y.Z） ----
doc_ver=$(grep -m1 -oE '^### v[0-9]+\.[0-9]+\.[0-9]+' "$CHANGELOG" | sed 's/^### v//' || true)
if [ -z "$doc_ver" ]; then
    echo "❌ $CHANGELOG から最新版（### vX.Y.Z）を抽出できません"
    exit 1
fi
doc_mm=$(echo "$doc_ver" | cut -d. -f1-2)

# ---- フィード側の最新 CLI エントリ（changelog/cli/X-Y の最初の出現） ----
echo "🔍 公式フィードを取得中... ($FEED_URL)"
feed=$(curl -s --max-time 15 "$FEED_URL" || true)
feed_mm=$(echo "$feed" | grep -m1 -oE 'changelog/cli/[0-9]+-[0-9]+' | head -1 | sed 's#.*/##' | tr '-' '.' || true)
if [ -z "$feed_mm" ]; then
    echo "⚠️ フィードを取得できませんでした（ネットワーク or フィード形式変更）"
    echo "   手動確認: curl -s $FEED_URL | grep -oE 'changelog/cli/[0-9-]+' | head -3"
    exit 0
fi

echo "   フィード最新 CLI エントリ = $feed_mm / ドキュメント最新版 = $doc_ver ($doc_mm)"
echo ""
echo "=== チェック結果 ==="

if [ "$feed_mm" = "$doc_mm" ]; then
    echo "✅ ドキュメントは公式フィードの最新 CLI バージョンに追随しています"
    exit 0
fi

newer=$(printf '%s\n%s\n' "$feed_mm" "$doc_mm" | sort -V | tail -1)
if [ "$newer" = "$doc_mm" ]; then
    # 公式未掲載の版の系列ページが公開されていないか（公開されたら出典を公式に差し替える）
    series_url="https://kiro.dev/changelog/cli/${doc_mm/./-}/"
    series_code=$(curl -s -o /dev/null -w '%{http_code}' --max-time 15 -A "Mozilla/5.0" "$series_url" || true)
    if [ "$series_code" = "200" ]; then
        echo "❌ 公式の系列ページ $series_url が公開されています（HTTP 200）。ドキュメント v$doc_ver の出典（CLI 内蔵 changelog）を公式に差し替えてください"
        echo "   → 手順書 Phase 0 を v$doc_ver についてやり直してください"
        exit 1
    fi
    echo "ℹ ドキュメント（v$doc_ver）は公式フィードの最新 CLI エントリ（v$feed_mm）より新しい版を掲載しています"
    echo "   （公式サイト未掲載の版を CLI 内蔵 changelog で反映した状態。公式に掲載されたら出典を公式に差し替える）"
    exit 0
fi

echo "❌ 新バージョン v$feed_mm が公式に掲載済みです（ドキュメントは v$doc_mm 止まり）"
echo "   → 手順書 Phase 0（情報収集）を開始してください"
exit 1
