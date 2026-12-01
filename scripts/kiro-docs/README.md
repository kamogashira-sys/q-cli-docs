# kiro-docs/ 専用チェックツール

`kiro-docs/`（Kiro CLI ドキュメント）の品質保証を自動化するスクリプト群です。
旧 `docs/`（Amazon Q CLI）用の `scripts/check-*.sh` とは対象が異なるため分離しています。

---

## 一括実行（Makefile）

```bash
make check-kiro-quick   # 高速（URL除く）: counts, links, consistency, changelog, structure, notation
make check-kiro-all     # 全部（重要URL含む）
```

個別:

```bash
make check-kiro-counts        # 機能数・コマンド数の水平展開整合
make check-kiro-links         # 内部相対リンク切れ
make check-kiro-consistency   # 取得日混入・バージョンタグ鮮度・出典日書式・ISO日付・裸URL境界
make check-kiro-changelog     # changelog セクション順序・件数
make check-kiro-structure     # 末尾追記・欠番・必須セクション
make check-kiro-notation      # コマンド・フラグ表記の禁止パターン
make check-kiro-urls          # 重要公式URLの 200 確認
make check-kiro-freshness     # 新バージョン検知（フィード vs ドキュメント。手動専用）
```

`check-kiro-freshness` は外部フィード依存（flaky になり得る）ため `check-kiro-all` / CI には
含めていません。バージョンアップ作業の起点（Phase 0 冒頭）として手動で実行します。

---

## スクリプト一覧

| スクリプト | 目的 | 終了コード |
|-----------|------|-----------|
| `check-counts.sh` | 機能数（=機能テーブル行数）/ コマンド数（=スラッシュコマンド見出し数）と各所記述の一致 | 不一致で 1 |
| `check-links.py` | `kiro-docs/**/*.md` ＋ ルート README の相対リンク実在。`--check-anchors` で他ファイルへのアンカーと同一ファイル内アンカーの見出し実在も検査（日本語アンカー・同名見出しの `-1` 付き ID を含む。コードブロック内のリンク記法は対象外で、フェンスは CommonMark と同じく情報文字列付きの行では閉じない）。`--paths <file...>` で 05_meta 等の除外対象ファイルを個別検査 | 切れで 1 |
| `check-consistency.sh` | 取得日混入(`YYYY-MM-DD取得`)・`（vX.Y.Z対応）`の鮮度・出典日書式の存在・フッター更新日の ISO 書式・裸 URL 直後の全角文字（GitHub autolink 境界事故）・HEAD から変更した文書のフッター日付の更新と対象バージョンが最新版を超えないこと | 不一致で 1 |
| `check-changelog.sh` | `### vX.Y.Z` の降順・日付書式・`（N件）`と箇条書き数の一致・`## ` 見出しと `### vX.Y.Z` の重複 | 不一致で 1 |
| `check-structure.py` | 機能テーブル末尾＝changelog最新版・NN欠番・必須セクション・相互参照注記・changelog⇔機能文書リンク・更新履歴表先頭行＝changelog最新版・changelog の全版（major >= 2）が更新履歴表に行を持つこと | 問題で 1 |
| `check-notation.sh` | 実機に存在しない/標準表記に反するコマンド・フラグ表記（`--legacy-ui` の単独使用・`kiro auth`・`settings set`・`kiro` 単体コマンド）の混入。`--classic` を主表記とし、「`--legacy-ui`（別名 `--classic`）」の併記だけ許容（実機 3.8.0 は `--legacy-ui [aliases: --classic]`） | 検出で 1 |
| `check-urls.sh` | `kiro-docs/**/*.md` ＋ ルート README の外部URLの HTTP 2xx/3xx（`--important`/`--dry-run`/`--sample N`） | エラーで 1 |
| `check-freshness.sh` | 公式フィード最新 CLI エントリ vs changelog 先頭版の major.minor 比較（新バージョン検知） | フィードが新しいと 1。ドキュメントが新しい（公式未掲載の版を反映済み）場合と取得失敗は注記して 0。ただし公式未掲載とした版の系列ページ（`changelog/cli/X-Y/`）が HTTP 200 なら 1（出典の差し替えを促す） |

### 正準値（単一情報源 / SSoT）

- 機能数 = `kiro-docs/01_features/README.md` の機能テーブル行数
- コマンド数 = `kiro-docs/04_reference/02_slash-commands.md` の `### /...` 見出し数（V3 のみのコマンドも含む。各節に導入版と「V3 のみ」を明記）
- 最新バージョン = `kiro-docs/02_update/01_changelog.md` の最初の `### vX.Y.Z`

### スコープ除外

- `kiro-docs/06_embedded-docs/**`（公式OSSの逐語コピー）
- `kiro-docs/05_meta/**`（手順書・テンプレート・事例集。GitHub 非公開のローカル管理領域）
- `*_update_plan.md`（gitignore対象の計画書）／`*.bak`
- 取得日チェックの「取得時点」（公式不一致を記録する編集注記）は許可

### 保守

- 機能/コマンド数の正準値はファイルから自動抽出するため、追加時に手修正不要。
- バージョンが上がったら `check-structure.py` の `REQUIRED_SECTIONS` / `CROSS_REF`、`check-urls.sh` の `IMPORTANT_URLS` を必要に応じて追記。
- 新バージョンで機能文書（01_features/NN）を追加したら、changelog の当該エントリに「📖 詳細解説」リンクを張り、`check-structure.py` の `CHANGELOG_FEATURE_LINKS` に対応を追記（リンク漏れ・リンク先不在・見出し版ズレを CI が検出）。

---

## 手動チェックリスト（スクリプト対象外）

機械化が困難な項目は、更新時に人手で確認してください。

- [ ] **#8 コミットスコープ**: `git status` が意図したファイルのみを示す（`*_update_plan.md` / `work_records/` が混入していない）。差分の確認と取り消しは Git で行う（追跡ファイルの `.bak` は 2026-10-29 に廃止。旧 #7）。
- [ ] **#15 公式矛盾の扱い**: Ctrl+S 等、公式ページ間で記述が矛盾する箇所は、両論併記＋出典付き注記になっている。
- [ ] **#17 公式ページ本文の再取得**: 公式ページ本文は `curl` で取得し grep でキーワード確認した。未公開 patch のような動的差し替えの可能性がある重要判断では実ブラウザでも確認した。引用した公式ページの `Page updated` は、ページごとに HTML から取り直し、本文の公式更新日と比較した（他のページの日付を流用していない）。

---

## 検証方針

各スクリプトは「正例（baseline=0）」と「負例（故意の不整合を検出）」の両方で検証済みです（`work_records/20260621/` の作業記録参照）。新規追加・改修時も同様に baseline=0 を確認してください。
