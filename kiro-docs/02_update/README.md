# Kiro CLI アップデート情報

## 📢 概要

このディレクトリでは、Kiro CLI（旧Amazon Q Developer CLI）のアップデート情報とバージョン履歴を管理しています。Amazon Q Developer CLIからKiro CLIへの移行に伴う変更点や新機能について詳細に記録しています。

## 🔍 バージョン履歴確認コマンド

Kiro CLIの全バージョンアップ履歴を確認するには、以下のコマンドを実行してください：

```bash
kiro-cli version --changelog=all
```

このコマンドで確認できるのは、実機が内蔵 changelog として保持している直近の版だけです（3.10.0 の実機では 3.9.0 と 3.10.0 の 2 版）。それより前の版は[公式 Changelog](https://kiro.dev/changelog/cli/) を参照してください。

## 📋 ドキュメント一覧

### [01_changelog.md](01_changelog.md)
- **内容**: Kiro CLIの包括的な変更履歴
- **対象バージョン**: v1.20.0（Kiro CLI初回リリース）〜 v3.14.0（本サイト反映済。v3.0.0 で V3 が対話型の既定。v3.10.1〜v3.10.3 は未反映）
- **更新頻度**: 新バージョンリリース時
- **情報源**: 公式changelog、Zenn記事、`kiro-cli version --changelog=all`

## 🔄 主要なアップデート

| バージョン | リリース日 | 主要機能 | 概要 |
|-----------|-----------|----------|------|
| **v3.14.0** | 2026-12-22 | kmux のレイアウトを Kiro に頼む・セッション間のメッセージの承認 | kmux のタブとペインを Kiro に頼むか `kiro-cli kmux` のコマンドで並べ替える、セッション間のメッセージの確認、Windows の kmux の条件（`KMUX off:`）、kmux のキーボード・マウスの操作、端末 UI の起動の高速化、`christmas` テーマ、ヘッドレスのクレジットと経過時間、MCP・サンドボックス・`/model`・Windows などの修正 |
| **v3.13.0** | 2026-12-18 | Approve for me の確認条件・fullscreen の SSH／tmux 対応 | Approve for me が 1 回のブロックで確認を求める（回数を変更可）、fullscreen の差分の再描画、Kiro からのお知らせ、`oauth.resource`（Microsoft Entra ID）、`welcome.tips`、macOS・Windows のサンドボックスの強化、MCP・ACP・V2 の修正 |
| **v3.12.1** | 2026-12-17 | kmux の文言のパッチ | kmux のメッセージ・`/kmux` の説明・セッションのサイドバー・`/settings` の文言（公式 v3.12 のページの Patches 節の 1 項目） |
| **v3.12.0** | 2026-12-17 | kmux・テーマ | `kiro-cli kmux`（`Ctrl+Q` 2 回）、`/theme` とテーマファイル、端末のタイトルにセッション名、MCP の `requestTimeout`・`oauthScopes`・スキルの付属ファイル・Power の入力、`SessionStart`／`SessionEnd` Hook のセッションの種類、ワークフローの `include` |
| **v3.11.1** | 2026-12-16 | MCP App のビュー | `Alt+O` でブラウザに開く MCP App のビュー、Post Tool Use Hook の `systemMessage` のチャット表示、`kiro-cli diagnostic`・`kiro-cli issue` の認証情報の伏せ字化、`database is locked`・Linux の CPU 負荷の修正 |
| **v3.11.0** | 2026-12-15 | 組織経由のデバイスサインイン・信頼しないヘッドレス実行 | `kiro-cli login --use-device-flow` の組織の ID プロバイダー対応、`--workspace-trust=untrusted`、ACP クライアントへのサンドボックスの適用、トランスクリプト・入力・クリップボード・Windows のシェルの修正 |
| **v3.10.0** | 2026-12-08 | `!` のライブターミナルカード・`chat.mouseCapture` | fullscreen の `!` コマンドの対話型のプログラム（`Ctrl+\`）、ダブルクリック／トリプルクリックのコピー、シェルの変数の権限ルール、MCP サーバーごとのサインイン、アップグレードしたエージェントのファイルパス規則、V2 の `use_aws` の制限 |
| **v3.9.0** | 2026-12-07 | バックグラウンドジョブ・Power の Hook | `Ctrl+B`・Jobs monitor・Auto background、Agent Plugins 1.1 の `hooks.json`、`/model` のピッカーの再設計、Spec mode のサブエージェントの削減、compaction の Hook の `matcher`、ACP の `--workspace-trust`、`oauth.issuer` |
| **v3.8.2** | 2026-12-03 | バグ修正と安定性の改善 | 公式 v3.8.1 のページの Patches 節の 1 項目 |
| **v3.8.1** | 2026-12-01 | Kiro reviewer (Preview)（`/review`） | V2 の AWS 呼び出しの承認、`kiro-cli acp` の V3 セッションの保存済みの設定、tmux でのコピーと入力の遅れ、`/sessions` の検索、`--no-interactive` の MCP の接続待ち |
| **v3.8.0** | 2026-11-30 | `/memories` の端末間の同期・取り込み・書き出し | 公式の名前付きページ Memory Across Devices。**Sync memories across your account**、Use and create new memories／Use but don't create／Off の 3 つの選択肢（3.5.0 のアクセスレベルを置き換え）、一覧の同期の状態（`synced` など） |
| **v3.7.1** | 2026-11-27 | `.agents/skills` からのスキルの読み込み | ホームと各ワークスペースの `.agents/skills`（`.kiro/skills` が優先）、不正な YAML のフロントマターのスキル、Power の範囲外のリンクの読み飛ばし |
| **v3.7.0** | 2026-11-27 | `UserPromptSubmit` Hook でプロンプトを拒否・MCP サーバーのスキル・`/sandbox` の `fsMode` | 終了コード 2 または `{"decision":"block"}` でプロンプトを送らない、`mcp/<server>::<skill>` のハンドル、組織のサンドボックス設定、OSC 7577 による再開 |
| **v3.6.2** | 2026-11-25 | 権限のプロンプトから Approve for me を有効化 | V3 のヘッドレスの `--agent kiro_default`・`kiro_planner`、`lean` でのツール呼び出しの理由、`Ctrl+O` |
| **v3.6.1** | 2026-11-25 | MCP のサインインの修正 | リダイレクトのパスが `/oauth/callback` だけの ID プロバイダーでサインインできる |
| **v3.6.0** | 2026-11-23 | `SubagentStop` Hook・`/compact <指示>`・`/recap` | Hook の長い出力の全文保存、Notifications の設定、`cli_v2.enabled`、全ユーザー向けの Windows インストーラー |
| **v3.5.0** | 2026-11-17 | クラウドセッションの VPC 接続・MCP の組織サインイン・`auth.portalUrl` | `kiro-cli mcp idp`、`--oauth-mode`・`--oauth-client-id`、`stream-json` の `errorType` |
| **v3.4.0** | 2026-11-16 | `updatedInput`・`PermissionRequest` Hook | ツール呼び出しの入力の書き換え、権限のプロンプトへの答え、`/memories` の 4 つの選択、クラウドセッションの再開と一覧 |
| **v3.3.0** | 2026-11-12 | `/copy N`・`/copy last N`・自動 compaction の閾値・アップグレード時の許可ルールの縮小 | `/copy N`（N 番目に新しい回答）と `/copy last N`（直近 N 件のメッセージ）、`/settings` の **Compaction** と `compaction.autoCompactionThreshold`、サブエージェントのタスクの表示、🔒 V2 エージェントのアップグレードで正規表現の許可ルールを広い glob にせず `unconvertible-pattern` で削除 |
| **v3.2.1** | 2026-11-11 | Output details・サインインの修正 | `/settings` の **Output details**（`collapsed`・`lean`・`default`・`full`）、ツール呼び出しの見た目の統一、グラフィカルなセッションのない Linux でのデバイスフローのサインイン、`/model fallback` の修正 |
| **v3.2.0** | 2026-11-10 | Mermaid 図の全画面ビューア・クライアント登録なしの MCP サインイン | `/diagram`・`Ctrl+]`（`chat.keybindings.viewDiagram`）、CIMD による MCP サインイン、ワークフローのループの上限でのあと 1 回／完了の選択、autonomous モードでのワークフローの案内 |
| **v3.1.0** | 2026-11-05 | `PreCompact`・`PostCompact` Hook・セッションのクレジット表示・`KIRO_DEFAULT_SETTINGS` | compaction の前後の Hook、`/usage` と Session credits、環境の既定設定、Session recap（`chat.enableSessionRecap`）、サブエージェントによる親の Memory の読み取り、通知の 1 行化 |
| **v3.0.0** | 2026-11-03 | ⚠ V3 が対話型の既定・Classic／デスクトップアプリ／オートコンプリートの廃止 | V3 が既定のハーネス（ヘッドレスは `--trust-all-tools` のとき、ACP は新しいクライアントが V3）、初回起動の選択プロンプト、Classic の起動への **Continue with V3**、単一の `kiro-cli` バイナリ、`autocomplete`・`inline`・`translate`・`theme`・`dashboard` の廃止、`doctor` の案内 |
| **v2.37.1** | 2026-10-31 | 起動時の通知・fullscreen のボタン・V3 のサインイン維持 | 起動時の通知・welcome 行・What's new の見た目、`/fullscreen` の最下部ボタンのホバー、[V3] 出力上限での打ち切りの案内、アイドル時の CPU 使用の低下、[V3] 更新後もサインインが維持される（項目5件） |
| **v2.37.0** | 2026-10-30 | ⚠ [V3] V2 エージェントの起動時の自動アップグレードが既定で有効・ACP のサインイン・`KIRO_RUNTIME_DIR` | [V3] `chat.enableAutoAgentUpgrade` 未設定でも V3 の起動時に V2 エージェントをアップグレード（`.json.bak` を作成）、`kiro-cli acp` のターミナルでのサインイン（**Log in to Kiro**）、Mermaid のノードの形状と入れ子の subgraph、`KIRO_RUNTIME_DIR`、V2 エージェントの `kiro-cli agent upgrade` の案内、`stopping (exit 4)`（公式の項目14件） |
| **v2.36.0** | 2026-10-29 | [V3] Approve for me・サブコマンド単位の承認ルール・`acp.agentEngine` | [V3] `/permissions` の Policies で **approve for me**、`git stash *` のサブコマンド階層、`kiro-cli agent upgrade` の権限の警告、`acp.agentEngine`、Mermaid の `title:` と注記、V2 の git 環境変数で設定を変える shell コマンドは先に承認（項目12件） |
| **v2.35.2** | 2026-10-28 | パッチ | autocomplete のデスクトップアプリの廃止の段階的展開（macOS） |
| **v2.35.1** | 2026-10-28 | パッチ | 性能の改善 |
| **v2.35.0** | 2026-10-27 | root／Administrator 起動の警告・[V3] 組織の MCP と Web ツールの設定への追従 | `app.warnOnElevatedPrivileges`、[V3] 組織の MCP と `web_search`・`web_fetch` の設定に従う、fullscreen で長い回答の上端のプロンプト行から戻る、[V3] `/mcp` がレジストリの隠したサーバーを表示、V2・V3 のモデルフォールバックの修正ほか（項目15件） |
| **v2.34.2** | 2026-10-26 | パッチ | 対象となるすべてのユーザーに、対話型 V2 チャットの開始時に V3 の案内を表示 |
| **v2.34.1** | 2026-10-26 | パッチ | 空行を含む待ち行列のメッセージを 1 件の保留メッセージとして数える |
| **v2.34.0** | 2026-10-23 | [V3] MCP elicitation・Workflow の起動方針と計画の修正・Memory の削除・`/model edit` | [V3] MCP ツールがフォームやリンクで入力を求める、`/settings` の **Workflow use**（Only when asked／Only for large tasks／As much as possible）、[V3] Workflow の計画承認に変更案を入力、[V3] `/memories` で `Ctrl+D` による削除、`/model edit`（V2／V3 の適用範囲は未確認）、[V3] `--trust-workspace`、🔒 [V3] HTTP のリモート MCP サーバーは同一オリジンのリダイレクトだけに従う、修正17件 |
| **v2.33.1** | 2026-10-21 | ⚠ [V3] Workflows は依頼したときだけ開始 | [V3] Workflows を有効にしても自動では始まらない、`kiro-cli mcp add --agent` が `tools` に含まれないエージェントにも付与、スクリーンリーダー使用時の `/tools`、V2 から V3 へのセッション再開、V3 のサブエージェント・MCP・画像の修正ほか（修正15件） |
| **v2.33.0** | 2026-10-20 | [V3] ワークスペースの信頼確認・Workflow の計画承認ツリー・V3 のモデルフォールバック・🔒 セキュリティ修正2件 | [V3] hooks・agents・MCP サーバー・steering・workflows・言語サーバー設定の読み込み前に信頼を確認（非対話実行と V1・V2 は対象外）、[V3] Workflow の計画承認ステップツリー・PR ウォッチ、V2 の `grep` の並列スキャン、Mermaid のサブグラフ、[V3] サンドボックスのネットワーク規則のホスト名の大文字小文字・Windows の hook コマンド（公式 Changelog v2.33 に基づく） |
| **v2.32.0** | 2026-10-15 | [V3] 書き込み承認でのフォルダ許可・非対話実行のクラウドセッション・Workflow の拡張 | [V3] 選んだフォルダをセッションで許可、[V3] 非対話実行の `--cloud`／`--repo`、[V3] Workflow の計画プレビュー・平易な言葉での変更・ステップでの Powers と MCP、⚠️ [V3] Workflow の review loop は 2 回の却下で一時停止・ステップのセッションはタスクで開く、⚠️ V2 のサブエージェントがモデルフォールバック設定に従う、[V3] 出力スタイル 3 種、OSC 7501 の端末プログラム状態（`KIRO_NO_PROGRAM_STATUS`）、改善11件・修正18件 |
| **v2.31.1** | 2026-10-14 | Mermaid 図のチャット内描画・V3 非対話実行の保存済み設定 | フローチャート・シーケンス図・状態遷移図・ER 図を端末内のアートとして描画、[V3] 非対話実行が保存済みの compaction と Tool Search の設定を適用、Windows の `/sandbox setup`・IAM Identity Center の隔離パーティション対応ほか修正9件 |
| **v2.31.0** | 2026-10-13 | [V3] ローカルコマンドサンドボックスと autonomous モード | [V3] `/sandbox`（shell コマンドと子プロセスを OS のサンドボックス内に置く）、[V3] `/autonomous on`、[V3] MCP ツールのオンデマンド読み込み、⚠️ `KIRO_HOME` が V3 のグローバル設定・サインイン・セッション・エージェント状態に適用、⚠️ 保存済み `sandbox.json` が V3 ヘッドレス実行に適用（`--sandbox`）、修正7件 |
| **v2.30.0** | 2026-10-12 | チャット開始時の V3 切替提案・[V3] モデルフォールバック通知 | 起動時の **Switch to V3 and upgrade my configs**（V3 は 10 月末に CLI 3.0 の既定になる。段階的に展開）、[V3] モデルが切り替わったときの transcript 通知、アップグレード済みエージェントの権限更新、スクリーンリーダー対応、改善1件・修正6件 |
| **v2.29.1** | 2026-10-10 | MCP OAuth サインインの修正 | Classic と V2 の MCP OAuth サインインが、issuer を要求するサーバーで動作するよう修正（公式 Changelog v2.29 の Patches 節に掲載） |
| **v2.29.0** | 2026-10-09 | [V3] Memory・ディレクトリ単位のエージェントアップグレード・V3 の ACP／MCP の挙動変更 | [V3] Memory（`/memories`。`read & write`／`read only`／`off`）、`kiro-cli agent upgrade <dir>`（`--dry-run`・`--no-backup`）、⚠️ [V3] ACP は既定で Kiro CLI のログイン（`--auth-method=client`）、⚠️ [V3] MCP サーバーの起動と環境、V2 TUI の Hook グループ・`tool_tags`、プロファイルごとの Device flow 制御、改善4件・修正16件（🔒 Classic `fs_write` のシンボリックリンクを含む） |
| **v2.28.0** | 2026-10-05 | Classic から 3.0 への切替提案・[V3] Hook のツールカテゴリ一致 | Classic の対話セッションに **Switch to 3.0 and upgrade my agent configs**（断ると約 1 週間ごとに再通知）、[V3] Hook が shell・read・write などのカテゴリで一致、⚠️ `Workflows: sub-agent tool` の設定行を廃止（保存済みの値は動作に影響しない）、改善6件・修正3件 |
| **v2.27.1** | 2026-10-02 | [V3] `/tangent merge`・モデルフォールバック・⚠️ 非対話実行の終了コード変更 | [V3] `/tangent merge [dest]`、V1・V2 エンジンで拒否されたターンを設定済みまたはサービス提供のフォールバックモデルで再試行（`/model fallback`）、⚠️ 非対話実行で指定エージェントが利用できない場合は exit 4・`--agent` を適用できない場合は exit 1、[V3] 非対話実行で hooks・knowledge・code intelligence に対応、`--no-interactive` の Workflows が完了まで接続を維持（`KIRO_HEADLESS_WORKFLOW_TIMEOUT_SECS`）、バグ修正8件（公式 Changelog v2.27 の Patches 節に掲載） |
| **v2.27.0** | 2026-10-01 | [V3] Workflows の委譲設定・Steering のライブコンテキスト・保存済みプロンプトのコマンド化 | [V3] Workflows: sub-agent tool（`chat.enableMainAgentSubagentTool`）、Steering の `#[[file:...]]`・CLI V3 の行指定と `#[[folder:...]]`、[V3] 保存済みプロンプトがスラッシュコマンドに、⚠️ [V3] `todo_list` ツール廃止、Output style が `/settings display` へ移動、🔒 `~/.kiro` の所有者限定アクセス・registry モードの MCP、改善7件・修正10件 |
| **v2.26.1** | 2026-09-30 | [V3] OS 証明書ストアの既定信頼・V2 ACP の拒否通知 | [V3] TLS インスペクション環境で OS の証明書ストアを既定で信頼（`NODE_USE_SYSTEM_CA` の明示値が優先）、V2 ACP の `stopReason: refusal`、`--model` が V2 の `--no-interactive` に適用、`--resume-id` の不一致時の扱い、Herdr のローカル V3 会話復元 |
| **v2.26.0** | 2026-09-30 | [V3] Workflows・⚠️ Classic 非推奨・承認チェック強化 | [V3] Workflows（`/settings features` で有効化・再起動、`/workflow run`）、⚠️ Classic 起動時の非推奨通知（要因と TUI への戻し方を案内）、[V3] Hook・LSP の書き込み・MCP ツール・shell の承認チェック強化4件、修正2件 |
| **v2.25.0** | 2026-09-28 | Powers のインストール・[V3] Output style・fullscreen のスクロール速度・[V3] `SessionEnd` | [V3] `/powers install`・`uninstall`、`kiro-cli powers install`・`uninstall`、[V3] Output style（`chat.outputStyle`）、`/settings display` → Full Screen → Scroll speed（1/2/3 行、既定 2）、[V3] `SessionEnd` Hook、改善4件・修正8件（[V3] `.kiroignore` の遵守・`web_fetch` のリダイレクト制限を含む） |
| **v2.24.1** | 2026-09-24 | [V3] `/sessions` の既定が現在のディレクトリ・`/effort` の統一 | [V3] `/sessions` が現在のディレクトリのセッションで開く、[V3] 引数なしの `/effort` が `/model` の Effort 設定を開く、[V3] `/clear` はモデル・effort を保持、`/chat new` はモデルを保持し effort は保存値へ、Windows の `kiro-cli --cloud` が `chat` なしで動作、V2 の組み込み名カスタムエージェントの再読み込み ほか |
| **v2.24.0** | 2026-09-23 | [V3] `/tools trust-all`・⚠️ `.env` の自動読み込み廃止 | [V3] セッション全体のツール自動承認（安全警告と確認あり）、[V3] `/sessions` の Filter・Sort・Group とフィルタの組み合わせ、⚠️ プロジェクト `.env` を chat・MCP・ツールへ自動で読み込まない（シェルで export）、[V2] 画像の縮小・再試行、改善2件・修正11件 |
| **v2.23.1** | 2026-09-23 | `/sessions` のメインセッション絞り込み | Tangent・rewind・サブエージェントの子セッションを隠す、環境変数プレフィックス付き許可コマンドの再確認解消、extended thinking の継続、classic `--resume-id` のエラー化、古い V3 エンジンの削除 |
| **v2.23.0** | 2026-09-21 | `/model` の推論設定・[V3] リポジトリ接続前のクラウドセッション | `/model` で Thinking・Effort を設定、⚠️ V2 の引数なし `/effort` はレガシー、[V3] `kiro-cli --cloud` → 後から `/repo`、作業時間の表示、ConEmu 対応、インストールサイズ削減、改善8件・修正16件 |
| **v2.22.1** | 2026-09-17 | モデル切替の通知・安定性修正 | ターンのモデル切替を transcript に通知、[V3] 容量エラーのモデル名表示・クラウドセッションの接続リセット回復・compaction の再試行・`offline_access` を拒否する認可サーバー対応、Windows の `Ctrl+Break`、Markdown 描画 |
| **v2.22.0** | 2026-09-16 | `/fullscreen`・[V3] セッションダッシュボードの再設計 | `/fullscreen`（V2・V3、TUI・Lite、Start fullscreen）、[V3] `/sessions` の操作部分離・ソート記憶、[V3] 大きなツール結果の保存、`KIRO_SKIP_BINARY_PINNING`、`--require-mcp-startup` が非対話 V3 で MCP 起動を待ち exit 3、改善4件・修正12件 |
| **v2.21.4** | 2026-09-11 | [V3] セッション検索の範囲選択・`--v2`フラグ | [V3] `/sessions`の検索がエージェント応答もインデックス（`/settings`のSession searchでPrompts only / Prompts and agent responsesを切替、ツール出力は非対象、実機キー`chat.sessionDashboard.indexResponses`）、単一実行でV2ハーネスを選ぶ`--v2`（保存済み既定は上書きしない。公式が言及する`chat.agentEngine`は実機に存在せず`--agent-engine`/`KIRO_AGENT_ENGINE`が実経路）、全設定メニューのキーボード操作統一、左ステータスレール撤去→エージェント色ドット、`/verbosity`プレビューが`Ctrl+X`、修正2件 |
| **v2.21.3** | 2026-09-10 | [V3] Powers を `/` ピッカーに表示 | インストール済みPowersが`/`コマンドピッカーに出現。[V3] モデル/モード/effortの再起動後保持、`code`ツール結果のツールカード表示、session-list直前作成セッションの欠落、エージェント`model:`解決、外部ライブラリJAR内Java定義、MCP無効化時のツール一覧更新、`logbash`/`logzsh`への承認ルール適用、`/usage`非対話出力の全内訳復帰を含む修正9件 |
| **v2.21.2** | 2026-09-08 | ⚠️ [V3] 端末履歴保持が既定化（`chat.preserveScrollback`） | [V3]が再描画をまたいで端末履歴を既定で保持（実機2.21.4で既定`true`を確認。従来のclear-and-repaintに戻すには`false`）。shellツール出力の部分行更新、起動高速化、`/settings`フッターのEnter説明、プロンプトフッターヒント消失時のちらつき、agent monitor/セッションダッシュボード離脱時の再出力、agent swap即時通知の修正6件 |
| **v2.21.1** | 2026-09-03 | スピナー文言カスタマイズ・ワークスペース設定の優先順位是正 | ビジーインジケーターの動詞をカスタマイズ（`chat.enableCustomSpinnerVerbs`/`chat.spinnerVerbs`）、ターミナルUIでワークスペース`cli.json`がグローバル設定より優先。[V3] 非対話実行のクリーン終了・`--output-format stream-json`中断時のエラー報告・モデル未設定エージェントの既定値使用・SessionStart Hook保持と重複通知抑止の修正4件 |
| **v2.21.0** | 2026-09-01 | [V3] セッションダッシュボード・設定パネル・クラウド設定適用 | [V3] `/sessions`（`kiro-cli chat --sessions`でも起動。ローカル/クラウドのセッションを閲覧・検索・再開・整理。**V3(KAS)限定**）、[V3] `/config`（agents・MCP・Powers・Steering・Skills・Hooksを1画面表示、local/cloud/both識別）、[V3] Kiro WebのConfiguration Syncでアップロードしたクラウド設定を新規ローカルセッションへ適用（ローカル`.kiro`に書き込まない）、Preserve scrollback・`/agent swap`ピッカー・V3タスクリスト表示等の修正7件 |
| **v2.20.2** | 2026-08-31 | パッチ | フィードバックのアンケートが毎セッション出る問題の修正、[V3] 再開したチャットがツール結果の内容と書式を保持 |
| **v2.20.1** | 2026-08-27 | [V3] `/powers`・安定性修正 | [V3] `/powers`でインストール済み Powers を表示。Windows `app.disableAutoupdates`、認証、tools/hooks表示、`chat.historyMode`、V3 `/chat`・JSON書込み・資格情報・model/subagent回復を含む修正12件（詳細はCLI内蔵changelog、日付は公式Changelog） |
| **v2.20.0** | 2026-08-26 | [V3] 全画面 Spec 実行・Preserve scrollback | `/spec run`の全画面タスク実行ビュー（リアルタイム進捗・実行前スコープ選択）、`/settings display`のPreserve scrollback、会話再開・大容量出力・V3認証/MCP等の修正9件 |
| **v2.19.2** | 2026-08-25 | パッチ | 非対話モードの `--output-format stream-json`、[V3] MCP OAuth の URL 指定、[V3] エージェント設定の自動アップグレードの提案、サブエージェントの `/tools trust-all` の継承、Windows の `cmd` の解析が fail closed など（項目22件） |
| **v2.19.1** | 2026-08-21 | バグ修正・セキュリティ修正 | tmux 3.7 より前での再描画修正、[V3] `/knowledge`の自動補完（6サブコマンド）と`rm`エイリアス、TUI終了後の端末書式リセット等7件、[V3] `grep_search`/`file_search`が`.kiroignore`拒否パスを返さないよう修正（セキュリティ）（公式Changelog v2.19のPatches節に8項目掲載） |
| **v2.19.0** | 2026-08-19 | サブエージェントタイムアウト・Spec reviewマウス対応 | サブエージェントのアイドルタイムアウト`api.subagentTimeout`（既定3600秒）、Spec review screenへのマウス対応（スクロール/クリック、`m`キー）、[V3] session resumeピッカーのAI生成タイトル要約、[V3] MCP protocol revision 2026-07-28対応、ストリームアイドル監視・自動リトライ等バグ修正25件 |
| **v2.18.1** | 2026-08-14 | `/spec view`インラインレビュー化・tarセキュリティ修正 | [V3] `/spec view`が完全なspec文書を開いてインラインレビュー可能に変更、`tar --use-compress-program`/`--to-command`は信頼済み`tar`でも承認が必要（セキュリティ）、activity tray完了表示・thinking indicator着色・`/goal --max`等の修正7件（公式Changelog v2.18のPatches節に9項目掲載） |
| **v2.18.0** | 2026-08-12 | `/voice`音声入力・Cloud Sessions既定オプトイン化（破壊的変更） | オンデバイス音声認識`/voice`（Whisper、`Ctrl+O`/`Space`長押し、`--continuous`）、⚠️Cloud Sessionsが既定オプトイン化（未設定組織は無効）、[V3] Spec review screen（`Ctrl+X`で行コメントステージング）、[V3] Nested AGENTS.md（任意の深さに配置可） |
| **v2.17.0** | 2026-08-11 | Cloud Sessions（プレビュー） | マネージドクラウドサンドボックスでセッション実行`--cloud`/`--repo`、切断後もエージェント継続動作、`--resume-id`で他マシンから再開、IAM Identity Center管理者向け Cloud Sessions (Preview) 設定（旧称 Kiro Web (Preview)） |
| **v2.16.2** | 2026-08-06 | Agent Plugin形式Powers対応 | オープンなAgent Plugin形式に準拠したPowersがV3セッションで読み込み可能（skillとMCPをバンドル）、V3 specファイル自動修復、`/effort`ピッカーの`[default]`表示 |
| **v2.16.1** | 2026-08-04 | `kiro-cli crew`統合・ステータスラインカスタマイズ | `kiro-cli crew`でKiro Crewを起動（macOS/Linux自動導入）、`/settings`でステータスラインカスタマイズ（日付・時刻・使用率・残クレジット表示） |
| **v2.16.0** | 2026-07-31 | [V3] `/tangent`（名前付き側枝会話）・`/context`ツール別内訳 | [V3] 名前付き・ネスト可能な側枝会話`/tangent`（既存classic版とは別仕様、ビジュアルピッカー`/tangent ls`対応）、`/context`のツール別トークン内訳表示、`/model`切替時のコンテキスト使用率再計算修正 |
| **v2.15.2** | 2026-07-29 | `update.baseUrl`ポリシー・KIRO_API_KEY案内 | IT管理者向け`update.baseUrl`管理ポリシー（macOS MDM/Windows Group Policy）、`login`・`logout`が`KIRO_API_KEY`のunset要否を案内 |
| **v2.15.1** | 2026-07-28 | [V3]限定バグ修正5件 | Hooks `confirmCommand`、GPT `invalid_union`修正、workspace-scope policy永続化、`/tools`リフレッシュ、`.kiroignore`書き込みブロック |
| **v2.15.0** | 2026-07-27 | [V3] `/spec new`ガイド化・Plan mode自動実行 | `/spec new`にガイド付き説明ステップ追加、Plan mode承認後の自動実行、`chat.showThinkingTips`設定追加、`@prompt`参照・classicモードtrust prompt警告の修正 |
| **v2.14.2** | 2026-07-24 | EUテレメトリのリージョンローカル化・モデル拒否メッセージ具体化 | テレメトリを EU ユーザー向けリージョンローカルエンドポイントへ送信、モデル拒否メッセージが `/model`・`/rewind`・`/chat new` を提示、色コード非対応の端末でのツール出力の色コード表示修正、kitty 互換端末の終了後問題修正（公式Changelog v2.14のPatches節に4項目掲載） |
| **v2.14.1** | 2026-07-23 | /model・/effort のセッション限定化（方針転換） | `/effort set-current-as-default` 追加、起動スピナー追加、`/model`・`/effort` の選択がセッション限定へ回帰（既定化には `set-current-as-default`）、MCP の `structuredContent` 応答でのツール呼び出し失敗修正、終了時のターミナルモード復元修正 |
| **v2.14.0** | 2026-07-22 | [V3] /upgrade-agent（V2 → V3 エージェント設定移行） | V2 エージェント設定を V2/V3 両対応の universal 形式へ変換する `/upgrade-agent`（`run`・`diagnostics`）、[V3] 自動ストリームリトライ、待機中の機能ヒント表示、`Ctrl+Z` 後の制御キー修復、[V3] `/plan` デッドロック・supervised 承認永続化ほか修正 |
| **v2.13.1** | 2026-07-22 | エラー区別・Windows 安定性のバグ修正 | モデル過負荷と月次クォータのエラーを区別、`/context` の重複ファイル列挙修正、`/agent generate` のコードフェンス対応、Windows で MCP のコンソールウィンドウ非表示化・レジストリアクセスエラーの抑制 |
| **v2.13.0** | 2026-07-17 | [V3] Introspect サブエージェント・グローバル hooks | [V3] Kiro 機能説明の組み込みサブエージェント（カスタム agent/hooks/steering 作成支援）、`~/.kiro/hooks/` の全ワークスペース自動適用、モデル拒否エラーのスクロールバック表示化、レート制限エラー永続化、[V3] Always-accept バックスラッシュループ修正・`HTTP_PROXY`/`HTTPS_PROXY` 尊重 |
| **v2.12.3** | 2026-07-15 | /model・/effort sticky default・MCP OAuth User-Agent | `/model`・`/effort` の恒久デフォルト化（`chat.disableAutoDefaultModel`/`chat.disableAutoDefaultEffort` でオプトアウト。※**v2.14.1 でセッション限定へ回帰**し、両設定は v2.14.2 実機では存在しません）、Welcome 起動 tip、MCP OAuth discovery の User-Agent 送信（CloudFront WAF 背後の 403 解消）、V3 `/chat` パス復元・diff 配色・shell `!` 固着修正 |
| **v2.12.2** | 2026-07-14 | バグ修正（ACP・セッション・非対話） | ACP `--agent` を新規セッションごとに適用（デフォルトエージェント/MCPへのフォールバック防止）、アクティブセッション再読込で旧インスタンス終了（MCPサーバープロセスのリーク防止）、stdin パイプ/非対話時に `chat` が TUI 非描画 |
| **v2.12.1** | 2026-07-09 | モデル拒否通知 | モデルがリクエストを拒否した理由をエラーアラートで表示 |
| **v2.12.0** | 2026-07-09 | MCP OAuth 拡張（事前登録アプリ） | `clientSecret`（confidential client）、`redirectUri` フルURL＋loopback検証、カスタム `clientId` 時 DCR スキップ、全TUIグリフの ASCIIモード尊重、shell 権限検出器の結合ショートオプション検出（セキュリティ） |
| **v2.11.0** | 2026-07-02 | MCP 認証管理コマンド・/usage 刷新 | `/mcp auth`・`/mcp cancel-auth`・`/mcp logout`（リモートMCPのOAuth再認証/中止/資格情報削除）、MCPパネルショートカット `^A`/`^X`/`^R`、`/usage` プリペイド「Additional credits」表示（cap無しはバー非表示）、Fixed 6件 |
| **v2.10.0** | 2026-06-26 | 設定ホットリロード・リソース継承制御 | MCP・エージェント設定のホットリロード（file watcher、変更サーバーのみ再起動、会話コンテキスト保持）、`chat.disableInheritingDefaultResources`（既定リソース継承のオプトアウト）、メニュー操作ヒント、Windows RCE（CWE-426）堅牢化 |
| **v2.9.0** | 2026-06-24 | V3安定化・Entra ID修正 | [V3] ツールカード1行プレビュー（ctrl+o）、Entra ID セッション更新修正、カスタムエージェント二重読込修正、[V3] 各種UX修正（機能追加なし） |
| **v2.8.1** | 2026-06-17 | MCP OAuth / spec 表示の改善 | MCP OAuth のクリップボードコピー・パネル確認表示、Welcome リンクを V3 docs へ、spec ワークフロー中の subagent 表示修正 |
| **v2.8.0** | 2026-06-17 | CLI v3 Early Access | `kiro-cli --v3` で V3 エンジン先行公開（2.x 併存）。統一エンジン＋仕様駆動開発・permissions.yaml・強化版 Hooks・タグ Agent設定（→ [09_v3/](../09_v3/README.md)） |
| **v2.7.1** | 2026-06-16 | web ツール無効化警告・各種修正 | web ツール無効化時の警告通知、Windows マップドライブ glob 修正、`--classic` 再開モデル復元、drill-in フィードバック同一ターン到達 |
| **v2.7.0** | 2026-06-12 | /goal・Queue Steering・enriched /rewind | 自律ループ実行(/goal、5反復既定/--max)、ターン中介入(Ctrl+S で steer/queue 切替、chat.defaultInterruptBehavior)、/rewind preview拡張(ツール呼出・ファイル変更・コンテキスト使用量)、chat.terminalTitle設定追加、/settings overlay統一・theme Customウィザード化 |
| **v2.6.1** | 2026-06-08 | Linux: libasound.so.2 依存除去 | Linuxビルドが起動時に libasound.so.2 を要求しなくなる（オーディオ依存パッケージ不要） |
| **v2.6.0** | 2026-06-05 | Transcript Export・/title・永続化 | 会話エクスポート(md/plain/json)、端末ウィンドウタイトル、--effort起動フラグ、/model・/effort自動永続化、/knowledge全KB一括更新 |
| **v2.5.1** | 2026-06-01 | APIエンドポイント移行 | `*.kiro.dev`へ移行（firewall許可リスト要確認） |
| **v2.5.0** | 2026-05-29 | Thinking Display・Review Loops | 推論リアルタイム表示（既定有効）、subagentレビューループ、/settings display、プロンプト履歴のセッション単位化 |
| **v2.4.2** | 2026-05-26 | Windowsクラッシュ修正 | koffi/createRequire起因のWindows端末入力クラッシュ修正 |
| **v2.4.1** | 2026-05-21 | MCP環境変数修正 | ${VAR_NAME}環境変数展開の修正 |
| **v2.4.0** | 2026-05-20 | /rewind・/effort・/settings | 会話巻き戻し、推論レベル制御、統合設定メニュー、88%高速化 |
| **v2.3.0** | 2026-05-12 | MCP OAuth・KIRO_HOME・Keybindings | OAuth clientId設定、KIRO_HOME環境変数、V2 TUIキーバインド設定、Agent Output Side Channels |
| **v2.2.2** | 2026-05-05 | MCPガバナンス強化 | V2 TUIモードでのMCP governance強制適用（エンタープライズ・API keyユーザー） |
| **v2.2.1** | 2026-05-04 | UX改善・安定性修正 | chat.disableWrap設定追加、/model set-current-as-defaultの保存先変更、/agent swapオートコンプリート、9件のバグ修正 |
| **v2.2.0** | 2026-04-27 | Adaptive Thinking | マルチターン会話でモデル推論保持、応答品質向上 |
| **v2.1.0** | 2026-04-24 | Shell Streaming・Tool Search | リアルタイム出力ストリーミング、Skills as Slash Commands、Device Flow認証 |
| **v2.0.0** | 2026-04-13 | Windows・Headless | Windows 11ネイティブ対応、CI/CD Headless Mode、新TUIデフォルト化 |
| **v1.29.x** | 2026-04-01〜04-11 | TUI機能充実 | TUI全コア機能対応、/theme、/guide、/transcript、@prompt構文 |
| **v1.28.0** | 2026-03-20 | 新ターミナルUI | TUI実験的導入、/chat new、--list-models |
| **v1.27.0** | 2026-03-02 | Agent・Trust改善 | Simplified Agent Creation、Granular Tool Trust、Session Settings |
| **v1.26.0** | 2026-02-12 | UX・統合強化 | @file/@directory展開、統合エントリポイント、Skills自動読み込み、Agent CLI改善 |
| **v1.25.1** | 2026-02-12 | Enterprise SSO | Okta/Microsoft Entra ID対応 |
| **v1.25.0** | 2026-02-04 | IDE統合・ガバナンス | ACP、Help Agent、Exit Codes、Subagent Access Control、Enterprise Web Tools |
| **v1.24.0** | 2026-01-16 | コンテキスト最適化 | Skills、Custom Diff Tools、AST Pattern Tools、Improved Code Intelligence、Conversation Compaction、URL Permissions、Remote Auth |
| **v1.23.1** | 2025-12-23 | セキュリティ強化 | Plan Agentセキュリティ強化、Grep/Glob実行詳細追加、MCPサーバー表示修正 |
| **v1.23.0** | 2025-12-18 | 大型アップデート | Subagents、Plan Agent、Multi-Session、Grep/Globツール |
| **v1.22.0** | 2025-12-11 | Code Intelligence | LSP統合による高精度コード理解、Knowledge Index |
| **v1.21.0** | 2025-11-25 | Web機能 | Web Search & Fetch、リアルタイムWeb情報アクセス |
| **v1.20.0** | 2025-11-17 | 初回リリース | Auto Agent導入、Social Login対応、Claude Haiku 4.5 |

