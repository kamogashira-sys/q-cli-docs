[ホーム](../README.md) > [機能詳細ガイド](README.md) > Granular Tool Trust

---

# Kiro CLI Granular Tool Trust機能

**出典**: [CLI 2.x reference - Permissions and tool trust](https://kiro.dev/docs/cli/2x-reference/#permissions-and-tool-trust)、[公式Changelog v1.27.0](https://kiro.dev/changelog/cli/1-27/)、CLI changelog v1.27.0

> **⚠️ 本ページはCLI 2.x仕様を解説しています**。公式サイトはCLI 3.0（`permissions.yaml`による`capability`/`match`/`effect`ベースのルール記述）へ移行済みで、本ページの2.x仕様は[CLI 2.x reference](https://kiro.dev/docs/cli/2x-reference/#permissions-and-tool-trust)に要約が残るのみです。3.0の新仕様は本サイトでは未対応（今後の調査課題）。CLI 2.x系（v1.27.0〜v2.x、v3未移行環境）を使用中の方は本ページの内容がそのまま有効です。

## 概要

### Granular Tool Trustとは

Kiro CLI v1.27.0（2026年3月2日リリース）で追加された、ツール使用時の信頼スコープを段階的に制御する機能です。従来の「許可/拒否」の二択から、コマンドやパスの粒度で信頼範囲を選択できるようになりました。

### 主な特徴

1. **Shell Command Trust Levels** — シェルコマンドの信頼を4段階で制御
2. **Read/Write Path Trust Levels** — ファイル操作の信頼を3段階で制御
3. **インタラクティブピッカー** — 信頼スコープを視覚的に選択するUI

### なぜGranular Tool Trustが必要なのか

従来のツール権限管理では、ツール全体を「信頼する」か「毎回確認する」かの二択でした。Granular Tool Trustにより、セキュリティと利便性のバランスを細かく調整できます。

**公式Changelog原文**:
> When Kiro asks to use a tool, you now get an interactive picker to choose how broadly to trust it. For shell commands, select from tiered scopes — trust the exact command, the command with any arguments, or the base command with wildcards. For read and write tools, scope trust to specific file paths, the containing directory, or the entire tool.

## 📋 目次

- [/toolsコマンド](#toolsコマンド)
- [利用可能なツール](#利用可能なツール)
- [Shell Command Trust Levels](#shell-command-trust-levels)
- [Read/Write Path Trust Levels](#readwrite-path-trust-levels)
- [デフォルトの信頼設定と使用例](#デフォルトの信頼設定と使用例)
- [関連リンク](#関連リンク)

---

## /toolsコマンド

**出典**: [CLI 2.x reference - Slash commands](https://kiro.dev/docs/cli/2x-reference/#slash-commands)

`/tools`コマンドでツール権限を管理できます。

| コマンド | 説明 |
|---------|------|
| `help` | ツールに関するヘルプを表示 |
| `trust` | 特定のツールをセッション中信頼する |
| `untrust` | ツールをリクエストごとの確認に戻す |
| `trust-all` | 全ツールを信頼（非推奨の`/acceptall`と同等） |
| `reset` | シェル信頼パターン、ファイルシステムパス、拒否ツールを含む全ランタイム権限をデフォルトにリセット |

ツール権限には2つの状態があります:
- **Trusted**: Kiroが確認なしでツールを使用可能
- **Per-request**: Kiroが使用前に毎回確認を求める

```bash
# 特定のツールを信頼
Kiro> /tools trust read

# 特定のツールの信頼を解除
Kiro> /tools untrust shell
```

> **注意**: Terminal UIでは、`--trust-all-tools`と`/tools trust-all`は確認警告を表示し、リスクを承認してから有効になります。

---

## 利用可能なツール

**出典**: [Built-in tools](https://kiro.dev/docs/reference/built-in-tools/)（各ツールの説明・`toolsSettings`は現行ページに現存。CLI 2.x/3.0共通）

Kiro CLIに組み込まれているツール:

| ツール | 説明 |
|--------|------|
| `read` | システム上のファイルとディレクトリを読み取り |
| `write` | システム上のファイルを作成・変更 |
| `shell` | システム上でbashコマンドを実行 |
| `aws` | AWS CLIを呼び出してAWSサービスと連携 |
| `report` | ブラウザを開いてチャットの問題をAWSに報告 |

明示的な権限がないツールをKiroが使用しようとすると、承認を求めるパネルが表示されます。複数のツールが同時に権限を必要とする場合、承認はキューに入り1つずつ表示されます。

---

## Shell Command Trust Levels

**出典**: [CLI 2.x reference - Shell command trust levels (interactive)](https://kiro.dev/docs/cli/2x-reference/#shell-command-trust-levels-interactive)

Kiroがシェルコマンドを実行しようとすると、信頼範囲を選択するインタラクティブピッカーが表示されます。

### インタラクティブピッカーUI

例えば`git pull --rebase`を実行する場合:

```
Press (↑↓) to navigate (⏎) to select scope
> Full command          → git pull --rebase
  Partial command       → git pull *
  Base command          → git *
  Entire Tool           → *
```

### 4段階の信頼レベル

```
Shell Trust Levels（制限的 → 緩い）:

  Full command    → git pull --rebase  （完全一致のみ）
  Partial command → git pull *         （サブコマンド固定、引数は任意）
  Base command    → git *              （ベースコマンド固定、以降は任意）
  Entire Tool     → *                  （全シェルコマンド許可）
```

| レベル | 信頼する範囲 | パターン例 |
|--------|------------|-----------|
| Full command | 記述された通りの完全なコマンド | `git pull --rebase` |
| Partial command | コマンドとサブコマンド、引数は任意 | `git pull *` |
| Base command | ベースコマンド、引数は任意 | `git *` |
| Entire Tool | 全シェルコマンド | `*` |

### 動作の詳細

- レベル選択後、信頼されたパターンが確認表示される（例: `✓ Trusted: git pull --rebase`）
- コマンドにサブコマンドがない場合、Partialレベルはスキップされる
- チェーンコマンド（パイプ、`&&`）の場合、各コマンドの信頼パターンが生成され重複排除される
- 信頼パターンはセッション中持続し、エージェントの`allowedCommands`設定に正規表現として保存される

> **注意**: コマンドが`deniedCommands`パターンに一致する場合、段階的信頼オプションは利用できません。1回限りの許可またはツール全体の信頼のみ選択可能です。

---

## Read/Write Path Trust Levels

**出典**: [CLI 2.x reference - Read and write path trust levels (interactive)](https://kiro.dev/docs/cli/2x-reference/#read-and-write-path-trust-levels-interactive)

`read`と`write`ツールも、カレントワーキングディレクトリ外のパスにアクセスする際に段階的信頼をサポートします。

### デフォルト動作

- `read`と`write`はカレントワーキングディレクトリに対してデフォルトで信頼されている
- カレントワーキングディレクトリ外のファイルにアクセスする場合にピッカーが表示される

### インタラクティブピッカーUI

```
Press (↑↓) to navigate (⏎) to select scope
> Specific paths       → ~/.config/app/settings.json
  Complete directory   → ~/.config/app
  Entire Tool          → *
```

### 3段階の信頼レベル

```
Read/Write Trust Levels（制限的 → 緩い）:

  Specific paths     → ~/.config/app/settings.json  （ファイル単位）
  Complete directory  → ~/.config/app               （ディレクトリ単位）
  Entire Tool         → *                           （全パス許可）
```

| レベル | 信頼する範囲 | 例 |
|--------|------------|-----|
| Specific paths | リクエストされた正確なファイルパスのみ | `~/.config/app/settings.json` |
| Complete directory | 含まれるディレクトリ内の全ファイル | `~/.config/app` |
| Entire Tool | 全ての読み取り/書き込み操作 | `*` |

---

## デフォルトの信頼設定と使用例

**出典**: [Built-in tools - Tool permissions](https://kiro.dev/docs/reference/built-in-tools/#tool-permissions)（デフォルト信頼の基本方針は現行ページに現存: `report`は既定で信頼、`read`/`grep`/`glob`はカレントワーキングディレクトリ内で信頼）。ただし以下の「使用シーン別の推奨設定」表は本サイト独自の整理であり、公式の`Default trust and permission examples`相当の記述は現行ドキュメントおよび[CLI 2.x reference](https://kiro.dev/docs/cli/2x-reference/#permissions-and-tool-trust)から削除されています

各ツールにはデフォルトの信頼動作があります。`read`はカレントワーキングディレクトリに対してデフォルトで信頼されています。

### 使用シーン別の推奨設定

公式docに記載されている使用例:

| シーン | 推奨設定 |
|--------|---------|
| コードベースの探索時 | `read`を信頼 — 確認なしでファイルを読み取り |
| プロジェクトで積極的に作業中 | `write`を信頼 — ファイルの作成・変更を許可 |
| 機密環境での作業時 | `shell`を信頼解除 — 全コマンドを実行前にレビュー |
| 本番AWSリソースでの作業時 | `aws`を信頼解除 — 意図しない変更を防止 |

---

## v3.13.0 での進化（Approve for me の確認条件）

Approve for me は、フラグ付きの操作について、3 回ではなく **1 回続けてブロックした後**に確認を求めるようになりました。確認を求めるまでに許すブロックの回数を変えること、すべてのブロックで確認を求めることもできます。変更は、次に Kiro CLI を起動したときに適用されます（公式 Changelog [v3.13](https://kiro.dev/changelog/cli/3-13/)。公式 [Permissions](https://kiro.dev/docs/permissions/)）。多くのツール呼び出しが同時に動くとき、Approve for me がすぐには確認を求めなくなる修正も入っています。

実機 3.13.0 の `kiro-cli settings list --all` に、`approveForMe.breakerConsecutiveSteps`（続くステップの数。既定 1）と `approveForMe.breakerTotalBlocks`（合計。既定 20）があります（公式 Changelog に設定名の記載はなく、対応は説明文との照合です）。→ [設定リファレンス](../04_reference/01_settings.md)、[59. v3.11〜v3.13 新機能](59_v313NewFeatures.md#approve-for-me-の確認条件v3130)

## v3.14.0 での変更（Approve for me・セッション間のメッセージ）

- **Approve for me**: すぐには判断できなかった操作について、確認を求める回数が減りました（公式 Changelog [v3.14](https://kiro.dev/changelog/cli/3-14/) の Fixes。公式 Changelog に設定名や条件の詳細はなく、本サイトでは未確認です）
- **セッション間のメッセージ**: あるセッションが別のローカルセッションへメッセージを送る前に、権限ルールが許可していない限り、Kiro が確認します。1 つのワークフローの実行の中のメッセージは確認なしで通り、Always allow を選ぶとルールを保存します（公式 [kmux](https://kiro.dev/docs/cli/kmux/#security-and-trust)）。確認を許可するルールの書き方は公式 Changelog に書かれておらず、**未確認**です

詳細は [60. v3.14 新機能](60_v314NewFeatures.md#セッション間のメッセージの承認と-windows-の-kmuxv3140) にあります。

## 関連リンク

- [CLI 2.x reference - Permissions and tool trust](https://kiro.dev/docs/cli/2x-reference/#permissions-and-tool-trust)（公式ページ最終更新: 2026-08-04。本ページが解説するCLI 2.x仕様の要約が残る唯一の公式ページ）
- [公式Changelog v1.27.0](https://kiro.dev/changelog/cli/1-27/)
- [Built-in tools - Execute shell commands](https://kiro.dev/docs/reference/built-in-tools/#execute-shell-commands)（`shell`ツールの`toolsSettings`。CLI 2.x/3.0共通）
- [Permissions migration guide（CLI 2.x → 3.0）](https://kiro.dev/docs/cli/v3/permissions/) — 3.0への移行を検討する場合の公式ガイド
- [AIによるAWS操作を安全に。Kiro CLIで作るsudo的なIAM権限昇格](https://dev.classmethod.jp/articles/kiro-cli-custom-agent-sudo/) - DevelopersIO記事 by suzuki.ryo（カスタムエージェント + IAMロールによる権限分離の実装例）

### 本サイトの関連文書
- [22. Smart Hooks](22_Hooks.md) 🆕 — `preToolUse` Hook と Granular Tool Trust の併用パターン
- [54. v2.35〜v2.37 新機能](54_v237NewFeatures.md) 🆕 — V3 の **Approve for me**（`/permissions` の Policies）と、承認ルールのサブコマンド階層（`git stash *`）
- [26. Agent Toolkit for AWS](26_AgentToolkitForAWS.md) 🌟 — IAM コンテキストキー（`aws:CalledViaAWSMCP`）と Granular Tool Trust の併用でエージェント／人間権限分離
- [04_reference/02_slash-commands.md](../04_reference/02_slash-commands.md) — `/tools` 信頼スコープ確認・変更コマンド
- [04_reference/04_built-in-tools.md](../04_reference/04_built-in-tools.md) — `shell`/`read`/`write`/`aws` 各ツールの `allowedXxx`/`deniedXxx` 設定

---

**最終更新**: 2026-12-30（v3.14.0 のセッション間のメッセージの承認と Approve for me の修正を追記）／ 前回 2026-12-22（v3.13.0 の Approve for me の確認条件を追記）
**対象バージョン**: Kiro CLI v1.27.0+（v3.13.0 の Approve for me の確認条件、v3.14.0 のセッション間のメッセージの承認を含む）
