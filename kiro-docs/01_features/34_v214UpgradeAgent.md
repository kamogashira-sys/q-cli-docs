[ホーム](../README.md) > [機能詳細ガイド](README.md) > v2.14 /upgrade-agent（V2 → V3 エージェント設定移行）

---

# v2.14 /upgrade-agent（V2 → V3 エージェント設定移行）

## 概要

Kiro CLI **v2.14.0**（公式表示日 2026-07-22）で、**V2 のカスタムエージェント設定を V2/V3 の両方で動作する "universal" 形式へ変換する** `/upgrade-agent` が追加されました。**V3（`kiro-cli --v3`）のセッション内で実行**するコマンドです。

これまで V3 のエージェント設定（タグベースのツール指定・`permissions` ブロック）への移行は手作業で、公式も「移行ガイドは準備中」としていました。v2.14.0 以降は `/upgrade-agent` が既存設定を読み取り、**元ファイルをバックアップしたうえで**新形式の権限フィールドを追加した設定を生成します。

**対応バージョン**: Kiro CLI v2.14.0（V3 は Early Access）

> **注記**: 本ページは v2.14 当時の記述で、当時 V3 は **Early Access** でした（v3.0.0 で対話型の既定になりました。→ [55. v3.0 新機能](55_v30NewFeatures.md)）。V3 の全体像・4 本柱・Breaking changes は専用セクション **[09_v3/](../09_v3/README.md)** にまとめています。最新は[公式 Changelog](https://kiro.dev/changelog/cli/) および [公式ドキュメント](https://kiro.dev/docs/cli/v3/upgrade-agent/) を参照してください。

---

## 使い方

```bash
# V3 セッションを起動
kiro-cli --v3
```

V3 セッション内で以下を実行します。

```
# エージェントをスキャンして選択メニューを開く（既定）
/upgrade-agent

# 上と同じ（サブコマンドを明示）
/upgrade-agent run

# 変換済みエージェントと変換時の警告を確認
/upgrade-agent diagnostics
```

`run`（既定）はワークスペースの `.kiro/agents/` とグローバルの `~/.kiro/agents/` をスキャンし、**スコープ別にグループ化した選択メニュー**を表示します。**更新が必要なエージェントだけが表示**され、すでに最新形式のものは表示されません。

選択メニューの例（公式ドキュメントより）:

```
V2 [3 agents]               Workspace    Upgrade to universal (V2 + V3) config
V2 [1 agent]                Global       Upgrade to universal (V2 + V3) config
```

変換後は「`Upgraded 3 agents (backed up to .json.bak)`」のような確認アラートが表示されます。

---

## 変換時の動作

エージェントのグループを選択すると、次の順で処理されます。

1. 元ファイルを `<filename>.json.bak` へコピー（バックアップ）
2. 既存の設定に**併存する形**で新形式の権限フィールドを追加
3. 元の設定（ツール名・許可コマンド・パス制限）を、新形式の同等ルールとして保持
4. 変換件数を示す確認アラートを表示

バックアップファイルが既に存在する場合は、`.bak.1`・`.bak.2` のように連番の接尾辞が付きます。

### 変換を取り消す

`.json.bak` を元の名前に戻します。

```bash
mv .kiro/agents/my-agent.json.bak .kiro/agents/my-agent.json
```

---

## 何が変換されるか

| 対象 | 変換内容 |
|------|---------|
| **ツール名** | 旧名（`fs_read`・`execute_bash` 等）を V3 の capability タグ（`read`・`shell` 等）へマップ。**両方が保持**され互換性を確保 |
| **`toolsSettings`** | ツール単位の allow/deny ルールを `permissions.rules` のエントリ（capability・match パターン・effect）へ変換 |
| **`allowedTools`** | 信頼済みツールのエントリを capability レベルの allow ルールへ変換 |
| **正規表現パターン** | 可能な範囲で単純なワイルドカード glob へ変換。安全に変換できない複雑なパターンは**警告**を生成 |
| **`autoAllowReadonly`** | read-only シェルのポリシーへ変換 |
| **オブジェクト形式の hooks** | V3 スキーマが要求する配列形式へ変換 |

**変換されず、そのまま引き継がれるフィールド**: `name`・`description`・`model`・`prompt`・`resources`・`mcpServers`・`welcomeMessage`

---

## 診断（`/upgrade-agent diagnostics`）

完全に変換できなかったパターンを確認します。出力例（公式ドキュメントより）:

```
2 Universal agents

  my-agent     Workspace   ⚠ regex-shell-pattern: ^git\s
  strict-dev   Global      ⚠ deny-by-default-readonly
```

### 警告の種類

| 警告 | 意味 | 対応 |
|------|------|------|
| `regex-shell-pattern` | シェルの正規表現を glob で近似した | `permissions.rules` の変換後パターンを確認 |
| `regex-web-pattern` | URL の正規表現を glob で近似した | 変換後の URL パターンを確認 |
| `unconvertible-pattern` | 正規表現を安全に変換できなかった | `permissions.rules` へ手動でルールを追加 |
| `unmapped-allowed-tool` | ツールのエントリを capability にマップできなかった | ツール名の変更・削除の有無を確認 |
| `deprecated-aws-tool` | `aws` / `use_aws` ツールが非推奨 | 非推奨ツールの参照を削除 |
| `deny-by-default-readonly` | deny-by-default と auto-allow-readonly が競合 | 権限の意図を見直して手動調整 |
| `file-prompt` | 絶対パスや `~/` のファイルプロンプトは環境によって解決されない場合がある | 相対パスを使用 |
| `unconvertible-hook` | hook を新形式へ変換できなかった | サポートされるトリガ形式で hook を作り直す |

---

## スキャン対象外

- バックアップファイル（`.bak`）
- 有効なエージェント設定でない JSON（`prompt`・`tools`・`hooks`・権限フィールドのいずれも持たないファイル）

---

## v2.14.0 のその他の V3 改善

`/upgrade-agent` と同時に、V3 では以下が改善されました（詳細は [変更履歴 v2.14.0](../02_update/01_changelog.md)）。

- **自動ストリームリトライ**: 空で届いた応答・ストリーム途中で切り詰められた応答を自動的に再試行。
- **待機中の機能ヒント**: 応答待ちの間、thinking インジケータの下に機能ヒントを表示（V2/V3 共通）。
- **バグ修正**: カスタムエージェント切替後の model・effort 選択肢の更新、`/plan` の複数確認質問によるデッドロック解消、自身のサブエージェント委譲リストからの除外、supervised モードのターン承認がセッション再開後も維持、`web_fetch` の二重リトライを 1 回へ統合、不正なツール入力時のエラーメッセージ改善。

---

## v2.29.0・v2.30.0 での進化

### v2.29.0（2026-10-09）: `kiro-cli agent upgrade <dir>`・旧 Hook マッチャーの書き換え

- **ディレクトリ単位のアップグレード**: `kiro-cli agent upgrade <dir>` は、ディレクトリ直下の `*.json` を、V2 と V3 の両方が読む形式へアップグレードします。`--dry-run` で書き込まずに変更をプレビューでき、`--no-backup` で既定のバックアップを省略できます（公式 [Changelog v2.29](https://kiro.dev/changelog/cli/2-29/)）。
- **旧 Hook マッチャーの書き換え**: V3 の `/upgrade-agent` は、`fs_read` などの旧形式の Hook マッチャーが動作するよう書き換え、書き換えでマッチが広がる場合は警告します（公式 Changelog v2.29.0 のバグ修正）。公式 [Hooks migration](https://kiro.dev/docs/cli/v3/hooks-migration/#migrate-tool-matchers)（公式更新日 2026-10-10）によると、`fs_read` は `read` に、`execute_cmd` は `shell` になり、`fs_read` の書き換えは `grep`・`glob`・`code`・`introspect`・`tool_search` にも一致します。

`kiro-cli agent upgrade` は、公式 [CLI commands](https://kiro.dev/docs/reference/cli-commands/)（公式更新日 2026-10-20）の `agent` のサブコマンド表には掲載されていません。コマンドの存在と説明は、公式 [Upgrading agent configs](https://kiro.dev/docs/cli/v3/upgrade-agent/)（公式更新日 2026-10-13）と実機 2.33.0 の `kiro-cli agent --help` で確認しています（`--dry-run` で警告 `widened-hook-matcher` が表示され、ファイルが変更されないことも実機 2.33.0 で確認）。詳細は [48. v2.29 新機能](48_v229NewFeatures.md) と [04_reference/03_cli-commands.md](../04_reference/03_cli-commands.md) を参照してください。

### v2.30.0（2026-10-12）: アップグレード済みエージェントの権限の更新

- 生成された V3 のフィールドが変更されていない、アップグレード済みのエージェントで V2 の信頼設定を変更すると、Kiro CLI が対応する V3 の権限を更新します（改善）。公式 [Refreshing upgraded agents](https://kiro.dev/docs/cli/v3/upgrade-agent/#refreshing-upgraded-agents) は、生成された V3 のフィールドを手で編集すると自動での更新が止まり、エージェントが選択メニューの **Universal · Out of Sync** に表示されると説明しています。
- エージェントを V3 へアップグレードしたときに、V2 のワークスペース読み取りアクセスと `fs_read` のスキル信頼を保持するよう修正されました（バグ修正）。変換内容は公式 [What gets converted](https://kiro.dev/docs/cli/v3/upgrade-agent/#what-gets-converted) を参照してください。

詳細は [49. v2.30 新機能](49_v230NewFeatures.md) を参照してください。

---

## v2.36.0・v2.37.0 での進化

### v2.36.0（2026-10-29）: 権限の警告

`kiro-cli agent upgrade` は、アップグレード後の V3 のルールが V2 で許可されていたものを拒否・非表示・承認要求にするとき、警告を出します。結果の表には、アップグレードしたファイルごとに `(N warnings)` が表示されます。警告は `deny-by-default-trusted-shell`・`hidden-tool`・`allow-read-only-dropped` の 3 つです。V3 のセッションも、V2 で許可されていたものをルールがブロックするエージェントごとに、V2 へ戻る方法とともに、セッションにつき 1 回通知します。

### v2.37.0（2026-10-30）: ⚠ 起動時の自動アップグレードが既定で有効

V3 セッションの開始時に、V2 形式のエージェントを自動でアップグレードする動作が、`chat.enableAutoAgentUpgrade` が**未設定のときも**動くようになりました。明示的な `false` は無効のままです。ワークスペースの `.kiro/agents/` とグローバルの `~/.kiro/agents/`（`KIRO_AGENT_CONFIG_DIR` を設定している場合はそのディレクトリだけ）を走査し、書き換える前に各ファイルを `.json.bak` に複製します。V2 のままにするには `kiro-cli settings chat.enableAutoAgentUpgrade false` を実行します。出典は公式 [Upgrading agent configs](https://kiro.dev/docs/cli/v3/upgrade-agent/)（公式更新日 2026-11-02）です。

詳細は [54. v2.35〜v2.37 新機能](54_v237NewFeatures.md) を参照してください。

---


## v3.3.0 での進化: 許可ルールを広げない

V2 エージェントを V3 へアップグレードするとき、`allowedCommands` と `web_fetch.trusted` の正規表現のうち、どの glob にも正確に対応しないものは、より広い glob に変換されなくなりました。代わりに、`unconvertible-pattern` の警告とともに削除されます。その結果、V3 は、正規表現が許可していた操作の前に承認を尋ねます。書き直し方は、`kiro-cli agent upgrade` と `/upgrade-agent diagnostics` に表示されます（公式 [Changelog v3.3](https://kiro.dev/changelog/cli/3-3/)）。

そのほか v3.1.0 では、`kiro-cli agent upgrade` と `/upgrade-agent` が、エージェントが V3 の提供しないツール（`todo_list` など）を使うとき警告するようになりました（→ [56. v3.1〜v3.3 新機能](56_v33NewFeatures.md)）。

## v3.10.0 での進化: ファイルパス規則を V2 と同じく照合する

`/upgrade-agent` で V2 からアップグレードしたエージェントのファイルの規則が、V2 と同じく作業ディレクトリからの相対でパスを照合するようになりました（公式 [Changelog v3.10](https://kiro.dev/changelog/cli/3-10/) の Improvements、公式 [Upgrading agent configs の File path rules](https://kiro.dev/docs/cli/v3/upgrade-agent/#file-path-rules)、Page updated: December 8, 2026）。

- サブフォルダ・書き込みの deny・`?`・文字クラス・変数・バックスラッシュのエスケープを含めて、V2 と同じく照合する。相対のパターンは `./` の下に書かれ、`src/**` は `./src/**` に、`.env` は `./.env` と `./.env/**` になる。Windows では、バックスラッシュはパスの区切りのまま
- V3 で正確に表せないパターンには、`/upgrade-agent diagnostics` で `approximate-path-pattern` の警告が出る。その deny は V2 より広く、allow は V2 より狭いか、なくなる（diagnostics に `allow dropped` と出る）
- 変数（`$TMPDIR/**`・`/data/$USER/**` など）や、作業ディレクトリ・ホームより上を指す `..`（`../**` など）を含む deny は、V3 で同じ位置に置けない。macOS と Linux では、先頭の `$HOME` は `~` になり、正確なまま。そのほかは、すべてのフォルダで残りのパターンに一致する形で書かれ、`approximate-path-pattern` の警告が付く。変数や `..` の後がワイルドカードだけだと deny がすべてのパスを覆い、エージェントからファイルの読み取りまたは書き込みのツールが外れて、diagnostics に `hidden-tool` も出る
- 以前のアップグレードで作業ディレクトリの外にも当たっていた deny（例: `secret`）は、V2 と同じく作業ディレクトリだけに当たる（`./secret` と `./secret/**`）。この変更は、以前のアップグレードの後に誰も編集していないエージェントで、次にアップグレードを実行したときに適用される。生成されたフィールドを編集したエージェントは、作り直すまで規則を保つ

**`hidden-tool` の直し方**（公式 File path rules）:

1. `/upgrade-agent diagnostics` を実行し、`hidden-tool` の警告があるエージェントを探す
2. そのエージェントの `deniedPaths` で、変数または `..` を絶対パスに置き換える
3. `/upgrade-agent` を実行して、生成される規則を作り直す

詳細は [58. v3.8.1〜v3.10 新機能](58_v310NewFeatures.md#v2-から-upgrade-したエージェントと-v2-の-aws-呼び出しv381v3100) を参照してください。

## 注意点・制限事項

- **V3 専用**: `/upgrade-agent` は V3 セッション（`kiro-cli --v3`）内でのみ利用できます（v2.29.0 で追加された `kiro-cli agent upgrade <dir>` は、V3 セッションの外でディレクトリ単位に実行するコマンドです）。[04_reference/02_slash-commands.md](../04_reference/02_slash-commands.md) に「V3 のみ」の節があり、コマンド数（54）に含まれます（以前の「含めない」方針から変更）。
- **V3 の破壊的変更・Known gaps**: v2.14 当時は Early Access で、Known gaps に Amazon Linux 2 非対応・非 TUI モード非対応・セッション非互換を挙げていました。現行の Known gaps（セッションの再開は V2 → V3 のみ、`/checkpoint` なし、glibc が古い Linux では V2、Classic は廃止）は [09_v3/](../09_v3/README.md) を参照してください。
- 変換は「universal（V2 + V3）」形式であり、元のフィールドを残したまま新しい権限ルールを追加します。V2 に戻して使う場合も設定は機能します。
- 変換後は `/upgrade-agent diagnostics` で警告を確認し、`regex-*` 系の近似変換は意図どおりか目視で確認してください。

---

## 関連リンク

- [09_v3/ Kiro CLI v3（Early Access）概要](../09_v3/README.md) — 4 本柱・Breaking changes・Known gaps
- [33. v2.13 Introspect サブエージェント・グローバル hooks](33_v213IntrospectGlobalHooks.md) — V3 の直前の追加機能
- [30. v2.8 / V3 プレビュー](30_v28V3Preview.md) — V3 Early Access の入口（v2.8.0）
- [変更履歴 v2.14.0](../02_update/01_changelog.md)
- [Upgrading agent configs（公式）](https://kiro.dev/docs/cli/v3/upgrade-agent/)
- [Agent config（公式 V3）](https://kiro.dev/docs/custom-agents/configuration-reference/) ／ [Permissions（公式 V3）](https://kiro.dev/docs/cli/v3/permissions/)
- [公式 Changelog v2.14](https://kiro.dev/changelog/cli/2-14/)

---

**最終更新**: 2026-12-10（v3.10.0 のファイルパス規則と `hidden-tool` の直し方を追記、コマンド数を 54 に更新）  
**対象バージョン**: Kiro CLI v2.14.0+（V3 は v3.0.0 で既定。v3.3.0 で許可ルールを広げない動作。v3.10.0 でファイルパス規則を V2 と同じく照合。v2.29.0 `kiro-cli agent upgrade <dir>`、v2.30.0 権限の更新、v2.36.0 権限の警告、v2.37.0 起動時の自動アップグレードの既定化を含む）