## 📈 バージョン進化の流れ

```mermaid
timeline
    title Kiro CLI バージョン進化
    
    section Amazon Q CLI終了
        2025-11-17 : v1.19.7 最終版
                   : OSS開発終了
    
    section Kiro CLI開始
        2025-11-17 : v1.20.0 初回リリース
                   : Auto Agent導入
                   : Social Login対応
    
    section Web機能
        2025-11-25 : v1.21.0
                   : Web Search & Fetch
                   : 設定自動移行
    
    section AI強化
        2025-12-11 : v1.22.0
                   : LSP統合
                   : Code Intelligence
    
    section 大型アップデート
        2025-12-18 : v1.23.0
                   : Subagents
                   : Plan Agent
                   : Multi-Session
                   : Grep/Glob Tools
    
    section 安定化
        2025-12-23 : v1.23.1
                   : セキュリティ強化
                   : バグ修正
    
    section コンテキスト最適化
        2026-01-16 : v1.24.0
                   : Skills機能
                   : Custom Diff Tools
                   : AST Pattern Tools
                   : Improved Code Intelligence
                   : Conversation Compaction
    
    section IDE統合・ガバナンス
        2026-02-04 : v1.25.0
                   : ACP統合
                   : Help Agent
                   : CI/CD対応
    
    section Enterprise SSO
        2026-02-12 : v1.25.1
                   : Okta/Entra ID対応
    
    section UX・統合強化
        2026-02-12 : v1.26.0
                   : @file/@directory展開
                   : 統合エントリポイント
                   : Skills自動読み込み
                   : Agent CLI改善
    
    section Agent・Trust改善
        2026-03-02 : v1.27.0
                   : Simplified Agent Creation
                   : Granular Tool Trust
                   : Session Settings Tool
    
    section 新ターミナルUI
        2026-03-20 : v1.28.0
                   : TUI実験的導入
                   : /chat newコマンド
                   : --list-modelsフラグ
    
    section TUI機能充実
        2026-04-01〜04-11 : v1.29.x（9バージョン）
                          : TUI全コア機能対応
                          : /theme・/guide・/transcript
                          : @prompt構文
    
    section Windows・Headless
        2026-04-13 : v2.0.0
                   : Windows 11対応
                   : Headless Mode
                   : TUIデフォルト化
    
    section Shell Streaming
        2026-04-24 : v2.1.0
                   : リアルタイム出力
                   : Tool Search
                   : Skills as Slash Commands
                   : Device Flow認証
    
    section Adaptive Thinking
        2026-04-27 : v2.2.0
                   : マルチターン推論保持
    
    section v2.2.x パッチ
        2026-05-04 : v2.2.1
                   : chat.disableWrap
                   : /model set-current-as-default
                   : 9件のバグ修正
        2026-05-05 : v2.2.2
                   : MCPガバナンス強化
    
    section MCP OAuth・環境分離
        2026-05-12 : v2.3.0
                   : OAuth clientId設定
                   : KIRO_HOME環境変数
                   : V2 TUIキーバインド設定
                   : Agent Output Side Channels
    
    section v2.4.x 会話制御・設定統合
        2026-05-20 : v2.4.0
                   : /rewind（会話巻き戻し）
                   : /effort（推論レベル制御）
                   : /settings（統合設定メニュー）
                   : Workspace初期化88%高速化
        2026-05-21 : v2.4.1
                   : ${VAR_NAME}展開修正
        2026-05-26 : v2.4.2
                   : Windowsクラッシュ修正

    section v2.5.x 透明性・自律性
        2026-05-29 : v2.5.0
                   : Thinking Display（推論表示）
                   : Subagent Review Loops
                   : /settings display
                   : プロンプト履歴セッション化
        2026-06-01 : v2.5.1
                   : APIエンドポイント*.kiro.dev移行

    section v2.6.x エクスポート・永続化
        2026-06-05 : v2.6.0
                   : /transcript save
                   : /title（端末タイトル）
                   : --effort 起動フラグ
                   : /model・/effort 自動永続化
        2026-06-08 : v2.6.1
                   : Linux libasound.so.2依存除去

    section v2.7.x 自律・ステアリング
        2026-06-12 : v2.7.0
                   : /goal（自律ループ）
                   : Queue Steering（Ctrl+S）
                   : enriched /rewind preview
                   : chat.terminalTitle設定
                   : /settings UI統一

    section v2.8.x / V3 Early Access
        2026-06-17 : v2.8.0
                   : CLI v3 Early Access（--v3）
                   : 統一エンジン＋仕様駆動開発
                   : permissions.yaml / 強化版Hooks / タグAgent設定
        2026-06-17 : v2.8.1
                   : MCP OAuth クリップボードコピー
                   : spec ワークフロー表示改善

    section v2.9.x / v2.10.x 設定運用の強化
        2026-06-24 : v2.9.0
                   : V3（Early Access）安定化
                   : Entra ID セッション更新修正
                   : カスタムエージェント二重読込修正
        2026-06-26 : v2.10.0
                   : MCP・エージェント設定ホットリロード
                   : chat.disableInheritingDefaultResources
                   : メニュー操作ヒント / Windows RCE 堅牢化

    section v2.11.x / v2.12.x MCP OAuth 強化
        2026-07-02 : v2.11.0
                   : /mcp auth・cancel-auth・logout
                   : MCPパネルショートカット（^A/^X/^R）
                   : /usage プリペイド表示刷新
        2026-07-09 : v2.12.0
                   : MCP OAuth 事前登録アプリ対応
                   : clientSecret / redirectUri / DCRスキップ
                   : ASCIIモード全グリフ適用・shell権限検出強化
        2026-07-09 : v2.12.1
                   : モデル拒否通知
        2026-07-14 : v2.12.2
                   : ACP --agent を新規セッション毎に適用
                   : セッション再読込で MCP プロセスリーク防止
                   : 非対話 stdin で TUI 非描画
        2026-07-15 : v2.12.3
                   : /model・/effort sticky default
                   : chat.disableAutoDefaultModel/Effort でオプトアウト
                   : MCP OAuth User-Agent（CloudFront 403 解消）

    section v2.13.x Introspect & Global Hooks
        2026-07-17 : v2.13.0
                   : [V3] Introspect サブエージェント
                   : [V3] グローバル hooks（~/.kiro/hooks/）
                   : モデル拒否エラー表示改善・レート制限永続化
                   : [V3] HTTP(S)_PROXY 尊重
        2026-07-22 : v2.13.1
                   : 過負荷/月次クォータのエラー区別
                   : /context 重複列挙・/agent generate 修正
                   : Windows: MCPコンソール非表示・レジストリ抑制

    section v2.14.x V2→V3 エージェント移行
        2026-07-22 : v2.14.0
                   : [V3] /upgrade-agent（universal 形式へ変換）
                   : [V3] 自動ストリームリトライ
                   : 待機中の機能ヒント表示
        2026-07-23 : v2.14.1
                   : /effort set-current-as-default
                   : /model・/effort をセッション限定へ回帰
                   : MCP structuredContent 修正・端末モード復元
        2026-07-24 : v2.14.2
                   : EUテレメトリのリージョンローカル化
                   : モデル拒否メッセージの具体化
                   : 色コード非対応の端末での色コード表示・kitty端末の修正

    section v2.15.x / v2.16.0 Spec/Plan強化・Tangent(V3)
        2026-07-27 : v2.15.0
                   : [V3] /spec new ガイド付き説明ステップ
                   : [V3] Plan mode自動実行
                   : chat.showThinkingTips設定追加
        2026-07-28 : v2.15.1
                   : [V3] Hooks confirmCommand
                   : [V3] GPT invalid_union修正
        2026-07-29 : v2.15.2
                   : update.baseUrl管理ポリシー
                   : login/logoutのKIRO_API_KEY案内
        2026-07-31 : v2.16.0
                   : [V3] /tangent（名前付き側枝会話）
                   : /context ツール別トークン内訳

    section v2.16.x / v2.17.0 Crew統合・Cloud Sessions登場
        2026-08-04 : v2.16.1
                   : kiro-cli crew（Kiro Crew統合）
                   : ステータスラインカスタマイズ
        2026-08-06 : v2.16.2
                   : Agent Plugin形式Powers対応
                   : Open with Kiro CLI（前段機能）
        2026-08-11 : v2.17.0
                   : Cloud Sessions（プレビュー）
                   : --cloud / --repo / --resume-id

    section v2.18.x 音声入力・Cloud Sessions既定化
        2026-08-12 : v2.18.0
                   : /voice（オンデバイス音声入力）
                   : Cloud Sessions 既定オプトイン化（破壊的変更）
                   : [V3] Spec review screen
                   : [V3] Nested AGENTS.md（任意の深さ）
        2026-08-14 : v2.18.1
                   : [V3] /spec view インラインレビュー化
                   : tar 危険フラグに承認が必要（セキュリティ）

    section v2.20.x 全画面 Spec 実行・Powers
        2026-08-26 : v2.20.0
                   : [V3] /spec run 全画面タスク実行
                   : Preserve scrollback
        2026-08-27 : v2.20.1
                   : [V3] /powers
                   : 認証・セッション・Windows更新の修正
        2026-08-31 : v2.20.2
                   : アンケート表示・再開したチャットの結果の保持

    section v2.19.x サブエージェントタイムアウト・ストリーム安定性
        2026-08-19 : v2.19.0
                   : api.subagentTimeout（サブエージェントタイムアウト）
                   : Spec review screen マウス対応
                   : [V3] session resume AI生成タイトル
                   : [V3] MCP protocol revision 2026-07-28対応
        2026-08-21 : v2.19.1
                   : tmuxオーバーフローフラッシュ回避
                   : [V3] .kiroignore漏出防止（セキュリティ）
        2026-08-25 : v2.19.2
                   : stream-json 出力・MCP OAuth の URL 指定

    section v2.21.x セッションダッシュボード・設定パネル
        2026-09-01 : v2.21.0
                   : [V3] /sessions（セッションダッシュボード）
                   : [V3] /config（設定パネル）
                   : [V3] ローカルセッションへのクラウド設定適用
        2026-09-03 : v2.21.1
                   : chat.enableCustomSpinnerVerbs / chat.spinnerVerbs
                   : ワークスペース cli.json の優先順位是正
        2026-09-08 : v2.21.2
                   : [V3] 端末履歴保持が既定化（chat.preserveScrollback）
        2026-09-10 : v2.21.3
                   : [V3] Powers を / コマンドピッカーに表示
        2026-09-11 : v2.21.4
                   : [V3] セッション検索の範囲選択
                   : --v2（単一実行のハーネス選択）
                   : 設定メニューのキーボード操作統一

    section v2.22.x fullscreen・セッションダッシュボード再設計
        2026-09-16 : v2.22.0
                   : /fullscreen（V2・V3）
                   : [V3] /sessions の再設計
        2026-09-17 : v2.22.1
                   : モデル切替の通知・安定性修正

    section v2.23.x /model の推論設定
        2026-09-21 : v2.23.0
                   : /model で Thinking・Effort（/effort はレガシー）
                   : [V3] リポジトリ接続前のクラウドセッション
        2026-09-23 : v2.23.1
                   : /sessions のメインセッション絞り込み

    section v2.24.x trust-all・環境の分離
        2026-09-23 : v2.24.0
                   : [V3] /tools trust-all
                   : .env の自動読み込み廃止
        2026-09-24 : v2.24.1
                   : [V3] /sessions の既定が現在のディレクトリ

    section v2.25.0 Powers 管理・Output style
        2026-09-28 : v2.25.0
                   : /powers install・uninstall
                   : [V3] Output style・SessionEnd Hook
                   : fullscreen のスクロール速度

    section v2.26.x Workflows・Classic 非推奨
        2026-09-30 : v2.26.0
                   : [V3] Workflows
                   : Classic の非推奨通知
                   : [V3] 承認チェック強化
        2026-09-30 : v2.26.1
                   : [V3] OS 証明書ストアの既定信頼

    section v2.27.x 委譲設定・Steering ライブコンテキスト
        2026-10-01 : v2.27.0
                   : [V3] Workflows sub-agent tool
                   : Steering の file・folder 参照
                   : [V3] 保存済みプロンプトのコマンド化
        2026-10-02 : v2.27.1
                   : [V3] /tangent merge
                   : モデルフォールバック
                   : 非対話実行の終了コード 4

    section v2.28.x Classic からの 3.0 切替提案
        2026-10-05 : v2.28.0
                   : Classic から 3.0 への切替提案
                   : [V3] Hook のツールカテゴリ一致
                   : Workflows: sub-agent tool の設定行を廃止

    section v2.29.x Memory・V3 の ACP／MCP
        2026-10-09 : v2.29.0
                   : [V3] Memory
                   : kiro-cli agent upgrade
                   : [V3] ACP のサインイン既定
        2026-10-10 : v2.29.1
                   : MCP OAuth の issuer 対応

    section v2.30.0 V3 切替プロンプト
        2026-10-12 : v2.30.0
                   : 起動時の V3 切替提案
                   : [V3] モデルフォールバック通知
                   : スクリーンリーダー対応

    section v2.31.x サンドボックス・autonomous
        2026-10-13 : v2.31.0
                   : [V3] /sandbox
                   : [V3] /autonomous
                   : KIRO_HOME の V3 全体への拡張
        2026-10-14 : v2.31.1
                   : Mermaid 図の描画

    section v2.32.0 フォルダ許可・Workflow 拡張
        2026-10-15 : v2.32.0
                   : [V3] 書き込み承認でのフォルダ許可
                   : 非対話実行の --cloud
                   : [V3] Workflow の計画プレビュー

    section v2.33.0 ワークスペースの信頼確認
        2026-10-20 : v2.33.0
                   : [V3] ワークスペースの信頼確認
                   : [V3] Workflow の計画承認ツリー
                   : サンドボックスのネットワーク規則の修正
        2026-10-21 : v2.33.1
                   : [V3] Workflows は依頼したときだけ開始
    section v2.34.0 MCP elicitation・Workflow use
        2026-10-23 : v2.34.0
                   : [V3] MCP elicitation
                   : Workflow use と計画の修正
                   : Memory の削除
        2026-10-26 : v2.34.1・v2.34.2
                   : 待ち行列の数え方・V3 の案内
    section v2.35.x root 起動の警告・組織の設定
        2026-10-27 : v2.35.0
                   : root／Administrator 起動の警告
                   : [V3] 組織の MCP と Web ツールの設定
        2026-10-28 : v2.35.1・v2.35.2
                   : 性能の改善・デスクトップアプリ廃止の展開
    section v2.36.0 Approve for me
        2026-10-29 : v2.36.0
                   : [V3] Approve for me
                   : サブコマンド単位の承認ルール
                   : acp.agentEngine
    section v2.37.x 自動アップグレード・ACP サインイン
        2026-10-30 : v2.37.0
                   : V2 エージェントの起動時の自動アップグレード
                   : ACP クライアントのサインイン
        2026-10-31 : v2.37.1
                   : 起動時の通知・fullscreen のボタン
    section v3.0.0 V3 が既定
        2026-11-03 : v3.0.0
                   : V3 が対話型の既定
                   : Classic・デスクトップアプリ・オートコンプリートの廃止
    section v3.1.0〜v3.3.0 compaction・図・Output details
        2026-11-05 : v3.1.0
                   : PreCompact・PostCompact Hook
                   : セッションのクレジット表示
        2026-11-10 : v3.2.0
                   : /diagram・CIMD の MCP サインイン
        2026-11-11 : v3.2.1
                   : Output details
        2026-11-12 : v3.3.0
                   : /copy N・自動 compaction の閾値
    section v3.4.0〜v3.8.0 Hook・MCP・VPC
        2026-11-16 : v3.4.0
                   : updatedInput・PermissionRequest Hook
        2026-11-17 : v3.5.0
                   : VPC のクラウドセッション・MCP の組織サインイン
        2026-11-23 : v3.6.0
                   : SubagentStop Hook・/recap
        2026-11-25 : v3.6.1・v3.6.2
                   : Approve for me の有効化
        2026-11-27 : v3.7.0・v3.7.1
                   : UserPromptSubmit Hook・MCP のスキル
        2026-11-30 : v3.8.0
                   : /memories の端末間の同期
    section v3.8.1〜v3.10.0 reviewer・バックグラウンドジョブ・マウス
        2026-12-01 : v3.8.1
                   : Kiro reviewer (Preview)
        2026-12-03 : v3.8.2
                   : バグ修正と安定性の改善
        2026-12-07 : v3.9.0
                   : バックグラウンドジョブ・Power の Hook
        2026-12-08 : v3.10.0
                   : ライブターミナルカード・chat.mouseCapture
    section v3.11〜v3.13 kmux・テーマ・Approve for me
        2026-12-15 : v3.11.0
                   : 組織経由のデバイスサイン・信頼しないヘッドレス実行
        2026-12-16 : v3.11.1
                   : MCP App のビュー
        2026-12-17 : v3.12.0・v3.12.1
                   : kmux・テーマ
        2026-12-18 : v3.13.0
                   : Approve for me の確認条件・fullscreen の SSH 対応
    section v3.14 kmux のレイアウト・クリスマステーマ
        2026-12-22 : v3.14.0
                   : kmux のレイアウトを Kiro に頼む・セッション間のメッセージの承認
```

