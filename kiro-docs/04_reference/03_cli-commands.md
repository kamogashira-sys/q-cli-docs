[ホーム](../../README.md) > [リファレンス](README.md) > CLI Commands

# Kiro CLI Commands リファレンス

**出典**: [CLI commands - Kiro CLI Documentation](https://kiro.dev/docs/reference/cli-commands/)（Page updated: December 8, 2026。コマンドとフラグ・環境変数の名前の一覧と、全節の説明文を December 8, 2026 版と照合済み。実機は 3.10.0 の `--help` と照合。v3.11.0〜v3.13.0 の追加分は実機 3.13.0 の `--help` で名前を確認。v3.14.0 の追加分は公式 Changelog の記述だけで、実機を確認していません。公式 CLI commands は再取得していません）

Kiro CLI の `kiro-cli` コマンドおよびその引数を網羅する辞書的リファレンスです。

> **注**: `kiro-cli acp`（Agent Client Protocol）コマンドは [/docs/cli/acp/](https://kiro.dev/docs/cli/acp/) に独立した詳細記述があります。本ファイルでは `kiro-cli acp` の詳細は扱いません（[13. ACP](../01_features/13_ACP.md) 参照）。公式 CLI commands（Page updated: December 8, 2026）と実機 3.10.0 の `kiro-cli acp --help` には、`--login`（ターミナルで Kiro にサインインして、サーバーを起動せずに終了する。ACP クライアントは、サインイン後に再接続する）、`--auth-method <cli|client>`（V3 のみ。別名 `--authMethod`）、`--workspace-trust <trusted|untrusted>`（**v3.9.0+、V3 のみ**。ACP クライアントのワークスペースの信頼の判断を渡す。指定しないときはワークスペースを信頼する。実機 3.10.0 の `--help` によれば、`trusted` はそのワークスペースのフック・エージェント・MCP サーバーを読み込み、`untrusted` はクライアントがワークスペースを信頼しないことを示す。→ [13. ACP](../01_features/13_ACP.md)・[58. v3.8.1〜v3.10 新機能](../01_features/58_v310NewFeatures.md)）があります。`--agent`・`--model`・`--effort`・`--trust-all-tools`・`--trust-tools` は V2 のみです。

---

## 📋 目次

- [グローバル引数](#グローバル引数)
- [コマンド一覧（公式16コマンド + 5件）](#コマンド一覧公式16コマンド--5件)
- [セッション管理](#セッション管理)
- [ログファイル](#ログファイル)
- [環境変数](#環境変数)
- [関連リンク](#関連リンク)

---

## グローバル引数

**出典**: [Global arguments](https://kiro.dev/docs/reference/cli-commands/#global-arguments)

すべての Kiro CLI コマンドで使用可能：

| 引数 | 短縮 | 説明 |
|------|------|------|
| `--verbose` | `-v` | ログ詳細度を上げる（`-v`、`-vv`、`-vvv` で繰り返し可能） |
| `--agent` | — | 特定のカスタムエージェント設定で会話を開始 |
| `--v3` | — | この起動を V3 エージェントハーネスで始める（公式 CLI commands） |
| `--v2` | — | この起動を V2 エージェントハーネスで始める。保存済みの `chat.agentEngine` に優先し、保存値は変えない。`--v3` と同時に指定できず、ルートでは `--legacy-ui`（別名 `--classic`）とも同時に指定できない（公式 CLI commands） |
| `--tui` | — | チャットを TUI モードで起動（実機 3.10.0 のルートの `--help`。公式 CLI commands の表に記載なし） |
| `--legacy-ui`（別名 `--classic`） | — | 実機 3.10.0 のルートの `--help` は「Launch chat in legacy UI mode [aliases: --classic]」。3.0.0 以降、Classic は動かず、Classic の移行画面（Classic upgrade prompt）を出すだけ（下の `chat` の表と [55. v3.0 新機能](../01_features/55_v30NewFeatures.md)） |
| `--help` | `-h` | ヘルプ情報を表示 |
| `--version` | `-V` | バージョン情報を表示 |
| `--help-all` | — | すべてのサブコマンドのヘルプを表示（公式 CLI commands）。実機 3.10.0 のルートの `--help` には出ず、`kiro-cli --help-all` はエラーにならずに、ルートの `--help` と同じ内容を出す |
| `-r, --resume` | — | このディレクトリの直近の会話を再開（`chat --resume` の短縮形） |
| `--resume-id <SESSION_ID>` | — | セッション ID を指定して会話を再開（`chat --resume-id` の短縮形） |
| `--resume-picker`（別名 `--list`） | — | このディレクトリの会話を対話的に選んで再開（`chat --resume-picker` の短縮形） |
| `--cloud` | — | このセッションをクラウドサンドボックスで実行（実機の説明「shorthand for chat --cloud」） |
| `--repo <REPO>` | — | クラウドセッションで開くリポジトリ（実機の説明「shorthand for chat --repo」） |

> `-r, --resume`・`--resume-id`・`--resume-picker`・`--cloud`・`--repo` の 5 行の出典は、実機 3.10.0 の `kiro-cli --help` です（公式 CLI commands のグローバル引数の表にはない）。各フラグの詳細は下の `chat` の表を参照してください。

---

## コマンド一覧（公式16コマンド + 5件）

> ⚠ **3.0.0 以降の注記**: 下の 3（`translate`）・4（`doctor`）・6（`theme`）・8（`inline`）は 3.0.0 で廃止されました。公式 [CLI commands](https://kiro.dev/docs/reference/cli-commands/)（Page updated: December 8, 2026）の現行の一覧は、`crew`・`agent`・`chat`・`acp`・`update`・`integrations`・`login`・`logout`・`whoami`・`settings`・`diagnostic`・`issue`・`version`・`mcp` です。実機 3.10.0 の `kiro-cli --help` の一覧には、`acp`（公式 CLI commands が隠しサブコマンドと記載）と `version` が出ません（どちらも `kiro-cli acp --help`・`kiro-cli version --help` は動きます）。一方、公式の一覧にない `profile`・`powers` が出ます。`profile` は公式 CLI commands に記載がなく（21 を参照）、**公式未掲載・実機で確認**です。実機 3.3.0 の `kiro-cli --help` に出ていた `serve` は、**実機 3.8.0・3.10.0 では削除済み**です。`kiro-cli serve --help` が「`kiro-cli serve` has been removed. Run `kiro-cli acp` to drive the agent from another program over stdio.」と答えます。`serve` は公式 CLI commands に記載がなく、公式 Changelog v3.5.0 の Fixes に「`kiro-cli serve` requires the bearer token it prints at startup on every connection」とあるため、3.5.0 には存在しました。公式 Changelog（3.4〜3.10。v3.8.0 の名前付きページを含む）と実機 3.8.0・3.10.0 の内蔵 changelog（`kiro-cli version --changelog=all`）に削除の記載はなく、**3.5.0 より後のどの版で削除されたかは未確認**です。`dashboard` と `autocomplete` も 3.0.0 で廃止されました（下の見出しはありません）。

> 1〜16 は公式 [CLI commands](https://kiro.dev/docs/reference/cli-commands/) リファレンスに記載のあったコマンドです（3・4・6・8 は 3.0.0 で廃止。現行の一覧は上の注記のとおり）。17 の `crew` は各バージョンの公式 Changelog で確認したサブコマンドで、現行の公式 CLI commands（Page updated: December 8, 2026）の一覧にも掲載されています。18〜19（`voice-serve`／`voice-cloud-setup`）は公式 Changelog と公式 Voice mode で確認できるサブコマンドで、公式 CLI commands の一覧には掲載がありません。20（`powers`）と 21（`profile`）も公式 CLI commands に記載がなく、実機の `--help` で確認しています。**`voice-serve`・`voice-cloud-setup` は、実機 3.8.0・3.10.0（Linux）では `error: unrecognized subcommand` になります**（`kiro-cli voice-serve --help` で確認）。公式 [Voice mode](https://kiro.dev/docs/cli/voice/) は現行のコマンドとして記載しており、`voice` 機能を組み込んだビルドの `kiro-cli` が必要と書いています。実機でこれらが認識されない原因（ビルドの違いか、削除か）は未確認です。22（`kmux`）は、公式 Changelog v3.12 で確認したサブコマンドで、公式 CLI commands の一覧への掲載は確認していません。実機 3.13.0（macOS）の `kiro-cli --help` の一覧には出ませんが、`kiro-cli kmux --help` は応答します。

### 1. `kiro-cli agent`

エージェント設定を管理。**v1.26.0+ でエージェント名は位置引数** に変更（`--name my-agent` → `my-agent`）。

```bash
kiro-cli agent [SUBCOMMAND] [AGENT_NAME] [OPTIONS]
```

**サブコマンド**:

| サブコマンド | 説明 |
|------------|------|
| `list` | 利用可能なエージェント一覧 |
| `create <name>` | エージェント設定を作成（v1.26.0+ で位置引数）。実機 3.10.0 の `--help`: `-d, --directory <DIRECTORY>`（保存先。指定しないときはグローバルのエージェントのディレクトリ）、`-f, --from <FROM>`（作成の出発点にするエージェント名） |
| `edit [name]` | エージェント設定を編集（指定なしなら現在のエージェント、v1.26.0+）。実機 3.10.0 の `--help`: `--path <PATH>`（編集するエージェント設定ファイルのパス） |
| `validate` | 指定パスの設定を検証。**`--path <PATH>`（`-p`）が必須**（公式 CLI commands の例と実機 3.10.0 の `--help`。位置引数で渡すとエラーになる） |
| `migrate` | プロファイルをエージェントに移行（既存エージェントに破壊的の可能性あり）。オプション `--force`（実機 3.10.0 の `agent migrate --help`。説明はなく、公式 CLI commands の表にもない） |
| `set-default` | セッション開始時のデフォルトエージェント設定 |
| `upgrade <dir>` | ディレクトリ直下の `*.json` のエージェント設定を、V2 と V3 の両方が読む形式へアップグレード（v2.29.0+）。`--dry-run` で書き込まずにプレビュー、`--no-backup` で既定のバックアップ（`<name>.json.bak`）を省略。サブディレクトリは検索しない。v2.36.0 以降は、アップグレード後のルールが V2 で許可されていたものを拒否・非表示・承認要求にするときに警告し、結果の表にファイルごとの警告数 `(N warnings)` を示す。**公式 CLI commands の `agent` のサブコマンド表には現在も未掲載**（Page updated: December 8, 2026 で再確認）で、公式 [Upgrading agent configs](https://kiro.dev/docs/cli/v3/upgrade-agent/) と実機 2.33.0 の `kiro-cli agent --help`・`kiro-cli agent upgrade --help` で確認（→ [34. v2.14 /upgrade-agent](../01_features/34_v214UpgradeAgent.md)・[48. v2.29 新機能](../01_features/48_v229NewFeatures.md)） |

**例**:

```bash
kiro-cli agent list

# v1.26.0+: エージェント名は位置引数
kiro-cli agent create my-agent
kiro-cli agent edit my-agent
kiro-cli agent edit                  # 現在のエージェント

# 設定の検証（--path が必須）
kiro-cli agent validate --path ./my-agent.json
kiro-cli agent set-default my-agent
```

### 2. `kiro-cli chat`

Kiro とのインタラクティブチャットセッションを開始。**サブコマンドなしで `kiro` を実行すると `kiro-cli chat` がデフォルト**。

```bash
kiro-cli chat [OPTIONS] [INPUT]
```

| 引数 | 説明 |
|------|------|
| `--no-interactive` | インタラクティブモードを使わず最初の応答を STDOUT に出力。**v3.14.0+**: テキスト出力の V3 の実行は、各ターンのクレジットと経過時間を stderr に表示する（stdout は変わらない。公式 Changelog [v3.14](https://kiro.dev/changelog/cli/3-14/)。公式 [Headless](https://kiro.dev/docs/cli/headless/#credits-and-time-on-stderr)） |
| `--resume` / `-r` | 当該ディレクトリの直前の会話を再開（v2.27.0 以降、[V3] は現在のローカル／クラウドの起動場所に一致する最新のセッションを選ぶ） |
| `--resume-picker` | セッションピッカーで再開対象を選択 |
| `--resume-id <ID>` | 特定 ID のセッションを再開（**v2.17.0+**: ローカルセッションだけでなく、Web/Mobile/IDE 等で開始した **Cloud Sessions** の ID を指定した場合はクラウドサンドボックスにアタッチする。同一フラグでローカル／クラウド両方のセッション ID を受理） |
| `--list-sessions` | 当該ディレクトリの保存済みセッション一覧。クラウドセッションはアカウント単位のため、どのディレクトリからでも一覧に出る（実機 3.10.0 の `--help`） |
| `--all-cwds` | `--list-sessions` と併用し、すべてのワークスペース（ローカルの保存先のみ）にわたって一覧する。JSON 出力では cwd ごとに 1 つのエンベロープを出す（実機 3.10.0 の `chat --help`。公式 CLI commands の表に記載なし、導入版は確認できない） |
| `--list-models` | 利用可能なモデルを表示 |
| `-f, --format <FORMAT>` | `--list-models`・`--list-sessions` の出力形式: `plain`（既定。Markdown）／`json`／`json-pretty`（実機 3.10.0 の `chat --help`。公式 CLI commands の表にはなく、例 `kiro-cli chat --list-models --format json` にだけ出る） |
| `--output-format <OUTPUT_FORMAT>` | 応答の出力形式: `text`（既定）または `stream-json`（ACP のイベントを 1 行 1 件の JSON Lines で stdout に出す）。`stream-json` は `--no-interactive` を含む（実機 3.10.0 の `chat --help`。公式 CLI commands の表にはない。→ 公式 [Headless mode](https://kiro.dev/docs/cli/headless/)） |
| `--delete-session <ID>` | 保存済みセッションを ID で削除 |
| `--session-source <v1\|v2>` | `--delete-session` の対象を V1 または V2 の保存先だけにする（既定は両方）（実機 3.10.0 の `chat --help`。公式 CLI commands の表に記載なし、導入版は確認できない） |
| `--tui` | 新しい端末 UI を使う（実機 3.10.0 の `chat --help`。公式 CLI commands の表に記載なし） |
| `--legacy-ui`（別名 `--classic`） | 実機 3.10.0 の `chat --help` は「Show the Classic upgrade prompt (Classic no longer runs)」。**3.0.0 以降、Classic は動かず、このフラグは Classic の移行画面を出すだけ**。`--agent-engine v1` と、`KIRO_CHAT_UI` または `chat.ui` を `tui` 以外にした場合も同様に、対話型ではアップグレードを案内し、ヘッドレスでは既定の動作になる（実機 3.10.0 の `--agent-engine` の説明） |
| `--agent` | 使用するエージェントを指定。**v3.6.0+**: V3 の `--no-interactive` 実行では、`--agent kiro_default` と `--agent kiro_planner` で V3 の既定のエージェントとプランのエージェントを始められる。存在しないエージェントを指す `chat.defaultAgent` は、警告して続行する（公式 Changelog v3.6.0）。⚠ **v2.27.1+**（公式 [Exit codes](https://kiro.dev/docs/reference/exit-codes/)・[Changelog v2.27 の Patches 節](https://kiro.dev/changelog/cli/2-27/#patch-2-27-1)）: 非対話実行（`--no-interactive`、V2 または V3）で指定エージェント（または V3 の新規セッションでの `chat.defaultAgent`）が利用できない場合は既定エージェントで回答せず **exit 4**（Requested Agent Not Found）、それ以外の理由で適用できない場合は **exit 1** で終了。名前を指定しない実行（`--agent` なしの再開を含む）は対象外で、`--trust-all-tools` に関係なく適用される（→ [15. Exit Codes](../01_features/15_ExitCodes.md)） |
| `--trust-all-tools` | 全ツールを確認なしで使用 |
| `--trust-tools` | 特定ツールのみ信頼（カンマ区切り）。**v3.6.0+**: V3 の `--no-interactive` 実行で `--trust-tools=web_search` が Web 検索を信頼し、`use_aws` を指定すると「効果なし」の警告が出る（公式 Changelog v3.6.0）。v3.3.0+: V3 の非対話実行では V2 のツール名、`@server`、`*`/`?` のパターンも指定できる（公式 CLI commands・[Headless mode](https://kiro.dev/docs/cli/headless/)） |
| `--trust-workspace` | **[V3] ワークスペースの信頼確認を 1 回の起動だけ省略（v2.34.0+）**: **Trust this workspace?** 画面を表示せず、フォルダの hooks・agents・MCP サーバー・workflows を確認なしに読み込む。決定は保存されないため、以前に信頼を保存していないフォルダでは、次の起動で再び確認される。公式 CLI commands（Page updated: December 8, 2026）の `chat` の表、公式 [Permissions](https://kiro.dev/docs/permissions/#trust-a-workspace-in-kiro-cli)、実機 3.10.0 の `kiro-cli chat --help` で確認（以前の公式 CLI commands の表には未掲載だった。導入時は実機 2.34.0 で確認。→ [53. v2.34 新機能](../01_features/53_v234NewFeatures.md)） |
| `--workspace-trust <TRUST>` | **非対話実行のワークスペースの信頼（v3.11.0+）**: `trusted` はそのフォルダの MCP サーバー・Hook・エージェント・そのほかのワークスペースの設定を読み込み、`untrusted` は何も読み込まず、V3 のエンジンでだけ動く。指定しないと、従来どおり信頼する扱い。`untrusted` のとき、ユーザーレベルの設定は読み込まれ、自分の Hook を含め Hook は実行されない。**実行をサンドボックスで囲むものではない**（公式 Changelog [v3.11](https://kiro.dev/changelog/cli/3-11/)。公式 [Permissions](https://kiro.dev/docs/permissions/#run-headless-in-an-untrusted-folder)。実機 3.13.0 の `chat --help` で確認）。`--trust-workspace`（その起動だけフォルダを信頼する）とは別のフラグ |
| `--require-mcp-startup` | MCP サーバー起動失敗時に exit code 3 で終了。v2.22.0 以降、非対話の V3 実行では開始前に MCP サーバーの起動を待つ（公式 Exit codes は、失敗・起動状態が判定できない場合・30 秒以内に状態の報告がない場合も exit code 3 と説明） |
| `--effort <LEVEL>` | セッションの初期の推論 effort（`low`/`medium`/`high`/`xhigh`/`max`、v2.6.0+）。v2.27.0 以降は非対話実行にも適用。V3 では起動時のセッションにだけ適用され、既定としては保存されない（公式 Reasoning effort）。v3.13.0 で、`--no-interactive` の実行の `--effort` が、無視されずにモデルの一覧を待つようになった（公式 Changelog [v3.13](https://kiro.dev/changelog/cli/3-13/)） |
| `--model <MODEL>` | 使用するモデル。v2.26.1 以降は V2 の `--no-interactive` 実行にも適用され、空でない値を明示するとエージェントのモデルと再開したセッションの保存済みモデルを上書きする |
| `--mode <MODE>` | **[V3]** セッションのモード: `default` または `spec`（`vibe` は `default` の別名）。エージェントがモードを選ぶときは無視される。v3.5.0+ では、利用できないモードを指定したヘッドレス実行が終了コード 4 で終わり、エージェントを指定しない V3 の `--no-interactive` にも適用される（`--agent` と `chat.defaultAgent` が優先）。公式 [CLI commands](https://kiro.dev/docs/reference/cli-commands/) で確認 |
| `--wrap` | 行折返しモード: `always`/`never`/`auto`（既定） |
| `--cloud` | **Cloud Sessions（プレビュー、v2.17.0+）**: マネージドクラウドサンドボックス上で新規セッションを作成（→ [36. Cloud Sessions](../01_features/36_CloudSessions.md)）。v2.23.0 以降、[V3] はリポジトリを接続する前にセッションを開始し、後から `/repo` で紐付けられる。v2.24.1 以降、Windows でも `chat` サブコマンドなしで動作。**v2.32.0 以降、[V3] は非対話実行（`--no-interactive`）でも使え**、プレーンテキスト出力にクラウドセッション ID が出力される（公式 [Headless mode](https://kiro.dev/docs/cli/headless/#cloud-sessions-in-v3)）。**v3.4.0+**: `--cloud --resume` が、アカウント全体で最新のクラウドセッションを `--no-interactive` 実行でも継続する。クラウドセッションがないと終了コード 1 で `no cloud session to --resume; start one with --cloud` と出力する（3.4.0 より前は、ヘッドレス実行で `--cloud` と `--resume` の併用を拒否した）。`--repo` と `--resume` は併用できない。**v3.5.0+**: 組織が Amazon VPC に接続したクラウドセッションは、プレーンテキストの `--no-interactive --cloud` 実行で stderr に `[cloud] vpc <name> · <vpc-id> · <region>` を出力し、`--output-format stream-json` では `cloudSession` レコードの `vpcConnection` に同じ情報を載せる（公式 [Cloud sessions in your VPC](https://kiro.dev/docs/cloud-sessions/vpc/)・[Headless mode](https://kiro.dev/docs/cli/headless/)）。→ [36. Cloud Sessions](../01_features/36_CloudSessions.md) |
| `--repo <URL>` | `--cloud` と併用し、作成する Cloud Session にリポジトリを紐付け（v2.17.0+）。セッション内では `/repo` ピッカーでも指定可能。公式 CLI commands（Page updated: December 8, 2026）は `--repo <owner/repository>` とし、V3 のクラウドセッションに 1 つ以上のカンマ区切りのリポジトリを追加すると説明している。v2.32.0 以降は [V3] の非対話実行でも使える。**v3.14.0+**: ソースプロバイダーが接続されていないリポジトリを指定すると、そのプロバイダーの名前と、接続する場所を示す（公式 Changelog [v3.14](https://kiro.dev/changelog/cli/3-14/)。公式 [Cloud sessions](https://kiro.dev/docs/cloud-sessions/)） |
| `--sandbox` | **[V3] ヘッドレス実行にローカルコマンドサンドボックスを必須にする（v2.31.0+）**: `--no-interactive` または `--output-format stream-json` と併用する。保護を開始できない場合は終了する。保存済みの `sandbox.json`（`enabled: true`）は V3 ヘッドレス実行に適用されるため、保護なしでの継続を止めたい場合に指定する（公式 CLI commands（Page updated: December 8, 2026）・[Headless mode](https://kiro.dev/docs/cli/headless/)）。**公式は掲載、実機 3.10.0 の `kiro-cli chat --help` には表示されない**（実機 2.33.0・3.8.0 でも表示されなかった）。実機 3.10.0 で `kiro-cli chat --sandbox --help` は終了コード 0 で、未知のフラグ（`kiro-cli chat --no-such-flag --help`）は終了コード 2 のため、構文としては受け付ける。サンドボックスを使うヘッドレス実行そのものは実行していない（→ [50. v2.31 新機能](../01_features/50_v231NewFeatures.md)） |
| `--sessions` | **セッションダッシュボードへ直接起動（v2.21.0+、V3/KAS 限定）**: ダッシュボードを閉じるとチャットに落ちずに終了する。ヘルプ本文は「Launch straight into the session dashboard (V3/KAS only); closing it exits rather than dropping into a chat」（→ [40. v2.21 新機能](../01_features/40_v221NewFeatures.md)） |
| `--v2` | **この実行を V2 エージェントハーネスで走らせる（v2.21.4+）**: `kiro-cli` と `kiro-cli chat` の両方で有効。保存済みの既定設定を上書きしない |
| `--v3` | この実行を V3 で起動（v2.8.0+）。**3.0.0 以降は V3 が対話型の既定**のため、V3 が既定の環境では不要（`--v3` は保存済みの既定を上書きせず、初回起動の選択プロンプトも出さない）。→ [09_v3/](../09_v3/README.md)、[55](../01_features/55_v30NewFeatures.md) |
| `--agent-engine <ENGINE>` | 使用するエージェントエンジンを明示指定: `v1` / `v2` / `v3`。**3.0.0 以降、`v1`（Classic）は動かず、選ぶと V3 を提案される**。何も選ばないときの既定は、対話型は V3、`--no-interactive`・標準入力のパイプは V2（`--trust-all-tools` は V3）、V1・V2 のセッションの `--resume-id` と V3 を動かせない環境は V2（実機 3.10.0 の `kiro-cli chat --help` と公式 [Choose an agent harness](https://kiro.dev/docs/cli/agent-harness/)）。`--v2`・`--v3` と同時に指定できない |
| `INPUT` | 最初の質問（位置引数）。**v3.10.0+**: 対話型の V3 セッションは、MCP サーバーの接続を最大 30 秒待ってからこのメッセージを送るため、最初のターンでそのサーバーのツールを使える。30 秒を過ぎると、それまでに接続したサーバーで送る。後から入力したメッセージは MCP サーバーを待たない。待ち時間は設定できず、`--no-interactive` の実行は代わりに `mcp.noInteractiveTimeout` を使う（公式 CLI commands、→ [Headless mode](https://kiro.dev/docs/cli/headless/)・[設定リファレンス](01_settings.md)） |

**例**:

```bash
# インタラクティブチャット開始
kiro-cli

# 直接質問
kiro-cli chat "How do I list files in Linux?"

# 非インタラクティブ＋全ツール信頼
kiro-cli chat --no-interactive --trust-all-tools "Show me the current directory"

# 直前会話を再開
kiro-cli chat --resume

# 特定 ID のセッション再開（ローカル）
kiro-cli chat --resume-id abc123-def456

# Cloud Sessions（Web/Mobile/IDE 等で開始）にアタッチ
kiro-cli chat --resume-id <cloud-session-id>

# セッションピッカー
kiro-cli chat --resume-picker

# Cloud Sessions（マネージドクラウドサンドボックスで実行）
kiro-cli chat --cloud

# Cloud Sessions にリポジトリを紐付け
kiro-cli chat --cloud --repo https://github.com/example/my-repo

# 特定エージェントで開始
kiro-cli chat --agent my-agent "Help me with AWS CLI"
```

### 3. `kiro-cli translate`

> ⚠ **3.0.0 で廃止**: デスクトップアプリとともに削除されました。実機 `kiro-cli 3.3.0` では 「unrecognized subcommand」になります（公式 [Changelog v3.0](https://kiro.dev/changelog/cli/3-0/)、→ [55. v3.0 新機能](../01_features/55_v30NewFeatures.md)）。以下は 3.0.0 より前の版の記述です。

自然言語をシェルコマンドに翻訳。

```bash
kiro-cli translate [OPTIONS] [INPUT...]
```

| 引数 | 短縮 | 説明 |
|------|------|------|
| `--n` | `-n` | 生成する候補数（最大5） |
| `INPUT` | — | 自然言語記述（位置引数） |

```bash
kiro-cli translate "list all files in the current directory"
kiro-cli translate "find all Python files modified in the last week"
kiro-cli translate -n 3 "search for text in files"
```

### 4. `kiro-cli doctor`

> ⚠ **3.0.0 で廃止**: デスクトップアプリとともに削除されました。実機 `kiro-cli 3.3.0` では `kiro-cli doctor` が「has been removed. Run `kiro-cli diagnostic` for system info, or `kiro-cli issue` to report a problem.」と表示します（システム情報は `kiro-cli diagnostic`、問題の報告は `kiro-cli issue` を使います）（公式 [Changelog v3.0](https://kiro.dev/changelog/cli/3-0/)、→ [55. v3.0 新機能](../01_features/55_v30NewFeatures.md)）。以下は 3.0.0 より前の版の記述です。

インストール・設定の問題を診断・修正。

```bash
kiro-cli doctor [OPTIONS]
```

| 引数 | 短縮 | 説明 |
|------|------|------|
| `--all` | `-a` | 修正なしで全診断テスト実行 |
| `--strict` | `-s` | 警告でもエラー扱い |
| `--format` | `-f` | 出力形式: `plain`/`json`/`json-pretty` |

```bash
kiro-cli doctor
kiro-cli doctor --all
kiro-cli doctor --strict
```

### 5. `kiro-cli update`

Kiro CLI を最新版に更新。

```bash
kiro-cli update [OPTIONS]
```

| 引数 | 説明 |
|------|------|
| `--check` | 更新があるかを確認するだけで、インストールしない |
| `--force` | 公式 CLI commands: 公開されている版を、インストール済みの版と同じかそれより新しくてもインストールする（再インストールまたはダウングレードになりうる）。実機 3.10.0 の `--help`: 「Force installation even if already on latest version」 |

```bash
kiro-cli update
kiro-cli update --check
kiro-cli update --force
```

**挙動（公式 CLI commands、Page updated: December 8, 2026）**:
- パッケージマネージャー（deb・rpm など）でインストールした場合、`kiro-cli update` は、そのパッケージマネージャーでの更新方法を表示するだけで、`--force` を付けても何もインストールしない。
- macOS と Linux で、Kiro CLI のあるディレクトリに書き込めないときは、何もインストールせず、`sudo kiro-cli update` を実行するよう案内する。
- Windows の 3.5.0 以降で、全ユーザー向けにインストールした Kiro CLI（Program Files 配下、または `HKLM\SOFTWARE\Kiro\CLI` に登録）は管理者が更新する。この場合 `kiro-cli update` は何もインストールせず、「`Kiro CLI is installed for all users in <folder>, so only an administrator can update it. Ask your administrator for the new version.`」と表示して 0 以外の終了コードで終わる。バックグラウンドの更新確認も動かない。3.5.0 より前は、更新プログラムが全ユーザー向けのコピーの後ろに、ユーザー単位のコピーを非表示でインストールしていた。

**公式どうしの記述の食い違いと実機 3.10.0**: 公式 CLI commands（Page updated: December 8, 2026）の `update` のオプションは `--check` と `--force` です。一方、公式 [Managed updates](https://kiro.dev/docs/enterprise/managed-updates/)（Page updated: October 29, 2026）は「`kiro-cli update` のオプションはプラットフォームで異なる」とし、macOS は `--non-interactive`・`--relaunch-dashboard`・`--rollout` に対応して `--check` と `--force` を受け付けず、Windows は `--check`・`--force` に対応すると書いています。**実機 3.10.0（Linux）の `kiro-cli update --help` には `--check` と `--force` だけがあり、`--non-interactive`・`--relaunch-dashboard`・`--rollout` はありません**。以前の本ページが載せていた `--non-interactive`（`-y`）と `--relaunch-dashboard`（既定 true）は、実機 3.10.0 に存在しません。macOS での実際の挙動は未確認です。

### 6. `kiro-cli theme`

> ⚠ **3.0.0 で廃止**: デスクトップアプリとともに削除されました。実機 `kiro-cli 3.3.0` では 「unrecognized subcommand」になります（公式 [Changelog v3.0](https://kiro.dev/changelog/cli/3-0/)、→ [55. v3.0 新機能](../01_features/55_v30NewFeatures.md)）。以下は 3.0.0 より前の版の記述です。

オートコンプリートドロップダウンメニューの視覚テーマを取得・設定。

```bash
kiro-cli theme [OPTIONS] [THEME]
```

| 引数 | 説明 |
|------|------|
| `--list` | 利用可能なテーマ一覧 |
| `--folder` | テーマディレクトリパス表示 |
| `THEME` | テーマ名: `dark`/`light`/`system` |

```bash
kiro-cli theme --list
kiro-cli theme dark
kiro-cli theme light
kiro-cli theme system
```

### 7. `kiro-cli integrations`

Kiro のシステム統合を管理（macOS と Linux で利用可能）。

```bash
kiro-cli integrations <SUBCOMMAND> [OPTIONS] <INTEGRATION>
```

**サブコマンド**:

| サブコマンド | 説明 |
|------------|------|
| `install [integration]` | 統合をインストール（例: kiro-command-router） |
| `uninstall [integration]` | 統合をアンインストール |
| `reinstall [integration]` | 再インストール |
| `status [integration]` | 統合状態を確認 |

**オプション**:
- `--silent` / `-s`: 状態メッセージを抑制（`install`・`uninstall`・`reinstall` 用）
- `--format` / `-f`: 出力形式（status コマンド用）

オプションは統合の名前の前に置きます（例: `kiro-cli integrations uninstall --silent kiro-command-router`）。

#### Kiro Command Router（v1.26.0+）

`kiro` コマンドを CLI または IDE に振り分ける統合エントリポイント。

**問題**: 既定では `kiro` コマンドが Kiro IDE を起動。多くのユーザーは CLI 起動を好む（IDE はアプリアイコンから起動するため）。

**インストール**:

```bash
# ルーターをインストール
kiro-cli integrations install kiro-command-router

# CLI をデフォルトに設定
kiro set-default cli

# または IDE をデフォルトに設定
kiro set-default ide
```

**インストール後の動作**:
- `kiro` — デフォルト（CLI または IDE）を起動
- `kiro-cli` — 常に CLI を起動
- `kiro ide` — 常に IDE を起動

### 8. `kiro-cli inline`

> ⚠ **3.0.0 で廃止**: デスクトップアプリとともに削除されました。実機 `kiro-cli 3.3.0` では 「unrecognized subcommand」になります（公式 [Changelog v3.0](https://kiro.dev/changelog/cli/3-0/)、→ [55. v3.0 新機能](../01_features/55_v30NewFeatures.md)）。以下は 3.0.0 より前の版の記述です。

入力中に表示されるインラインサジェスト（ゴーストテキスト）を管理。

```bash
kiro-cli inline [SUBCOMMAND] [OPTIONS]
```

**サブコマンド**:

| サブコマンド | 説明 |
|------------|------|
| `enable` | インラインサジェスト有効化 |
| `disable` | 無効化 |
| `status` | 現在の状態表示 |
| `set-customization` | カスタマイズモデル選択 |
| `show-customizations` | 利用可能カスタマイズ表示 |

```bash
kiro-cli inline enable
kiro-cli inline disable
kiro-cli inline status
kiro-cli inline show-customizations --format json
```

→ 詳細: [25. AutoComplete](../01_features/25_AutoComplete.md)

### 9. `kiro-cli login`

Builder ID、Identity Center、ソーシャルログイン（Google/GitHub）で認証。

```bash
kiro-cli login [OPTIONS]
```

| オプション | 説明 |
|---------|------|
| `--license <TYPE>` | ライセンス種別: `pro`（Identity Center）または `free`（Builder ID/Google/GitHub） |
| `--identity-provider <URL>` | Identity Provider URL（Identity Center 用）。デバイスコードでのサインインでは、IAM Identity Center の開始 URL、または職場のメールアドレス・Kiro の開始 URL（例: `user@example.com`・`kiro.dev/start/K-AAEXAMPLE`）で組織の ID プロバイダーを探す（実機 3.13.0 の `login --help`。公式 CLI commands の表との照合は未実施） |
| `--region <REGION>` | AWS リージョン（Identity Center 用） |
| `--social <PROVIDER>` | ソーシャルプロバイダー: `google` または `github` |
| `--use-device-flow` | デバイスフロー強制（リモート/SSH 環境用）。**v3.11.0+**: Microsoft Entra ID や Okta などの組織の ID プロバイダーでも使える。職場のメールアドレスまたは Kiro の開始 URL を入力し、任意のデバイスで ID プロバイダーのページでサインインを完了する。先に、ID プロバイダーの管理者が、Kiro アプリのデバイスサインインを許可する必要がある（公式 Changelog [v3.11](https://kiro.dev/changelog/cli/3-11/)。公式 [Authentication](https://kiro.dev/docs/getting-started/authentication/#sign-in-through-your-organizations-identity-provider)） |
| `--verbose` | ログ詳細度（繰返し可） |
| `--help` | ヘルプ表示 |

**認証方式**:

| 環境 | 動作 |
|------|------|
| **ローカル** | ブラウザを開いて統一認証ポータルを表示し、認証方式を対話的に選ぶ。認証方式を選ぶフラグ（`--license`・`--social` など）は、ローカルでは原則として無視され、ブラウザの画面が方式を決める（公式の記述は「generally ignored」） |
| **リモート（SSH）** | デバイスフローを自動使用。デバイスコードと URL を表示し、別の端末で認証を完了する。CLI は完了を待ってポーリングする |
| **グラフィカルセッションのない Linux** | **v3.2.1+**: `DISPLAY` も `WAYLAND_DISPLAY` も設定されていない Linux ホスト（コンテナなど）の端末で実行した `kiro-cli login` も、デバイスフローを使う。WSL はブラウザのフローのまま |

出典: 公式 CLI commands（Page updated: December 8, 2026）の Authentication Methods。

```bash
# 基本ログイン（ローカルではブラウザ、リモートではデバイスコード）
kiro-cli login

# Identity Center
kiro-cli login --license pro --identity-provider https://my-org.awsapps.com/start --region us-east-1

# ソーシャルログイン
kiro-cli login --social google

# デバイスフロー強制（SSH セッション用）
kiro-cli login --use-device-flow
```

→ 詳細: [12. RemoteAuth](../01_features/12_RemoteAuth.md)

### 10. `kiro-cli logout`

サインアウトして認証情報をクリア。

```bash
kiro-cli logout
```

**クリアされるもの**: 認証トークン、セッション認証情報、ユーザープロファイル情報

**保持されるもの**: エージェント設定、保存会話、設定、MCP サーバー設定

> **注**: ログアウトはユーザー全体に作用し、すべてのワークスペースに影響します。

### 11. `kiro-cli whoami`

現在のユーザーと認証状態を表示。

```bash
kiro-cli whoami [OPTIONS]
```

| オプション | 短縮 | 説明 |
|---------|------|------|
| `--format` | `-f` | 出力形式: `plain`/`json`/`json-pretty` |
| `--verbose` | `-v` | ログ詳細度（繰返し可） |

```bash
kiro-cli whoami
kiro-cli whoami --format json-pretty
```

**出力情報**: ユーザー名/ID、認証方式（Builder ID / Identity Center / Social）、セッション状態、プロファイル情報

### 12. `kiro-cli settings`

`kiro-cli` の設定を管理。

```bash
kiro-cli settings [SUBCOMMAND] [OPTIONS] [KEY] [VALUE]
```

| 引数 | 短縮 | 説明 |
|------|------|------|
| `--delete` | `-d` | 設定を削除 |
| `--format` | `-f` | 出力形式 |
| `--global` | — | グローバル設定で設定・削除する（既定）（実機 3.10.0 の `settings --help`。公式 CLI commands の表に記載なし） |
| `--workspace` | — | ワークスペースの設定で設定・削除する（実機 3.10.0 の `settings --help`。公式 CLI commands の表に記載なし） |
| `KEY` | — | 設定キー（位置） |
| `VALUE` | — | 設定値（位置） |

**サブコマンド**:

| サブコマンド | 説明 |
|------------|------|
| `open` | デフォルトエディタで設定ファイルを開く |
| `list` | 設定済みの設定一覧 |
| `list --all` | 利用可能な全設定を説明付きで一覧 |

```bash
kiro-cli settings list                              # 全設定
kiro-cli settings list --all                        # 全利用可能設定
kiro-cli settings telemetry.enabled                 # 特定設定取得
kiro-cli settings telemetry.enabled true            # 設定変更
kiro-cli settings --delete chat.defaultModel        # 削除
kiro-cli settings open                              # ファイルを開く
kiro-cli settings list --format json-pretty         # JSON 出力
```

→ 詳細: [01. Settings リファレンス](01_settings.md)

### 13. `kiro-cli diagnostic`

診断テストを実行し、トラブルシューティング用システム情報レポートを生成。

```bash
kiro-cli diagnostic [OPTIONS]
```

| オプション | 短縮 | 説明 |
|---------|------|------|
| `--format` | `-f` | 出力形式: `plain`/`json`/`json-pretty`（既定: `plain`） |
| `--force` | — | 公式 CLI commands: 互換のために受け付けるだけで、効果はない（「Accepted for compatibility. Has no effect」）。実機 3.10.0 の `--help` の説明は「Force limited diagnostic output」 |
| `--verbose` | `-v` | ログ詳細度 |

`plain` 形式は TOML を出力します。**v3.11.1+**: API キーなどの認証情報の値は、`<redacted>` と表示されます（`kiro-cli issue` も同じ。公式 Changelog [v3.11.1](https://kiro.dev/changelog/cli/3-11-1/)）。

> **訂正**: 以前の本ページは「`--force` なしでは Kiro CLI アプリの起動が必要（先に `kiro-cli launch`）」と書いていました。実機 3.10.0 で `kiro-cli launch` は `error: unrecognized subcommand 'launch'` になり、公式 CLI commands にも `launch` はありません。3.0.0 でデスクトップアプリが廃止されてから古くなっていた記述のため削除しました。

**出力情報**（公式 CLI commands）: Kiro CLI のバージョン・ビルドハッシュ・ビルド日、システム情報（OS、チップ、コア数、メモリ）、環境（現在のディレクトリ、Kiro CLI のパス、インストール方法、`in-ssh`・`in-ci`・`in-wsl`・`in-codespaces` のフラグ。フラグは true のときだけ出る）、クラウドセッションの設定、Kiro CLI の環境変数と、`PATH`・`SHELL`・`TERM` などのシェル・表示の変数。パスの中のユーザー名は `USER` に置き換えられる

```bash
kiro-cli diagnostic
kiro-cli diagnostic --format json-pretty
kiro-cli diagnostic --force
```

### 14. `kiro-cli issue`

GitHub issue を作成（フィードバック・バグ報告用）。

```bash
kiro-cli issue [OPTIONS] [DESCRIPTION...]
```

| 引数 | 短縮 | 説明 |
|------|------|------|
| `--force` | `-f` | 強制作成 |
| `DESCRIPTION` | — | issue 説明（位置） |

```bash
kiro-cli issue
kiro-cli issue "Chat session fails to resume after restart"
```

**v3.11.1+**: `kiro-cli issue` も、API キーなどの認証情報の値の代わりに `<redacted>` を表示します（公式 Changelog [v3.11.1](https://kiro.dev/changelog/cli/3-11-1/)）。

### 15. `kiro-cli version`

バージョン情報と changelog を表示。

```bash
kiro-cli version [OPTIONS]
```

| 引数 | 説明 |
|------|------|
| `--changelog` | 現在バージョンの changelog |
| `--changelog=all` | 全バージョン changelog |
| `--changelog=x.x.x` | 特定バージョン changelog |

```bash
kiro-cli version
kiro-cli version --changelog
kiro-cli version --changelog=all
kiro-cli version --changelog=1.5.0
```

### 16. `kiro-cli mcp`

Model Context Protocol（MCP）サーバーを管理。

```bash
kiro-cli mcp [SUBCOMMAND] [OPTIONS]
```

#### `kiro-cli mcp add`

MCP サーバーを追加・置換。

| 引数 | 説明 |
|------|------|
| `--name` | サーバー名（必須） |
| `--command` | stdio サーバーの起動コマンド（stdio サーバーでは必須。`--url` とは同時に指定しない） |
| `--args` | 起動コマンドの引数。引数ごとに `--args` を繰り返すか、カンマ区切り（リテラルのカンマは `\,`）、または JSON 配列で渡す |
| `--url` | HTTP サーバーのエンドポイント（HTTP サーバーでは必須） |
| `--oauth-mode` | V3 のセッションが HTTP サーバーのアクセストークンを得る方法（v3.5.0+、`--url` が必須）。`browser`（既定）はブラウザでサーバーにサインインする。`enterprise` は `kiro-cli mcp idp setup` で設定した組織のサインインだけを使い、ブラウザを開かない。`auto` はサーバーが対応するときに組織のサインイン、そうでなければブラウザのサインインを使う（実機 3.10.0 の `mcp add --help`: 「The organization sign-in when the server supports it, otherwise a browser sign-in」）。`oauth.mode` として保存され、V2 のセッションは無視する |
| `--oauth-client-id` | 所有者が動的クライアント登録やクライアントメタデータドキュメントの代わりに Kiro へ発行した、認可サーバーでのクライアント ID（v3.5.0+、`--url` が必須）。`oauth.clientId` として保存される |
| `--scope` | スコープ: `workspace` または `global`。実機 3.10.0 の `mcp add --help` は `default` も候補に挙げ、「agent 名がないときだけ意味がある」と説明する。`default` の意味は `--help` に説明がなく**未確認** |
| `--env` | 環境変数: `key1=value1,key2=value2` |
| `--timeout` | 起動タイムアウト（ミリ秒） |
| `--disabled` | 無効の状態でサーバーを追加 |
| `--force` | 既存サーバーを上書き |
| `--agent` | 追加先のエージェント名。v3.13.0 で、MCP の設定の確認に失敗したとき、`kiro-cli mcp add` がサービスのエラーコードを示す（公式 Changelog [v3.13](https://kiro.dev/changelog/cli/3-13/)）。指定しないときは、グローバルの `mcp.json` に追加する。v2.33.1 で、`tools` リストに新しいサーバーを含まないエージェントにもそのサーバーを付与し、`chat.enableAutoAgentUpgrade` が on のとき V3 向けにエージェントファイルをアップグレードするようになった。公式 CLI commands（Page updated: December 8, 2026）の `mcp add` の表に掲載済みで（説明は「Add the server to the named agent's configuration. Without it, the server goes to the `mcp.json` selected by `--scope`」）、公式 [MCP configuration](https://kiro.dev/docs/mcp/configuration/#adding-servers-to-a-specific-agent) と実機 3.10.0 の `kiro-cli mcp add --help` でも確認した（以前は公式の表に未掲載だった） |

```bash
kiro-cli mcp add --name my-server --command "node server.js" --scope workspace

# 特定のエージェントに追加する（v2.33.1 で付与の動作が修正された）
kiro-cli mcp add --name git-server --agent rust-dev
```

```bash
# 組織の ID プロバイダーでサインインする HTTP サーバー（v3.5.0+）
kiro-cli mcp add --name docs --url https://mcp.example.com/mcp --oauth-mode enterprise --scope global
```

`--oauth-mode` と `--oauth-client-id` は `--url` が必須で、指定しないと引数エラーになる。組織の MCP レジストリがサーバーの OAuth を管理しているときは、どちらも `--oauth-mode and --oauth-client-id cannot be used here: your organization's MCP registry sets each server's OAuth.` で拒否される。保存されたかは、設定ファイルのサーバーの項目で確かめる（`cat ~/.kiro/settings/mcp.json` でサーバーに `"oauth": ` が出る）。公式 [CLI commands](https://kiro.dev/docs/reference/cli-commands/)（Page updated: December 8, 2026）と実機 3.10.0 の `kiro-cli mcp add --help` で確認。

#### `kiro-cli mcp remove`

MCP サーバーを削除。

| 引数 | 説明 |
|------|------|
| `--name` | サーバー名（必須） |
| `--scope` | スコープ: 公式 CLI commands は `workspace` または `global`。実機 3.10.0 の `mcp remove --help` は `default` も候補に挙げ、「エージェント名がないときだけ意味がある」と説明する（`default` の意味は `--help` に説明がなく**未確認**） |
| `--agent <AGENT>` | 削除元のエージェント（実機 3.10.0 の `mcp remove --help`。説明はなく、公式 CLI commands の表にもない） |

```bash
kiro-cli mcp remove --name my-server --scope workspace
```

#### `kiro-cli mcp list`

```bash
kiro-cli mcp list [SCOPE]
```

`SCOPE` の値は、実機 3.10.0 の `mcp list --help` では `default`・`workspace`・`global`（公式 CLI commands の例は `workspace`・`global`。`default` の意味は `--help` に説明がなく**未確認**）。

```bash
kiro-cli mcp list                  # 全スコープ
kiro-cli mcp list workspace
kiro-cli mcp list global
```

#### `kiro-cli mcp import`

設定ファイルからインポート。

| 引数 | 説明 |
|------|------|
| `--file` | 設定ファイル（必須） |
| `--force` | 既存サーバー上書き |
| `SCOPE` | スコープ: 公式 CLI commands は `workspace` または `global`。実機 3.10.0 の `mcp import --help` は `default` も候補に挙げる（`default` の意味は**未確認**） |

```bash
kiro-cli mcp import --file config.json workspace
```

#### `kiro-cli mcp status`

```bash
kiro-cli mcp status --name my-server
```

#### `kiro-cli mcp idp`（v3.5.0+）

V3 のセッションで、`oauth.mode` が `enterprise` または `auto` の HTTP MCP サーバーが使う、組織のサインインを設定・表示・削除する。設定は、ユーザーレベルの `~/.kiro/settings/mcp.json` の最上位の `identityProvider` ブロックに保存され、`setup` はワークスペースのファイルに書かない。

```bash
kiro-cli mcp idp setup --issuer <URL> --client-id <ID> [--name <NAME>] [--authorization-endpoint <URL>] [--token-endpoint <URL>] [--force]
kiro-cli mcp idp show
kiro-cli mcp idp remove
```

| `setup` の引数 | 説明 |
|---------------|------|
| `--issuer` | ID プロバイダーの issuer の URL（必須） |
| `--client-id` | 管理者が、そのプロバイダーで Kiro 用に登録したクライアント ID（必須） |
| `--name` | `/mcp` に表示する名前。既定は issuer のホスト |
| `--authorization-endpoint`・`--token-endpoint` | ディスカバリのメタデータを持たないプロバイダー向けのエンドポイント |
| `--force` | 異なる既存の `identityProvider` ブロックを置き換える |

URL は `https` で、`http` は `localhost`・`127.0.0.1`・`[::1]` のループバックだけが受け付けられる。`setup` は設定を保存するだけで、サインインも接続もしない。V3 のセッションで `/mcp` を開き、`Enter` でサインインする。`remove` のあと、`enterprise` モードのサーバーは再設定まで失敗する。公式 [CLI commands](https://kiro.dev/docs/reference/cli-commands/)・[MCP configuration](https://kiro.dev/docs/mcp/configuration/#organization-sign-in) と、実機 3.10.0 の `kiro-cli mcp idp --help`（`setup`・`show`・`remove`）で確認。

### 17. `kiro-cli crew`（v2.16.1+）

**Kiro Crew** を起動する、またはその CLI に引数を渡すサブコマンド。macOS/Linux は、Crew がないときにインストールを確認します（Windows は別途インストールが必要）。公式 CLI commands（Page updated: December 8, 2026）の一覧に掲載されています。

```bash
kiro-cli crew [--yes] [CREW_ARGUMENTS]...
```

| 引数 | 短縮 | 説明 |
|------|------|------|
| `--yes` | `-y` | インストール確認プロンプトをスキップ。Kiro CLI がこのフラグを受け取る（実機 3.10.0 の `--help` によれば、最初の後続の引数より前でだけ有効で、Kiro Crew に `--yes` をそのまま渡すには `--` を使う） |
| `CREW_ARGUMENTS` | — | `crew` 以降のそれ以外の引数は、`--` の区切りなしで Kiro Crew へ転送される |

```bash
# Crew のゲートウェイを起動する
kiro-cli crew gateway

# 必要ならプロンプトなしでインストールし、ゲートウェイを起動する
kiro-cli crew --yes gateway

# Crew のオプションをそのまま渡す
kiro-cli crew --version
```

出典: 公式 CLI commands の `kiro-cli crew`。

> **注**: `Kiro Crew` は Kiro CLI の姉妹製品であり、本サイトの対象範囲外です。ここでは `kiro-cli crew` サブコマンド自体の起動方法のみを扱います。

### 18. `kiro-cli voice-serve`（v2.18.0+）

ローカルマシンで音声サーバーを起動するサブコマンド。マイクを持たないクラウドデスクトップから、SSH リバーストンネル経由でこのマシンのマイクを利用する用途で使う。

> ⚠ **実機 3.8.0・3.10.0（Linux）では認識されません**: `kiro-cli voice-serve --help` は「error: unrecognized subcommand 'voice-serve'」で終わります。公式 [Voice mode](https://kiro.dev/docs/cli/voice/) は現行のコマンドとして記載しています。原因（ビルドの違いか、削除か）は未確認です（→ 冒頭の注記）。

```bash
kiro-cli voice-serve [OPTIONS]
```

```bash
kiro-cli voice-serve
```

→ 詳細: [37. Voice Mode](../01_features/37_VoiceMode.md#リモート音声サーバークラウドデスクトップ向け)

### 19. `kiro-cli voice-cloud-setup`（v2.18.0+）

クラウドデスクトップ側から、ローカルマシンで起動した音声サーバーへの接続をワンステップで設定するサブコマンド。

> ⚠ **実機 3.8.0・3.10.0（Linux）では認識されません**: `kiro-cli voice-cloud-setup --help` は「error: unrecognized subcommand 'voice-cloud-setup'」で終わります。公式 Voice mode は現行のコマンドとして記載しています。原因は未確認です（→ 冒頭の注記）。

```bash
kiro-cli voice-cloud-setup <hostname> [OPTIONS]
```

| 引数 | 短縮 | 説明 |
|------|------|------|
| `<hostname>` | — | 接続先ホスト名（位置引数、必須） |
| `--port` | — | SSH リバーストンネルのポート番号 |
| `--remote-bin` | — | リモート側の `kiro-cli` バイナリパス |
| `-i <identity_file>` | — | SSH 認証に使う identity file（秘密鍵） |

```bash
kiro-cli voice-cloud-setup my-cloud-desktop.example.com
kiro-cli voice-cloud-setup my-cloud-desktop.example.com --port 8765 -i ~/.ssh/id_ed25519
```

→ 詳細: [37. Voice Mode](../01_features/37_VoiceMode.md#リモート音声サーバークラウドデスクトップ向け)

---

### 20. `kiro-cli powers`（v2.25.0+）

チャットを起動せずに Powers をインストール・アンインストールするサブコマンド（公式 [Install powers](https://kiro.dev/docs/powers/installation/)）。

```bash
kiro-cli powers install <name|path>
kiro-cli powers uninstall <name>
```

| サブコマンド | 説明（実機 2.27.1 の `kiro-cli powers --help`） |
|------------|------|
| `install` | 名前またはローカルパスで Power をインストール |
| `uninstall` | 名前で Power をアンインストール |

引数が既存のディレクトリならそこからインストールし、そうでなければ Powers カタログで完全一致する名前を探します。ローカルの Power のディレクトリには `plugin.json` または `POWER.md` が必要です。ローカルのレジストリを更新して終了し、次のセッションから更新後の Powers が読み込まれます。チャット内では V3 のローカルセッションで `/powers install`・`/powers uninstall` を使います（クラウドセッションでは使えません）。

→ 詳細: [44. v2.25 新機能](../01_features/44_v225NewFeatures.md)

---

### 21. `kiro-cli profile`

IAM Identity Center のユーザーに紐付くプロファイルを表示するサブコマンド。実機 3.10.0 の `kiro-cli --help` の説明は「Show the profile associated with this idc user」です。**公式 CLI commands の一覧には記載がなく、公式未掲載・実機で確認**です。公式 [Sign-in controls](https://kiro.dev/docs/enterprise/governance/sign-in/)（Page updated: November 26, 2026）は、3.6.2 以降の `kiro-cli profile` が External IdP のサインインも使うこと、プロファイルの管理者がデバイスフローを無効にしたとき、`kiro-cli login` と `kiro-cli profile` がデバイスフローのサインイン中にそのプロファイルを隠すことを書いています。`profile` コマンド自体の導入版は確認できません。

```bash
kiro-cli profile
```

> 実機 3.10.0 で `kiro-cli profile` を端末なしで実行すると「error: IO error: not a terminal」で終了します（端末が必要）。

### 22. `kiro-cli kmux`（v3.12.0+。v3.14.0 でサブコマンドを追加）

ローカルの Kiro CLI のセッションを、保存したプロジェクトの中のタブと分割ペインに整理して動かすサブコマンド（公式 Changelog [v3.12](https://kiro.dev/changelog/cli/3-12/)。公式 [kmux](https://kiro.dev/docs/cli/kmux/)）。**公式 CLI commands の一覧には掲載を確認していません**（v3.11.0〜v3.13.0 の反映では公式 CLI commands を再取得していません）。実機 3.13.0 の `kiro-cli --help` の一覧には出ませんが、`kiro-cli kmux --help` は次を示します。

```bash
kiro-cli kmux [OPTIONS]
```

| オプション | 説明（実機 3.13.0 の `kmux --help`） |
|---------|------|
| `--resume` | すべてのディレクトリを通じて、最後に使ったプロジェクトを開き直す |
| `--resume-id <PROJECT_ID>` | このプロジェクト ID を、すべてのディレクトリを通じて開き直す |
| `--resume-picker`（別名 `--list`） | プロジェクトを作らずに、全画面のピッカーで選ぶ |
| `--agent <AGENT>` | このプロジェクトの新しいセッションを、指定したエージェントで始める |
| `-a, --trust-all-tools` | プロジェクトのすべてのセッションを、ツールを実行する前に確認せずに動かす（kmux の設定の Trust all tools と同じ） |

**v3.14.0** で、macOS と Linux で kmux のレイアウトを Kiro に頼めるようになり、同じ変更を `kiro-cli kmux` の `layout`・`show`・`tab new` などのコマンドで行えます（公式 Changelog [v3.14](https://kiro.dev/changelog/cli/3-14/)。公式 [kmux](https://kiro.dev/docs/cli/kmux/#ask-kiro-to-arrange-tabs-and-panes)）。これらのサブコマンドの引数と全一覧は、公式 Changelog に書かれておらず、実機 3.14.0 の `--help` も確認していないため**未確認**です。上の表は実機 3.13.0 の `kmux --help` です。

説明文は「Open a KMUX Project. Requires the KMUX feature to be enabled」です。有効化の方法は公式に記載がなく**未確認**です。チャットから `Ctrl+Q` を 2 回押しても kmux を開けます。→ [59. v3.11〜v3.13 新機能](../01_features/59_v313NewFeatures.md#kmux--複数のセッションを並べて動かすv3120v3121v3130)、[60. v3.14 新機能](../01_features/60_v314NewFeatures.md#kmux--レイアウトを-kiro-に頼むv3140)

---

## セッション管理

**出典**: [Session management](https://kiro.dev/docs/reference/cli-commands/#session-management)

Kiro CLI は会話のすべてのターンを自動保存。任意のセッションを再開可能。

### コマンドラインから

```bash
# 直近のセッションを再開
kiro-cli chat --resume

# セッションピッカー
kiro-cli chat --resume-picker

# 当該ディレクトリのセッション一覧
kiro-cli chat --list-sessions

# 保存済みセッションを ID で削除
kiro-cli chat --delete-session <SESSION_ID>
```

### チャットセッション内で

`/chat` コマンドを使用：

```bash
/chat new                            # 新規開始（現セッションは自動保存）
/chat new <PROMPT>                   # 初期プロンプト付き新規
/chat resume                         # セッション選択
/chat save <FILE_PATH>.zip           # V3: 現在のセッションを zip アーカイブに保存
/chat load <FILE_PATH>.zip           # V3: セッションのアーカイブを読込
```

V3 では `/chat save` が zip のセッションアーカイブを書き、`/chat load` がそのアーカイブを読みます。CLI 2.x は JSON のセッションファイルを使い、省略した `.json` 拡張子を補えます（公式 CLI commands の Session management）。

### カスタムセッションストレージ

任意の場所（VCS、クラウド、DB 等）にセッションを保存可能：

```bash
/chat save-via-script <SCRIPT_PATH>  # stdin で JSON 受信
/chat load-via-script <SCRIPT_PATH>  # stdout に JSON 出力
```

**ヒント**:
- セッション ID は UUID
- セッションはディレクトリ単位で保存（プロジェクトごとに分離）
- 最近更新されたセッションが上に表示

---

## ログファイル

**出典**: [Log files](https://kiro.dev/docs/reference/cli-commands/#log-files)

トラブルシューティング用にログを保持：

| OS | 場所 |
|----|------|
| macOS | `$TMPDIR/kiro-log/` |
| Linux | `$XDG_RUNTIME_DIR` または `/tmp/kiro-log/` |

### 環境変数

| 変数 | 値 | 説明 |
|------|---|------|
| `KIRO_HOME` | path | `~/.kiro` ディレクトリ（agents/prompts/skills/steering/settings/sessions）の上書き。絶対パスで指定する。[V3] はグローバル設定・サインイン・セッション・エージェントの状態もここに保存する（v2.31.0+）。ルート・ホームディレクトリ・その親ディレクトリ・相対パスは `~/.kiro` にフォールバック（公式 [Settings](https://kiro.dev/docs/reference/settings/#environment-variables)） |
| `KIRO_RUNTIME_DIR` | 絶対パス | 同梱ランタイムをホームディレクトリではなくこのディレクトリへ展開（v2.37.0+）。相対パスの値は無視される（公式 CLI commands の Log files の表） |
| `KIRO_LOG_LEVEL` | `error`/`warn`/`info`/`debug`/`trace` | ログ詳細度（既定: `error`） |
| `KIRO_LOG_NO_COLOR` | `1`/`true`/`yes` | カラーログ無効化（v1.26.0+） |

### ログレベル

| レベル | 内容 |
|------|------|
| `error` | エラーのみ（既定） |
| `warn` | 警告とエラー |
| `info` | 情報、警告、エラー |
| `debug` | デバッグ情報以上 |
| `trace` | 詳細トレースを含む全メッセージ |

```bash
# debug ログ有効化
export KIRO_LOG_LEVEL=debug
kiro-cli chat

# カラー出力無効化（CI/CD 用、v1.26.0+）
export KIRO_LOG_NO_COLOR=1
kiro-cli chat

# fish shell
set -x KIRO_LOG_LEVEL debug
set -x KIRO_LOG_NO_COLOR 1
```

> **⚠️警告**: ログファイルにはファイルパス、コードスニペット、コマンド出力等の機密情報が含まれる可能性があります。共有時は注意してください。

---

## 環境変数

設定や挙動を制御する Kiro CLI 関連環境変数：

| 変数 | 説明 |
|------|------|
| `KIRO_HOME` | `~/.kiro` ディレクトリの上書き先（絶対パス。v2.31.0 以降、V3 は設定・サインイン・セッション・エージェントの状態もここに保存） |
| `KIRO_LOG_LEVEL` | ログレベル: `error`/`warn`/`info`/`debug`/`trace` |
| `KIRO_LOG_NO_COLOR` | `1`/`true`/`yes` でカラーログ無効化（v1.26.0+） |
| `KIRO_API_KEY` | Headless Mode 用 API キー（v2.0.0+、[16. v2 Major Update](../01_features/16_v2MajorUpdate.md) 参照） |
| `KIRO_ACP_RECORD_PATH` | TUI ACP 通信を記録する JSONL ファイルパス |
| `KIRO_CLI_TOOL_SEARCH_MATCHING_THRESHOLD` | V2 の Tool Search キーワード結果の最低スコア（既定: 1.5） |
| `NO_COLOR` | TUI のすべてのカラー出力を無効化 |
| `KIRO_CHAT_UI` | UI の選択。Classic を選んでいる場合、ターミナル UI へ戻すには unset する（v2.26.0 の Classic 非推奨通知が要因として示す。公式 [Terminal UI](https://kiro.dev/docs/cli/terminal-ui/#using-the-classic-interface)） ⚠ 3.0.0 以降は、Classic を選ぶ値を設定した起動に V3 が提案される（Classic は動かない。→ [55](../01_features/55_v30NewFeatures.md)） |
| `KIRO_SKIP_BINARY_PINNING` | `1` でバイナリの固定を省略（v2.22.0+。インストールしたバイナリが固定のパスに残る環境向け。インストーラーがセッション中にバイナリを置き換え・削除しうる場合は使わない） |
| `KIRO_HEADLESS_WORKFLOW_TIMEOUT_SECS` | [V3] `--no-interactive` 実行が、実行中の Workflows の完了を待つ秒数。既定 21600（6 時間）。無効な値・ゼロ・上限を超える値は既定値にフォールバック（v2.27.1+。公式 [Headless mode](https://kiro.dev/docs/cli/headless/)） |
| `KIRO_SCREEN_READER` | `auto`・`on`・`off` で、起動 1 回だけ `chat.screenReader` を上書き（v2.30.0+。公式 [Settings](https://kiro.dev/docs/reference/settings/#environment-variables)） |
| `KIRO_NO_PROGRAM_STATUS` | `1` で、対話型の端末への OSC 7501 によるプログラム状態の報告を無効化（v2.32.0+）。公式 [Terminal UI](https://kiro.dev/docs/cli/terminal-ui/#program-status-for-supporting-terminals) にのみ記載があり、公式 CLI commands・Settings にはない |
| `KIRO_RUNTIME_DIR` | 絶対パス。Kiro の同梱ランタイムを、ホームディレクトリではなくこのディレクトリへ展開する（v2.37.0+）。相対パスの値は無視される。公式 [CLI commands の環境変数](https://kiro.dev/docs/reference/cli-commands/)（Page updated: December 8, 2026）に掲載。→ [54. v2.35〜v2.37 新機能](../01_features/54_v237NewFeatures.md) |
| `HTTP_PROXY` / `HTTPS_PROXY` / `NO_PROXY` | プロキシ設定（[03_official-installation](../03_deployment/03_official-installation.md) 参照）。v3.14.0 以降、`HTTP_PROXY` または `HTTPS_PROXY` が設定されているとき、テレメトリはそれを通して送られる（公式 Changelog [v3.14](https://kiro.dev/changelog/cli/3-14/)） |
| `KIRO_CLI_CLIENT_APPLICATION` | 自分のツールを識別させる名前。設定すると、`kiro-cli chat` のリクエストがその名前を運ぶ（v3.14.0+。公式 Changelog [v3.14](https://kiro.dev/changelog/cli/3-14/) の Fixes。公式 CLI commands の環境変数の表にあるかは、再取得していないため未確認） |

---

## 関連リンク

### リファレンス（本ディレクトリ）

- [01. Settings](01_settings.md)
- [02. Slash Commands](02_slash-commands.md)
- [04. Built-in Tools](04_built-in-tools.md)

### 機能文書

- [12. RemoteAuth](../01_features/12_RemoteAuth.md) — `kiro-cli login` のリモート認証
- [13. ACP](../01_features/13_ACP.md) — `kiro-cli acp`（本ファイル対象外）
- [15. ExitCodes](../01_features/15_ExitCodes.md) — `--require-mcp-startup` 関連
- [16. v2 Major Update](../01_features/16_v2MajorUpdate.md) — `KIRO_API_KEY`、Headless Mode
- [25. AutoComplete](../01_features/25_AutoComplete.md) — `kiro-cli inline` コマンド
- [36. Cloud Sessions](../01_features/36_CloudSessions.md) 🆕 — `chat --cloud`・`--repo`・`--resume-id`（クラウド）
- [37. Voice Mode](../01_features/37_VoiceMode.md) — `kiro-cli voice-serve`・`kiro-cli voice-cloud-setup`
- [44. v2.25 新機能](../01_features/44_v225NewFeatures.md) 🆕 — `kiro-cli powers install`・`uninstall`

### デプロイ

- [03. Official Installation](../03_deployment/03_official-installation.md) — インストール手順、プロキシ設定

### 公式情報源

- [CLI commands - Kiro CLI Documentation](https://kiro.dev/docs/reference/cli-commands/)（Page updated: December 8, 2026）
- [Install powers](https://kiro.dev/docs/powers/installation/) — `kiro-cli powers`
- [ACP](https://kiro.dev/docs/cli/acp/) — `kiro-cli acp` の詳細

---

**Page updated**: 2026-12-30（v3.14.0 対応: `kmux` に `layout`・`show`・`tab new` を追記（引数は未確認）、`chat` の `--no-interactive`（クレジットと経過時間）と `--repo`（ソースプロバイダー未接続の案内）、環境変数 `KIRO_CLI_CLIENT_APPLICATION`・プロキシのテレメトリを追記。公式 CLI commands は再取得していない）
**2026-12-22 の更新**: v3.11.0〜v3.13.0 対応: `chat` に `--workspace-trust`（v3.11.0）と `--effort` の v3.13.0 の修正、`login` の `--use-device-flow`・`--identity-provider` の組織の ID プロバイダー対応、`diagnostic`・`issue` の認証情報の伏せ字化（v3.11.1）、`mcp add` のエラーコード（v3.13.0）を追記し、`kiro-cli kmux`（v3.12.0）を 22 番として追加（実機 3.13.0 の `--help`）。公式 CLI commands は再取得していない）
**前回更新**: 2026-12-10（v3.8.1〜v3.10.0 対応: 全節を公式 CLI commands（Page updated: December 8, 2026）と、フラグを実機 3.10.0 の `--help` と照合。`acp` の `--workspace-trust`（v3.9.0）、`chat` の `INPUT` の MCP サーバーの待ち（v3.10.0）を追記。公式の表にない既存の漏れとして、実機 3.10.0 の `--help` を出典に、`chat` の `-f, --format`・`--output-format`、グローバル引数の `-r, --resume`・`--resume-id`・`--resume-picker`（別名 `--list`）・`--cloud`・`--repo`、`--help-all` の実機の挙動、`mcp remove` の引数、`mcp list`・`mcp import` の SCOPE の `default`、`agent migrate --force` を追加。`diagnostic` の `kiro-cli launch` の記述（実機 3.10.0 で `unrecognized subcommand`）と `--force` の説明、`chat --trust-workspace` と `crew` の公式掲載の扱い、`login` のローカルの挙動と v3.2.1 のデバイスフロー、`integrations` の構文、チャット内の `/chat save`・`/chat load` の形式、`issue` の例を公式に合わせて訂正。`--sandbox` を「構文として受け付ける（動作は未実行）」に更新。再確認した記述の「実機 3.8.0」を「実機 3.10.0」に更新）
**前々回更新**: 2026-12-01（v3.4.0〜v3.8.0 対応: 公式 CLI commands（公式更新日 2026-11-18）と実機 3.8.0 の `--help` に照らし、`mcp add` の `--url`・`--args`・`--disabled`・`--oauth-mode`・`--oauth-client-id`、`kiro-cli mcp idp`、`chat` の `--mode`・`--all-cwds`・`--session-source`・`--tui`・`--legacy-ui`（別名 `--classic`）、ヘッドレスとクラウドの `--agent kiro_default`／`kiro_planner`・`--trust-tools=web_search`・`--cloud --resume`・VPC の stderr 行、`settings` の `--global`／`--workspace`、`acp` の `--login`、`profile`、グローバル引数の `--v3`／`--v2` を追加。`update` を `--check`／`--force` に直し（`--non-interactive`・`--relaunch-dashboard` は実機 3.8.0 にない）、`agent validate` を `--path` に直し、`serve` が実機 3.8.0 で削除済み、`voice-serve`・`voice-cloud-setup` が実機 3.8.0 で認識されないことを併記。環境変数 `KIRO_AUTH_PORTAL_URL` は 01_settings.md に追加）
**3 回前の更新**: 2026-11-17（v3.0.0 対応: `translate`・`doctor`・`theme`・`inline`・`dashboard`・`autocomplete` の廃止、`--v3`・`--agent-engine` の説明を 3.0.0 の既定に更新、`KIRO_CHAT_UI`。公式 CLI commands（公式更新日 2026-11-12）の現行の一覧と実機 3.3.0 の `kiro-cli --help` を照合し、公式に記載のない `kiro-cli serve` を注記）
**4 回前の更新**: 2026-11-03（v2.37.0 対応: 環境変数 `KIRO_RUNTIME_DIR` を追加、`agent upgrade` に v2.36.0 の権限の警告を追記。公式 CLI commands（更新日 2026-11-02）の全フラグと環境変数の名前を本ページと突き合わせ、本ページにないのは `kiro-cli update` の `--check`・`--force`・`--rollout` のみ。公式は `--relaunch-dashboard` の既定を false と書くが、本ページは true と記載しており、食い違いが残る。いずれも今回の版の範囲外の既存の差で、実機での確認と合わせて別途対応する）
**5 回前の更新**: 2026-10-25（v2.34.0 対応: `chat` の `--trust-workspace`（V3）を追加。`mcp add` の `--agent`（v2.33.1 の修正）を追加）
**6 回前の更新**: 2026-10-21（v2.28.0〜v2.33.0 対応: `agent upgrade <dir>`（v2.29.0。公式 CLI commands 未掲載のため公式 Upgrading agent configs と実機 2.33.0 を出典と明記）、`chat` の `--sandbox`（v2.31.0）と `--cloud`／`--repo` の V3 非対話実行（v2.32.0）、`KIRO_HOME` の V3 全体への拡張（v2.31.0）、環境変数 `KIRO_SCREEN_READER`・`KIRO_NO_PROGRAM_STATUS` を追加。`--agent` の exit 4 と `KIRO_HEADLESS_WORKFLOW_TIMEOUT_SECS` の出典を公式 Exit codes・Headless mode に更新。公式 CLI commands の `chat` 引数表・`agent` のサブコマンド表と照合した）
**7 回前の更新**: 2026-10-04（v2.22.0〜v2.27.1対応: `kiro-cli powers`（v2.25.0）を追加、`chat` の `--effort`・`--model` を表に追加、`--require-mcp-startup`（v2.22.0）・`--cloud`（v2.23.0／v2.24.1）・`--resume`（v2.27.0）・`--agent`（v2.27.1、CLI 内蔵 changelog のみ）の変更を反映、環境変数 `KIRO_CHAT_UI`・`KIRO_SKIP_BINARY_PINNING`・`KIRO_HEADLESS_WORKFLOW_TIMEOUT_SECS` を追加）  。2026-09-13（v2.21.x対応: `chat --sessions`（v2.21.0、V3/KAS 限定のセッションダッシュボード直接起動）・`--v2`（v2.21.4、単一実行のハーネス選択）を追加、既存の `--v3`／`--agent-engine` を表に明記。公式が言及する `chat.agentEngine` は実機 2.21.4 に存在しないため設定キーとしては記載しない。前回 2026-08-16（v2.16.1〜v2.18.1対応: 新規サブコマンド `kiro-cli crew`（v2.16.1）・`kiro-cli voice-serve`／`kiro-cli voice-cloud-setup`（いずれもv2.18.0）を追加、`chat --cloud`／`--repo`（v2.17.0、Cloud Sessions）を追加、`--resume-id` の説明をクラウドセッション対応に拡張）。本サイト初版 2026-05-24）  
**公式ページ最終更新**: 2026-12-08（コマンド・フラグ・環境変数の名前の一覧と、全節の説明文を December 8, 2026 版と照合）