## 🔗 移行情報

### Amazon Q Developer CLI → Kiro CLI
- **移行日**: 2025年11月17日
- **開発形態**: OSS → クローズドソース
- **ライセンス**: MIT → AWS Intellectual Property License
- **継続性**: 既存ワークフロー・購読は継続

### 主要な変更点
- **新機能**: Auto Agent、Social Login、Claude Haiku 4.5対応
- **技術継承**: Agent機能、MCP統合、Steering Files
- **互換性**: 基本的なコマンド体系は維持

## 📚 関連リンク

### 公式情報
- [Kiro CLI公式サイト](https://kiro.dev/cli/)
- [公式Changelog](https://kiro.dev/changelog/)
- [GitHub Repository](https://github.com/kirodotdev/Kiro)

### 詳細機能ドキュメント
- [機能詳細ガイド](../01_features/README.md) - 各機能の詳細説明
- [LSP統合機能](../01_features/01_LSP.md)
- [サブエージェント機能](../01_features/02_Subagents.md)
- [Planエージェント機能](../01_features/03_PlanAgent.md)
- [マルチセッション機能](../01_features/04_MultiSession.md)
- [Grep/Globツール](../01_features/05_GrepGlob.md)
- [/usage コマンド](../01_features/06_UsageCommand.md)
- [Skills機能](../01_features/07_Skills.md)
- [Custom Diff Tools機能](../01_features/08_CustomDiffTools.md)
- [AST Pattern Tools機能](../01_features/09_ASTPatternTools.md)
- [Conversation Compaction機能](../01_features/10_ConversationCompaction.md)
- [Granular URL Permissions機能](../01_features/11_URLPermissions.md)
- [Remote Authentication機能](../01_features/12_RemoteAuth.md)
- [Agent Client Protocol (ACP)](../01_features/13_ACP.md)
- [Help Agent](../01_features/14_HelpAgent.md)
- [Exit Codes for CI/CD](../01_features/15_ExitCodes.md)
- [v2.0.0メジャーアップデート](../01_features/16_v2MajorUpdate.md)
- [Granular Tool Trust機能](../01_features/17_GranularToolTrust.md)
- [Terminal UI機能](../01_features/18_TerminalUI.md)
- [Kiro guide agent](../01_features/20_GuideAgent.md) 🆕 - TUI 専用のオンボーディング・ヘルプ用組み込みエージェント（v1.29.7）
- [Tool Search機能](../01_features/19_ToolSearch.md)
- [v2.4新コマンド（/rewind, /effort, /settings）](../01_features/21_v24NewCommands.md) 🆕 - 会話巻き戻し、推論レベル制御、統合設定メニュー（v2.4.0）
- [Smart Hooks](../01_features/22_Hooks.md) 🆕 - エージェントライフサイクル拡張（5種フック、Q CLI由来・公式公開 v1.29.6）
- [Agent Steering](../01_features/23_Steering.md) 🆕 - 永続的プロジェクト規約注入（AGENTS.md対応、Q CLI由来・公式公開 v1.20.0+）
- [@file references（File References）](../01_features/24_FileReferences.md) 🆕 - チャット入力でファイル/ディレクトリ即時参照（v1.26.0）
- [Auto Complete](../01_features/25_AutoComplete.md) 🆕 - ターミナルAI補完（ドロップダウン+インライン、Q CLI由来）
- [Agent Toolkit for AWS](../01_features/26_AgentToolkitForAWS.md) 🌟 - AWS 公式エージェント統合ツールキット（2026-05-06 GA、Kiro CLI 公式対応）
- [Thinking Display](../01_features/27_ThinkingDisplay.md) 🆕 - エージェントの推論をリアルタイム表示（既定有効、v2.5.0）
- [v2.6新コマンド（/transcript save, /title, --effort）](../01_features/28_v26NewCommands.md) 🆕 - 会話エクスポート・端末タイトル・起動時effort・自動永続化（v2.6.0）
- [v2.7新コマンド（/goal, Queue Steering, enriched /rewind）](../01_features/29_v27NewCommands.md) 🆕 - 自律ループ・ターン中介入・/rewind preview拡張・chat.terminalTitle（v2.7.0）
- [v2.8 / V3プレビュー（CLI v3 Early Access）](../01_features/30_v28V3Preview.md) 🆕 - CLI v3 Early Access（--v3）・統一エンジン・仕様駆動開発のプレビュー（v2.8.0/v2.8.1、→ [09_v3/](../09_v3/README.md)）
- [v2.10 設定ホットリロード & リソース継承制御](../01_features/31_v210ConfigHotReload.md) 🆕 - MCP・エージェント設定のホットリロードと既定リソース継承制御（`chat.disableInheritingDefaultResources`、v2.10.0）
- [MCP OAuth 認証管理・事前登録アプリ対応](../01_features/32_MCPOAuthManagement.md) 🆕 - リモート MCP の OAuth 再認証コマンド（`/mcp auth` 等）・事前登録アプリ対応（`clientSecret`/`redirectUri`/DCRスキップ、v2.11.0/v2.12.0）
- [v2.13 Introspect サブエージェント・グローバル hooks](../01_features/33_v213IntrospectGlobalHooks.md) 🆕 - [V3] Kiro 機能説明の組み込みサブエージェントと `~/.kiro/hooks/` の全ワークスペース自動適用（v2.13.0、→ [09_v3/](../09_v3/README.md)）
- [v2.14 /upgrade-agent](../01_features/34_v214UpgradeAgent.md) 🆕 - [V3] V2 のカスタムエージェント設定を V2/V3 両対応の universal 形式へ変換（v2.14.0、→ [09_v3/](../09_v3/README.md)）
- [v2.16 Tangent（V3側枝会話）](../01_features/35_v216Tangent.md) 🆕 - [V3] 名前付き・ネスト可能な側枝会話。既存classic版`/tangent`とは別仕様（v2.16.0、→ [09_v3/](../09_v3/README.md)）
- [Cloud Sessions（クラウドセッション・プレビュー）](../01_features/36_CloudSessions.md) 🆕 - マネージドクラウドサンドボックスでのセッション実行、v2.18.0で既定オプトイン化（v2.17.0/v2.18.0）
- [Voice Mode（音声入力）](../01_features/37_VoiceMode.md) 🆕 - オンデバイス音声認識（Whisper）によるプロンプト入力（v2.18.0）
- [v2.21 新機能（セッションダッシュボード・設定パネル・`--v2`）](../01_features/40_v221NewFeatures.md) 🆕 - [V3] `/sessions`・`/config`・ローカルセッションへのクラウド設定適用、単一実行のハーネス選択 `--v2`（v2.21.0〜v2.21.4、→ [09_v3/](../09_v3/README.md)）
- [v2.22 新機能（`/fullscreen`・セッションダッシュボード再設計）](../01_features/41_v222NewFeatures.md) 🆕 - 専用画面でのチャット（V2・V3）、[V3] `/sessions` の再設計（v2.22.0〜v2.22.1）
- [v2.23 新機能（`/model` の推論設定・リポジトリ接続前のクラウドセッション）](../01_features/42_v223NewFeatures.md) 🆕 - Thinking・Effort の `/model` への統合と `/effort` のレガシー化（v2.23.0〜v2.23.1）
- [v2.24 新機能（`/tools trust-all`・`.env` の自動読み込み廃止）](../01_features/43_v224NewFeatures.md) 🆕 - [V3] セッション全体のツール承認、⚠️ 環境の分離（v2.24.0〜v2.24.1）
- [v2.25 新機能（Powers 管理・Output style・`SessionEnd`）](../01_features/44_v225NewFeatures.md) 🆕 - `/powers install`・`kiro-cli powers`、[V3] Output style、fullscreen のスクロール速度、[V3] `SessionEnd` Hook（v2.25.0）
- [v2.26 新機能（Workflows・Classic 非推奨）](../01_features/45_v226NewFeatures.md) 🆕 - [V3] Workflows、⚠️ Classic の非推奨通知、[V3] 承認チェック強化（v2.26.0〜v2.26.1）
- [v2.27 新機能（委譲設定・Steering のライブコンテキスト・保存済みプロンプト）](../01_features/46_v227NewFeatures.md) 🆕 - [V3] Workflows: sub-agent tool、`#[[file:...]]`、`/tangent merge`、モデルフォールバック、終了コード 4（v2.27.0〜v2.27.1）
- [v2.28 新機能（Classic からの 3.0 切替提案・Hook のカテゴリ一致）](../01_features/47_v228NewFeatures.md) 🆕 - Classic の対話セッションからの 3.0 切替提案、[V3] Hook のツールカテゴリ一致、Workflows による委譲の一貫化（v2.28.0）
- [v2.29 新機能（Memory・エージェントのアップグレード・ACP／MCP）](../01_features/48_v229NewFeatures.md) 🆕 - [V3] Memory、`kiro-cli agent upgrade <dir>`、V3 の ACP サインインと MCP の挙動変更（v2.29.0〜v2.29.1）
- [v2.30 新機能（V3 切替プロンプト・モデルフォールバック通知）](../01_features/49_v230NewFeatures.md) 🆕 - チャット開始時の V3 切替提案、[V3] モデルフォールバック通知、スクリーンリーダー（v2.30.0）
- [v2.31 新機能（サンドボックス・autonomous モード）](../01_features/50_v231NewFeatures.md) 🆕 - [V3] `/sandbox`・`/autonomous`、MCP ツールのオンデマンド読み込み、`KIRO_HOME` の V3 全体への拡張、Mermaid 図（v2.31.0〜v2.31.1）
- [v2.32 新機能（フォルダ許可・非対話クラウドセッション・Workflow 拡張）](../01_features/51_v232NewFeatures.md) 🆕 - [V3] 書き込み承認でのフォルダ許可、非対話実行の `--cloud`／`--repo`、Workflow の拡張、OSC 7501（v2.32.0）
- [v2.33 新機能（ワークスペースの信頼確認）](../01_features/52_v233NewFeatures.md) 🆕 - [V3] ワークスペースの信頼確認、Workflow の計画承認ツリー、V3 のモデルフォールバック、セキュリティ修正。
- [v2.34 新機能（MCP elicitation・Workflow use）](../01_features/53_v234NewFeatures.md) 🆕 - [V3] MCP elicitation、Workflow の起動方針と計画の修正、Memory の削除、`/model edit`、`--trust-workspace`（v2.33.1・v2.34.0）
- [v2.35〜v2.37 新機能（Approve for me・自動アップグレード・ACP）](../01_features/54_v237NewFeatures.md) 🆕 - [V3] Approve for me、サブコマンド単位の承認ルール、⚠ V2 エージェントの起動時の自動アップグレード（既定で有効）、ACP のサインインと `acp.agentEngine`、root／Administrator 起動の警告
- [v3.0 新機能（V3 の既定化・Classic／デスクトップアプリの廃止）](../01_features/55_v30NewFeatures.md) 🆕 - V3 が対話型の既定、Classic・デスクトップアプリ・オートコンプリートの廃止、デスクトップアプリからの移行
- [v3.1〜v3.3 新機能（compaction の Hook・Output details・`/copy N`）](../01_features/56_v33NewFeatures.md) 🆕 - `PreCompact`・`PostCompact` Hook、セッションのクレジット、Output details、`/diagram`、`/copy N`、自動 compaction の閾値
- [v3.4〜v3.8 新機能（Hook の拡張・MCP の組織サインイン・VPC のクラウドセッション）](../01_features/57_v34NewFeatures.md) 🆕 - `updatedInput`・`PermissionRequest`・`SubagentStop`・`UserPromptSubmit` Hook、`kiro-cli mcp idp`、VPC のクラウドセッション、MCP サーバーのスキル、`/recap`
- [v3.8.1〜v3.10 新機能（Kiro reviewer・バックグラウンドジョブ・Power の Hook・ライブターミナルカード）](../01_features/58_v310NewFeatures.md) 🆕 - `/review`、`Ctrl+B` と Jobs monitor、Agent Plugins 1.1 の `hooks.json`、`!` のライブターミナルカード、`chat.mouseCapture`、MCP サーバーごとのサインイン、ACP の `--workspace-trust`
- [v3.11〜v3.13 新機能（kmux・テーマ・組織サインイン・信頼しないヘッドレス実行・Approve for me の確認条件）](../01_features/59_v313NewFeatures.md) 🆕 - `kiro-cli kmux`、`/theme`、`kiro-cli login --use-device-flow` の組織対応、`--workspace-trust=untrusted`、`approveForMe.*`、MCP App のビュー、fullscreen の SSH／tmux 対応（v3.11.0〜v3.13.0）
- [v3.14 新機能（kmux のレイアウトを Kiro に頼む・セッション間のメッセージの承認・Windows の kmux の条件）](../01_features/60_v314NewFeatures.md) 🆕 - `kiro-cli kmux` の `layout`・`show`・`tab new`、セッション間のメッセージの承認、`KMUX off:`、`christmas` テーマ、ヘッドレスのクレジットと経過時間（v3.14.0）

### リファレンス（辞書） 🆕
- [04_reference/](../04_reference/README.md) — Settings / Slash Commands / CLI Commands / Built-in Tools の網羅的辞書

### コミュニティ
- [Discord Community](https://discord.gg/kirodotdev)
- [旧Amazon Q Developer CLI](https://github.com/aws/amazon-q-developer-cli)

## 🔄 更新方針

### 更新タイミング
- 新バージョンリリース時
- 重要な機能追加・変更時
- セキュリティアップデート時
- コミュニティからの重要なフィードバック時

### 情報源
- `kiro-cli version --changelog=all`コマンド出力
- 公式Changelogページ
- Zenn記事（AWS Japan有志による詳細解説）
- GitHub Issues・Releases

### 品質保証
- 公式情報との整合性確認
- バージョン情報の正確性検証
- リンクの有効性チェック
- 定期的な内容更新

---

**最終更新**: 2026-12-30
**対象バージョン**: Kiro CLI v3.14.0
