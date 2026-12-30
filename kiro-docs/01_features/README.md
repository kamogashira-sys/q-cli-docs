[ホーム](../README.md) > 機能詳細ガイド

# Kiro CLI 機能詳細ガイド

> Kiro CLI の 60 機能を、それぞれ独立したページで詳細解説します。**目的から探すなら下のカテゴリ別ナビゲーション**、リリース時期・バージョンから探すなら[機能一覧表](#-機能一覧リリース情報付き)をどうぞ。リファレンス（辞書的・網羅的）は [04_reference/](../04_reference/README.md) にあります。

## 🗂️ カテゴリ別ナビゲーション

> ファイル番号は公式の追加順、カテゴリは閲覧用です。同一文書が複数カテゴリに登場する場合があります。
> 
> [04_reference/](../04_reference/README.md) は機能文書ではなく **辞書的リファレンス** のため本カテゴリ表には含めません。

### 🚪 入門・オンボーディング
- [14. Help Agent](14_HelpAgent.md) — Kiro CLI ドキュメントベースの組み込みヘルプ
- [20. Guide Agent](20_GuideAgent.md) — TUI 専用オンボーディング・ヘルプエージェント

### 🤖 エージェント・自動化
- [02. Subagents](02_Subagents.md) — 並列 Subagent 実行
- [03. Plan Agent](03_PlanAgent.md) — 計画立案エージェント
- [22. Smart Hooks](22_Hooks.md) 🆕 — エージェントライフサイクル拡張
- [23. Agent Steering](23_Steering.md) 🆕 — 永続的プロジェクト規約注入
- [29. v2.7 New Commands](29_v27NewCommands.md) 🆕 — `/goal` 自律ループ実行・Queue Steering（v2.7.0）
- [30. v2.8 / V3プレビュー](30_v28V3Preview.md) 🆕 — CLI v3 Early Access（`--v3`）・仕様駆動開発（v2.8.0）
- [31. v2.10 設定ホットリロード & リソース継承制御](31_v210ConfigHotReload.md) 🆕 — 設定ホットリロード・既定リソース継承制御（v2.10.0）
- [33. v2.13 Introspect サブエージェント・グローバル hooks](33_v213IntrospectGlobalHooks.md) 🆕 — [V3] Kiro 機能説明サブエージェント・全ワークスペース hooks（v2.13.0）
- [34. v2.14 /upgrade-agent](34_v214UpgradeAgent.md) 🆕 — [V3] V2 エージェント設定を V2/V3 両対応形式へ移行（v2.14.0）
- [35. v2.16 Tangent（V3側枝会話）](35_v216Tangent.md) 🆕 — [V3] 名前付き・ネスト可能な側枝会話。既存classic版`/tangent`とは別仕様（v2.16.0）
- [36. Cloud Sessions](36_CloudSessions.md) 🆕 — マネージドクラウドサンドボックスでのセッション実行（プレビュー、v2.17.0）
- [38. v2.19 新機能](38_v219NewFeatures.md) 🆕 — サブエージェントタイムアウト・Spec Reviewマウス対応（v2.19.0）
- [39. v2.20 新機能](39_v220NewFeatures.md) 🆕 — [V3] 全画面 Spec 実行・`/powers`、Preserve scrollback（v2.20.x）
- [40. v2.21 新機能](40_v221NewFeatures.md) 🆕 — [V3] セッションダッシュボード（`/sessions`）・設定パネル（`/config`）・クラウド設定適用、`--v2`（v2.21.x）
- [42. v2.23 新機能](42_v223NewFeatures.md) 🆕 — `/model` の推論設定（`/effort` のレガシー化）・[V3] リポジトリ接続前のクラウドセッション（v2.23.x）
- [44. v2.25 新機能](44_v225NewFeatures.md) 🆕 — Powers のインストール／アンインストール・[V3] `SessionEnd` Hook（v2.25.0）
- [45. v2.26 新機能](45_v226NewFeatures.md) 🆕 — [V3] Workflows（v2.26.x）
- [46. v2.27 新機能](46_v227NewFeatures.md) 🆕 — [V3] Workflows: sub-agent tool・保存済みプロンプトのコマンド化・`/tangent merge`・モデルフォールバック（v2.27.x）
- [47. v2.28 新機能](47_v228NewFeatures.md) 🆕 — Classic の対話セッションからの 3.0 切替提案・[V3] Hook のツールカテゴリ一致・⚠️ Workflows による委譲の一貫化（v2.28.0）
- [48. v2.29 新機能](48_v229NewFeatures.md) 🆕 — [V3] Memory・`kiro-cli agent upgrade <dir>`・⚠️ V3 の ACP サインインと MCP の挙動変更（v2.29.x）
- [49. v2.30 新機能](49_v230NewFeatures.md) 🆕 — ⚠️ チャット開始時の V3 切替提案（V3 は 10 月末に CLI 3.0 の既定になる）・[V3] モデルフォールバック通知（v2.30.0）
- [50. v2.31 新機能](50_v231NewFeatures.md) 🆕 — [V3] ローカルコマンドサンドボックス（`/sandbox`）・ローカル autonomous モード（`/autonomous`）（v2.31.x）
- [51. v2.32 新機能](51_v232NewFeatures.md) 🆕 — [V3] 書き込み承認でのフォルダ許可・非対話実行のクラウドセッション・Workflow の拡張（v2.32.0）
- [52. v2.33 新機能](52_v233NewFeatures.md) 🆕 — [V3] ワークスペースの信頼確認・Workflow の計画承認ツリー・V3 のモデルフォールバック（v2.33.0）
- [53. v2.34 新機能](53_v234NewFeatures.md) 🆕 — [V3] MCP elicitation・Workflow の起動方針（Workflow use）と計画の修正・Memory の削除・`/model edit`（v2.33.1・v2.34.0）
- [54. v2.35〜v2.37 新機能](54_v237NewFeatures.md) 🆕 — [V3] Approve for me・⚠ V2 エージェントの起動時の自動アップグレードが既定で有効（v2.36.0・v2.37.0）
- [55. v3.0 新機能](55_v30NewFeatures.md) 🆕 — ⚠ V3 が対話型の既定のハーネスに・Classic インターフェース／デスクトップアプリ／オートコンプリートの廃止（v3.0.0）
- [56. v3.1〜v3.3 新機能](56_v33NewFeatures.md) 🆕 — `PreCompact`・`PostCompact` Hook・セッションのクレジット表示・Output details・`/diagram`・`/copy N`・自動 compaction の閾値（v3.1.0〜v3.3.0）
- [57. v3.4〜v3.8 新機能](57_v34NewFeatures.md) 🆕 — `updatedInput`・`PermissionRequest`・`SubagentStop`・`UserPromptSubmit` Hook・`/recap`・`/compact` への指示・MCP のスキル・Approve for me の有効化・V3 のヘッドレス実行（v3.4.0〜v3.8.0）
- [58. v3.8.1〜v3.10 新機能](58_v310NewFeatures.md) 🆕 — Kiro reviewer (Preview)（`/review`）・バックグラウンドジョブ（`Ctrl+B`・Jobs monitor）・Power の Hook（`hooks.json`）・compaction の Hook の `matcher`・Spec mode の変更（v3.8.1〜v3.10.0）
- [59. v3.11〜v3.13 新機能](59_v313NewFeatures.md) 🆕 — kmux（`kiro-cli kmux`）・Approve for me の確認条件・`SessionStart`／`SessionEnd` Hook のセッションの種類の選択・Post Tool Use Hook の `systemMessage`（v3.11.0〜v3.13.0）
- [60. v3.14 新機能](60_v314NewFeatures.md) 🆕 — kmux のレイアウトを Kiro に頼む（`kiro-cli kmux` の `layout`・`show`・`tab new`）・セッション間のメッセージの承認・Windows の kmux の条件（`KMUX off:`）・kmux のキーボードとマウスの操作（v3.14.0）

### 📁 コンテキスト・知識管理
- [07. Skills](07_Skills.md) — Progressive Context Loading
- [10. Conversation Compaction](10_ConversationCompaction.md) — 会話履歴の圧縮
- [24. @file references](24_FileReferences.md) 🆕 — チャット入力でのファイル/ディレクトリ即時参照
- [46. v2.27 新機能](46_v227NewFeatures.md) 🆕 — Steering の `#[[file:...]]`・`#[[folder:...]]` によるライブコンテキスト（v2.27.0）
- [48. v2.29 新機能](48_v229NewFeatures.md) 🆕 — [V3] Memory（チャットセッションをまたぐコンテキスト）（v2.29.0）
- [53. v2.34 新機能](53_v234NewFeatures.md) 🆕 — [V3] `/memories` からの Memory の削除（`Ctrl+D`）（v2.34.0）

### 📂 ファイル操作・編集
- [05. Grep / Glob Tools](05_GrepGlob.md) — 高速検索ツール
- [08. Custom Diff Tools](08_CustomDiffTools.md) — 外部 Diff ツール統合
- [09. AST Pattern Tools](09_ASTPatternTools.md) — 構文木ベースのリファクタリング

### 🧠 コード理解・LSP
- [01. LSP（Code Intelligence）](01_LSP.md) — Language Server Protocol 統合

### 💾 セッション・履歴管理
- [04. Multi-Session](04_MultiSession.md) — 複数セッション管理
- [21. v2.4 New Commands](21_v24NewCommands.md) — `/rewind`（会話巻き戻し）
- [29. v2.7 New Commands](29_v27NewCommands.md) 🆕 — enriched `/rewind` preview（v2.7.0）
- [41. v2.22 新機能](41_v222NewFeatures.md) 🆕 — [V3] `/sessions` の再設計（v2.22.x）
- [43. v2.24 新機能](43_v224NewFeatures.md) 🆕 — [V3] `/sessions` の Filter・Sort・Group（v2.24.x）

### 🎨 UI/UX・補完
- [18. Terminal UI](18_TerminalUI.md) — V2 TUI、テーマ、Crew Monitor
- [21. v2.4 New Commands](21_v24NewCommands.md) — `/effort`、`/settings`
- [25. Auto Complete](25_AutoComplete.md) 🆕 — ドロップダウン + インライン補完（⚠ 3.0.0 で廃止）
- [27. Thinking Display](27_ThinkingDisplay.md) 🆕 — 推論のリアルタイム表示（v2.5.0）
- [28. v2.6 New Commands](28_v26NewCommands.md) 🆕 — `/transcript save`・`/title`・`--effort`・自動永続化（v2.6.0）
- [29. v2.7 New Commands](29_v27NewCommands.md) 🆕 — Queue Steering（Ctrl+S）・`/settings` UI統一（v2.7.0）
- [37. Voice Mode](37_VoiceMode.md) 🆕 — オンデバイス音声認識によるプロンプト入力（v2.18.0）
- [39. v2.20 新機能](39_v220NewFeatures.md) 🆕 — Preserve scrollback と [V3] 全画面 Spec 実行・`/powers`（v2.20.x）
- [40. v2.21 新機能](40_v221NewFeatures.md) 🆕 — 設定メニューのキーボード統一・スピナー文言カスタマイズ・端末履歴保持の既定化（v2.21.x）
- [41. v2.22 新機能](41_v222NewFeatures.md) 🆕 — `/fullscreen`（V2・V3）（v2.22.x）
- [44. v2.25 新機能](44_v225NewFeatures.md) 🆕 — [V3] Output style・fullscreen のスクロール速度（v2.25.0）
- [45. v2.26 新機能](45_v226NewFeatures.md) 🆕 — ⚠️ Classic の非推奨通知（v2.26.x）
- [47. v2.28 新機能](47_v228NewFeatures.md) 🆕 — Full Screen の Copy on select・アクティビティトレイの拡張（v2.28.0）
- [49. v2.30 新機能](49_v230NewFeatures.md) 🆕 — スクリーンリーダー対応（`/settings display`）（v2.30.0）
- [50. v2.31 新機能](50_v231NewFeatures.md) 🆕 — Mermaid 図のチャット内描画（v2.31.1）
- [51. v2.32 新機能](51_v232NewFeatures.md) 🆕 — [V3] 出力スタイル 3 種・OSC 7501 による端末のプログラム状態（v2.32.0）
- [55. v3.0 新機能](55_v30NewFeatures.md) 🆕 — ⚠ Classic インターフェースの廃止（起動時に V3 を提案）・インラインのオートコンプリートの廃止（v3.0.0）
- [56. v3.1〜v3.3 新機能](56_v33NewFeatures.md) 🆕 — Output details・Mermaid 図の全画面ビューア（`/diagram`）・`/copy N`・Session recap（v3.1.0〜v3.3.0）
- [57. v3.4〜v3.8 新機能](57_v34NewFeatures.md) 🆕 — `/recap`・通知の設定（Notifications）・ツール呼び出しの台帳・保持される fullscreen・端末の再起動後の再開（OSC 7577）（v3.6.0・v3.7.0）
- [58. v3.8.1〜v3.10 新機能](58_v310NewFeatures.md) 🆕 — `!` のライブターミナルカード（`Ctrl+\`）・`chat.mouseCapture`・ダブルクリック／トリプルクリックのコピー・`/model` のピッカーの再設計・tmux と GNU screen での操作（v3.8.1〜v3.10.0）
- [59. v3.11〜v3.13 新機能](59_v313NewFeatures.md) 🆕 — `/theme` とテーマファイル・端末のタイトル・クリックできるリンク・fullscreen の SSH／tmux 向けの差分の再描画・`welcome.tips`（v3.11.0〜v3.13.0）
- [60. v3.14 新機能](60_v314NewFeatures.md) 🆕 — `christmas` テーマ・端末 UI の起動の高速化・テキスト選択中の `Ctrl+C`・kmux のサイドバーのキー操作（v3.14.0）

### 🔒 セキュリティ・権限
- [11. URL Permissions](11_URLPermissions.md) — `web_fetch` の URL 権限細粒度制御
- [17. Granular Tool Trust](17_GranularToolTrust.md) — Shell 4段階・Read/Write 3段階の信頼スコープ
- [43. v2.24 新機能](43_v224NewFeatures.md) 🆕 — [V3] `/tools trust-all`・⚠️ プロジェクト `.env` の自動読み込み廃止（v2.24.x）
- [45. v2.26 新機能](45_v226NewFeatures.md) 🆕 — [V3] Hook・LSP・MCP・shell の承認チェック強化（v2.26.0）
- [46. v2.27 新機能](46_v227NewFeatures.md) 🆕 — `~/.kiro` の所有者限定アクセス（v2.27.0）
- [50. v2.31 新機能](50_v231NewFeatures.md) 🆕 — [V3] ローカルコマンドサンドボックス・autonomous モード・⚠️ 保存済み `sandbox.json` のヘッドレス実行への適用（v2.31.0）
- [51. v2.32 新機能](51_v232NewFeatures.md) 🆕 — [V3] 書き込み承認でのフォルダ許可と承認スコープの表示（v2.32.0）
- [52. v2.33 新機能](52_v233NewFeatures.md) 🆕 — [V3] ワークスペースの信頼確認・🔒 サンドボックスのネットワーク規則と Windows の hook コマンドの修正（v2.33.0）
- [53. v2.34 新機能](53_v234NewFeatures.md) 🆕 — [V3] `--trust-workspace`（信頼確認を 1 回の起動だけ省略）・ツール承認の選択肢の並び・解析できない shell コマンドの拒否（v2.34.0）
- [54. v2.35〜v2.37 新機能](54_v237NewFeatures.md) 🆕 — [V3] Approve for me（`/permissions` の Policies）・サブコマンド単位の承認ルール（`git stash *`）・root／Administrator 起動の警告・`kiro-cli agent upgrade` の権限の警告（v2.35.0・v2.36.0）
- [56. v3.1〜v3.3 新機能](56_v33NewFeatures.md) 🆕 — アップグレード時の許可ルールの縮小（`unconvertible-pattern`）・MCP の状態を所有者のみに（v3.1.0・v3.3.0）
- [57. v3.4〜v3.8 新機能](57_v34NewFeatures.md) 🆕 — `PermissionRequest` Hook・`UserPromptSubmit` Hook によるプロンプトの拒否・`/sandbox` の `fsMode` と組織の設定・`cli_v2.enabled`・Approve for me の有効化（v3.4.0〜v3.7.0）
- [58. v3.8.1〜v3.10 新機能](58_v310NewFeatures.md) 🆕 — シェルの変数と権限ルール・サンドボックスでの Kiro のフォルダの保護・ワイルドカードの read deny・ACP の `--workspace-trust`・V2 の `use_aws` の制限（v3.8.1〜v3.10.0）
- [59. v3.11〜v3.13 新機能](59_v313NewFeatures.md) 🆕 — 信頼しないヘッドレス実行（`--workspace-trust=untrusted`）・ACP クライアントへのサンドボックスの適用・macOS／Windows のサンドボックスの強化・Approve for me の確認条件（v3.11.0〜v3.13.0）
- [60. v3.14 新機能](60_v314NewFeatures.md) 🆕 — セッション間のメッセージの承認・Windows の kmux の条件・サブエージェントの Hook・Linux のサンドボックスのエラーの案内（v3.14.0）

### 🔌 統合（IDE/MCP/CI/CD/認証）
- [12. Remote Authentication](12_RemoteAuth.md) — SSH/SSM/コンテナ認証
- [13. Agent Client Protocol (ACP)](13_ACP.md) — JetBrains/Zed 統合
- [15. Exit Codes for CI/CD](15_ExitCodes.md) — CI/CD 用構造化終了コード（v2.27.1 で終了コード 4）
- [16. v2 Major Update](16_v2MajorUpdate.md) — Windows 11 / Headless Mode
- [19. Tool Search](19_ToolSearch.md) — MCP ツールのオンデマンドロード
- [26. Agent Toolkit for AWS](26_AgentToolkitForAWS.md) 🌟 — AWS 公式 MCP Server + Skills + Plugins
- [32. MCP OAuth 認証管理](32_MCPOAuthManagement.md) 🆕 — リモート MCP の OAuth 再認証コマンド・事前登録アプリ対応（v2.11.0/v2.12.0）
- [48. v2.29 新機能](48_v229NewFeatures.md) 🆕 — ⚠️ [V3] ACP のサインイン既定（`--auth-method=client`）・[V3] MCP サーバーの起動と環境（v2.29.0）
- [50. v2.31 新機能](50_v231NewFeatures.md) 🆕 — [V3] MCP ツールのオンデマンド読み込み・⚠️ `KIRO_HOME` の V3 全体への拡張（v2.31.0）
- [51. v2.32 新機能](51_v232NewFeatures.md) 🆕 — [V3] 非対話実行の `--cloud`／`--repo`・組織 MCP レジストリの OAuth 設定（v2.32.0）
- [53. v2.34 新機能](53_v234NewFeatures.md) 🆕 — [V3] MCP elicitation（MCP ツールがフォームやリンクで入力を求める）・`kiro-cli mcp add --agent` の修正（v2.33.1・v2.34.0）
- [54. v2.35〜v2.37 新機能](54_v237NewFeatures.md) 🆕 — ACP クライアントのターミナルでのサインイン（v2.37.0）・`acp.agentEngine`（v2.36.0）・[V3] 組織の MCP と Web ツールの設定への追従と、レジストリが隠した MCP サーバーの表示（v2.35.0）
- [55. v3.0 新機能](55_v30NewFeatures.md) 🆕 — ⚠ ACP が既定で V3 で始まる（例外あり）・`kiro-cli doctor` などの廃止・デスクトップアプリからの移行（v3.0.0）
- [56. v3.1〜v3.3 新機能](56_v33NewFeatures.md) 🆕 — クライアント登録なしの MCP サインイン（CIMD）・`KIRO_DEFAULT_SETTINGS`（v3.1.0〜v3.3.0）
- [57. v3.4〜v3.8 新機能](57_v34NewFeatures.md) 🆕 — MCP の組織サインイン（`kiro-cli mcp idp`）・`auth.portalUrl`・VPC のクラウドセッション・MCP サーバーのスキル・`.agents/skills`（v3.4.0〜v3.7.1）
- [58. v3.8.1〜v3.10 新機能](58_v310NewFeatures.md) 🆕 — MCP サーバーごとの OAuth サインイン・`oauth.issuer`・ACP の `--workspace-trust`・アップグレードしたエージェントのファイルパス規則（v3.8.1〜v3.10.0）
- [59. v3.11〜v3.13 新機能](59_v313NewFeatures.md) 🆕 — 組織の ID プロバイダーでのデバイスサインイン・MCP App のビュー・MCP の時間切れ（`requestTimeout`）・`oauthScopes`・`oauth.resource`（v3.11.0〜v3.13.0）
- [60. v3.14 新機能](60_v314NewFeatures.md) 🆕 — `oauthScopes` だけでの Microsoft Entra ID のサインイン・ヘッドレスのクレジットと経過時間・`KIRO_CLI_CLIENT_APPLICATION`・`kiro-cli chat --cloud --repo`（v3.14.0）

### 💰 使用量・課金
- [06. /usage コマンド](06_UsageCommand.md) — 契約プラン・月間使用量

> **🔎 リファレンス（辞書）が必要な時は**: [04_reference/](../04_reference/README.md) を参照（Settings / Slash Commands / CLI Commands / Built-in Tools）

## 📋 機能一覧（リリース情報付き）

| 機能 | リリース | 概要 | 主要機能 |
|------|----------|------|----------|
| **[LSP統合機能（Code Intelligence）](01_LSP.md)** | v1.22.0<br/>（2025-12-11）<br/>v1.24.0更新 | Language Server Protocol統合による高精度コード理解 | v1.22.0: 7言語対応、LSP統合<br/>v1.24.0: 18言語組み込み対応、/code overview |
| **[サブエージェント機能（Subagents）](02_Subagents.md)** | v1.23.0<br/>（2025-12-18）<br/>v1.25.0更新<br/>v2.0.0更新<br/>v2.19.0更新 | 複雑なタスクを専門エージェントに委譲し並列実行 | v1.23.0: 自律実行、リアルタイム進捗追跡<br/>v1.25.0: Access Control（availableAgents、trustedAgents）<br/>v2.0.0: タスク依存関係サポート、Crew Monitor<br/>v2.19.0: アイドルタイムアウト（`api.subagentTimeout`） |
| **[Planエージェント機能（Plan Agent）](03_PlanAgent.md)** | v1.23.0<br/>（2025-12-18） | アイデアを構造化された実装計画に変換 | 要件収集、リサーチ分析、実装計画作成、計画引き継ぎ |
| **[マルチセッション機能（Multi-Session Support）](04_MultiSession.md)** | v1.23.0<br/>（2025-12-18） | 複数のチャットセッションを効率的に管理 | セッションピッカー、自動保存、ディレクトリベース管理 |
| **[Grep/Globツール機能（Grep/Glob Tools）](05_GrepGlob.md)** | v1.23.0<br/>（2025-12-18） | 高速なファイル検索を実現する2つのビルトインツール | 正規表現検索、Globパターン検索、.gitignore自動尊重 |
| **[/usage コマンド（使用量・契約プラン確認）](06_UsageCommand.md)** | 仕様変更<br/>（2026-01-01確認時点） | 契約プラン情報と月間使用量を確認するコマンド | プラン表示、使用量可視化、課金情報、オーバーエイジ管理 |
| **[Skills機能（Progressive Context Loading）](07_Skills.md)** | v1.24.0<br/>（2026-01-16）<br/>v1.26.0更新<br/>v2.1.0更新 | 大規模ドキュメント向けの段階的コンテキストロード | v1.24.0: メタデータのみ起動時、本文はオンデマンド、YAMLフロントマター<br/>v1.26.0: .kiro/skills/自動読み込み<br/>v2.1.0: /skill-nameスラッシュコマンドで直接呼び出し |
| **[Custom Diff Tools機能](08_CustomDiffTools.md)** | v1.24.0<br/>（2026-01-16） | 外部Diffツール統合（15種類対応） | delta、difftastic、VS Code等、カスタム引数対応 |
| **[AST Pattern Tools機能（Precise Refactoring）](09_ASTPatternTools.md)** | v1.24.0<br/>（2026-01-16） | 構文木ベースの精密なコード検索・変換 | pattern-search、pattern-rewrite、誤検出排除 |
| **[Conversation Compaction機能](10_ConversationCompaction.md)** | v1.24.0<br/>（2026-01-16） | 会話履歴の圧縮でコンテキストスペースを解放 | 手動・自動実行、重要情報保持、元セッション復帰可能 |
| **[Granular URL Permissions機能](11_URLPermissions.md)** | v1.24.0<br/>（2026-01-16）<br/>v1.25.0更新 | web_fetchツールのURL権限細粒度制御 | v1.24.0: 正規表現パターン、信頼・ブロックパターン<br/>v1.25.0: Enterprise Web Tools Governance |
| **[Remote Authentication機能](12_RemoteAuth.md)** | v1.24.0<br/>（2026-01-16）<br/>v1.25.1更新<br/>v2.1.0更新 | リモートマシンでのGoogle/GitHub認証対応 | v1.24.0: SSH/SSM/コンテナ環境、ポートフォワーディング対応<br/>v1.25.1: Okta/Microsoft Entra ID SSO対応<br/>v2.1.0: Device Flow認証（ポートフォワーディング不要） |
| **[Agent Client Protocol (ACP)](13_ACP.md)** | v1.25.0<br/>（2026-02-04）<br/>v1.26.0更新 | ACP対応エディタでKiroをカスタムエージェントとして使用 | v1.25.0: JetBrains IDEs/Zed統合、JSON-RPC通信、セッション管理<br/>v1.26.0: --agentフラグ、codeツール対応 |
| **[Help Agent](14_HelpAgent.md)** | v1.25.0<br/>（2026-02-04）<br/>v1.26.0更新 | Kiro CLIドキュメントベースの組み込みヘルプ | v1.25.0: 即座に回答、設定ファイル作成、/helpコマンド<br/>v1.26.0: /help --legacy &lt;command&gt; |
| **[Exit Codes for CI/CD](15_ExitCodes.md)** | v1.25.0<br/>（2026-02-04） | CI/CD向け構造化終了コード | コード0/1/3、--require-mcp-startup |
| **[v2.0.0メジャーアップデート](16_v2MajorUpdate.md)** | v2.0.0<br/>（2026-04-13） | v2.0.0がメジャーバージョンアップである理由と3つの柱 | Windows 11対応、Headless Mode、Terminal UIデフォルト化 |
| **[Granular Tool Trust機能](17_GranularToolTrust.md)** | v1.27.0<br/>（2026-03-02） | ツール使用時の信頼スコープ段階的制御 | Shell 4段階、Read/Write 3段階、インタラクティブピッカー |
| **[Terminal UI機能](18_TerminalUI.md)** | v1.28.0<br/>（2026-03-20）<br/>v2.0.0デフォルト化<br/>v2.19.0更新 | 新ターミナルUIインターフェース | スラッシュコマンド、キーボードショートカット、Crew Monitor、テーマ、Spec review screenマウス対応 |
| **[Tool Search機能](19_ToolSearch.md)** | v2.1.0<br/>（2026-04-24） | MCPツールのオンデマンドロード | BM25キーワードマッチング、設定3項目、tool_searchツール |
| **[Kiro guide agent](20_GuideAgent.md)** | v1.29.7<br/>（2026-04-10） | TUI専用オンボーディング・ヘルプ用組み込みエージェント | /guideコマンド、機能紹介、設定支援 |
| **[v2.4新コマンド（/rewind, /effort, /settings）](21_v24NewCommands.md)** | v2.4.0<br/>（2026-05-20） | 会話巻き戻し、推論レベル制御、統合設定メニュー | /rewind、/effort（5段階）、/settings（theme/keybindings/terminal）、per-model defaults |
| **[Smart Hooks](22_Hooks.md)** 🆕 | Q CLI由来<br/>v1.29.6<br/>（2026-04-13公式公開） | エージェントライフサイクルにシェルコマンドを差し込む拡張機構 | 5種類の Hook Types（AgentSpawn/UserPromptSubmit/PreToolUse/PostToolUse/Stop）、Tool Matching、Caching、Timeout |
| **[Agent Steering](23_Steering.md)** 🆕 | Q CLI由来<br/>v1.20.0継承<br/>（2026-01-08公式公開） | プロジェクト規約・コーディング標準・アーキテクチャパターンを永続化 | 3スコープ（global/project/scoped）、Foundational 3 files、AGENTS.md標準対応、Custom Agents併用 |
| **[@file references（File References）](24_FileReferences.md)** 🆕 | v1.26.0<br/>（2026-02-12） | チャット入力で `@file` `@directory` を介してファイル/ディレクトリ内容を即時参照 | 解決順序（Prompts→Files→Directories）、Tab補完、Manage Prompts、4アプローチ比較 |
| **[Auto Complete](25_AutoComplete.md)** 🆕 | Q CLI由来<br/>v2.0.0で再統合<br/>（公式公開 2025-11-16） | ⚠ 3.0.0 で廃止: ターミナル AI 補完（ドロップダウン + インライン候補） | Autocomplete Dropdown Menu、Inline Suggestions（ghost text）、数百ツール対応、テーマ、ARN カスタマイズ |
| **[Agent Toolkit for AWS](26_AgentToolkitForAWS.md)** 🌟 | 2026-05-06 GA<br/>（AWS 公式製品） | AI エージェントが AWS で安全・効果的に動作するための公式ツールキット | 4 コンポーネント（MCP Server/Skills/Plugins/Rules files）、主要4ツール（call_aws/search_documentation/read_documentation/run_script）、IAM コンテキストキー、CloudWatch メトリクス、AWS Labs MCP 後継 |
| **[Thinking Display（推論のリアルタイム表示）](27_ThinkingDisplay.md)** 🆕 | v2.5.0<br/>（2026-05-29） | エージェントの推論プロセスをリアルタイム表示（既定有効） | chat.showThinking（既定 true）、/settings display > Show thinking、Adaptive Thinking との違い |
| **[v2.6新コマンド（/transcript save, /title, --effort）](28_v26NewCommands.md)** 🆕 | v2.6.0<br/>（2026-06-05） | 会話エクスポート・端末タイトル・起動時effort・設定の自動永続化 | /transcript save（md/plain/json）、/title、--effort 起動フラグ、/model・/effort 自動永続化、/knowledge update（全KB一括） |
| **[v2.7新コマンド（/goal, Queue Steering, enriched /rewind）](29_v27NewCommands.md)** 🆕 | v2.7.0<br/>（2026-06-12） | 自律ループ実行・ターン中介入・/rewind preview拡張・設定追加 | /goal（5反復既定/--max、自己検証ループ）、Queue Steering（Ctrl+S で steer/queue 切替）、enriched /rewind preview、chat.terminalTitle 設定、/settings UI統一・theme Custom ウィザード化 |
| **[v2.8 / V3プレビュー（CLI v3 Early Access）](30_v28V3Preview.md)** 🆕 | v2.8.0<br/>（2026-06-17）<br/>v2.8.1更新 | CLI v3 Early Access（`--v3`）と統一エンジン・仕様駆動開発のプレビュー | `--v3` オプトイン、統一エンジン、4本柱（Spec / permissions.yaml / Hooks / タグ Agent設定）、Breaking changes・Known gaps、v2.8.1 で MCP OAuth / spec 表示の改善 |
| **[v2.10 設定ホットリロード & リソース継承制御](31_v210ConfigHotReload.md)** 🆕 | v2.10.0<br/>（2026-06-26） | MCP・エージェント設定のホットリロードと既定リソース継承制御（オプトアウト設定） | 設定ホットリロード（file watcher、変更サーバーのみ再起動、会話コンテキスト保持）、`chat.disableInheritingDefaultResources`（Boolean / 既定 false、組み込みは常に継承） |
| **[MCP OAuth 認証管理・事前登録アプリ対応](32_MCPOAuthManagement.md)** 🆕 | v2.12.0<br/>（2026-07-09）<br/>v2.11.0 認証管理コマンド | リモート MCP サーバーの OAuth 認証を制御し、事前登録アプリに対応 | v2.11.0: `/mcp auth`・`/mcp cancel-auth`・`/mcp logout`＋パネルショートカット（^A/^X/^R）<br/>v2.12.0: `clientSecret`・`redirectUri` フルURL・カスタム `clientId` 時 DCR スキップ |
| **[v2.13 Introspect サブエージェント・グローバル hooks](33_v213IntrospectGlobalHooks.md)** 🆕 | v2.13.0<br/>（2026-07-17） | [V3] Kiro 機能説明の組み込みサブエージェントと、全ワークスペースへ自動適用される hooks | [V3] Introspect サブエージェント（カスタム agent/hooks/steering 作成支援）、[V3] グローバル hooks（`~/.kiro/hooks/`）、モデル拒否エラーのスクロールバック表示化・レート制限エラー永続化 |
| **[v2.14 /upgrade-agent（V2 → V3 エージェント設定移行）](34_v214UpgradeAgent.md)** 🆕 | v2.14.0<br/>（2026-07-22） | [V3] V2 のカスタムエージェント設定を V2/V3 両対応の universal 形式へ変換 | `/upgrade-agent run`（`.kiro/agents/`・`~/.kiro/agents/` をスキャンし選択変換、`.json.bak` バックアップ）、`/upgrade-agent diagnostics`（変換警告 8 種）、[V3] 自動ストリームリトライ、待機中の機能ヒント |
| **[v2.16 Tangent（V3側枝会話）](35_v216Tangent.md)** 🆕 | v2.16.0<br/>（2026-07-31） | [V3] 名前付き・ネスト可能な側枝会話。既存classic版`/tangent`とはコマンド名は同じだが仕様が異なる別機能 | `/tangent`（ルートで自動命名分岐）、`/tangent <name>`（名前付き分岐・切替）、`/tangent ls`（ビジュアルピッカー）、`/tangent root`（メイン会話へ復帰）、ネスト可能 |
| **[Cloud Sessions（クラウドセッション・プレビュー）](36_CloudSessions.md)** 🆕 | v2.17.0<br/>（2026-08-11）<br/>v2.18.0更新 | マネージドクラウドサンドボックスで Kiro agent harness を実行。IDE/CLI/Web/Mobile 全サーフェスが同一セッションにアタッチ可能 | `--cloud`・`--repo`・`--resume-id` によるセッション作成・再開、切断後もエージェント継続動作<br/>v2.18.0: 既定オプトイン化（破壊的変更） |
| **[Voice Mode（音声入力）](37_VoiceMode.md)** 🆕 | v2.18.0<br/>（2026-08-12） | オンデバイス音声認識（Whisper）によるプロンプト入力 | `/voice`・`Ctrl+O`・`Space`長押しで録音、クラウド送信なし、`--continuous`、リモート音声サーバー（`voice-serve`／`voice-cloud-setup`） |
| **[v2.19 新機能](38_v219NewFeatures.md)** 🆕 | v2.19.0<br/>（2026-08-19） | サブエージェントのアイドルタイムアウトとSpec review screenのマウス対応 | `api.subagentTimeout`（既定3600秒）、Spec review screenのマウス対応（スクロール/クリック、`m`キー）、[V3] session resume AI生成タイトル要約、[V3] MCP protocol revision対応 |
| **[v2.20 新機能](39_v220NewFeatures.md)** 🆕 | v2.20.0<br/>（2026-08-26）<br/>v2.20.1更新 | [V3] 全画面 Spec タスク実行、Preserve scrollback、インストール済み Powers の表示 | `/spec run` の全画面ビュー・リアルタイム進捗・実行前スコープ選択、`/settings display` の Preserve scrollback、[V3] `/powers` |
| **[v2.21 新機能](40_v221NewFeatures.md)** 🆕 | v2.21.0<br/>（2026-09-01）<br/>v2.21.1〜v2.21.4更新 | [V3] セッションダッシュボード・設定パネル・ローカルセッションへのクラウド設定適用、単一実行のハーネス選択 | `/sessions`・`kiro-cli chat --sessions`（V3限定、検索範囲は `chat.sessionDashboard.indexResponses`）、`/config`（local/cloud/both 識別）、`--v2` フラグ、`chat.enableCustomSpinnerVerbs`／`chat.spinnerVerbs`、`chat.preserveScrollback` の既定が `true` へ |
| **[v2.22 新機能](41_v222NewFeatures.md)** 🆕 | v2.22.0<br/>（2026-09-16）<br/>v2.22.1更新 | 専用画面でのチャットと V3 セッションダッシュボードの再設計 | `/fullscreen`（V2・V3、TUI・Lite）、Start fullscreen（実機キー `chat.startFullscreen`、公式未掲載）、[V3] `/sessions` の操作部分離・ソート記憶、大きなツール結果の保存（V3）、`KIRO_SKIP_BINARY_PINNING` |
| **[v2.23 新機能](42_v223NewFeatures.md)** 🆕 | v2.23.0<br/>（2026-09-21）<br/>v2.23.1更新 | `/model` への推論設定の統合と、リポジトリ接続前のクラウドセッション | `/model` の Thinking・Effort、V2 の引数なし `/effort` がレガシー化、[V3] `kiro-cli --cloud` → `/repo`、作業時間の表示、`/sessions` のメインセッション絞り込み |
| **[v2.24 新機能](43_v224NewFeatures.md)** 🆕 | v2.24.0<br/>（2026-09-23）<br/>v2.24.1更新 | セッション全体のツール承認・環境の分離 | [V3] `/tools trust-all`、[V3] `/sessions` の Filter・Sort・Group（`chat.sessionDashboard.scope`）、⚠️ プロジェクト `.env` の自動読み込み廃止、[V2] 画像の自動縮小・再試行 |
| **[v2.25 新機能](44_v225NewFeatures.md)** 🆕 | v2.25.0<br/>（2026-09-28） | Powers の管理・V3 Output style・fullscreen のスクロール速度・`SessionEnd` Hook | [V3] `/powers install`・`/powers uninstall`、`kiro-cli powers install`・`uninstall`、[V3] Output style（`chat.outputStyle`）、Scroll speed（実機キー `chat.fullscreenWheelRows`、公式未掲載）、[V3] `SessionEnd` |
| **[v2.26 新機能](45_v226NewFeatures.md)** 🆕 | v2.26.0<br/>（2026-09-30）<br/>v2.26.1更新 | Workflows と Classic の非推奨化 | [V3] Workflows（`chat.enableWorkflows`、`/workflow`）、⚠️ Classic の非推奨通知、[V3] 承認チェック強化 4 点、[V3] OS 証明書ストアの既定信頼 |
| **[v2.27 新機能](46_v227NewFeatures.md)** 🆕 | v2.27.0<br/>（2026-10-01）<br/>v2.27.1更新 | Workflows の委譲設定・Steering のライブコンテキスト・保存済みプロンプトのコマンド化 | [V3] Workflows: sub-agent tool（`chat.enableMainAgentSubagentTool`）、`#[[file:...]]`・`#[[folder:...]]`、[V3] `/prompt-name`、⚠️ [V3] `todo_list` 廃止、`/tangent merge`・`/model fallback`（V1・V2）・⚠️ 終了コード 4（v2.27.1） |
| **[v2.28 新機能](47_v228NewFeatures.md)** 🆕 | v2.28.0<br/>（2026-10-05） | Classic の対話セッションからの 3.0 切替提案、[V3] Hook のツールカテゴリ一致、Workflows による委譲の一貫化 | **Switch to 3.0 and upgrade my agent configs**（断ると約 1 週間ごとに再通知）、[V3] Hook が shell・read・write などのカテゴリ／特定の MCP サーバー・ツールで一致、⚠️ `Workflows: sub-agent tool` の設定行を廃止（保存済みの値は動作に影響しない）、作業中も開く `/model`・`/effort` のピッカー、Full Screen の Copy on select |
| **[v2.29 新機能](48_v229NewFeatures.md)** 🆕 | v2.29.0<br/>（2026-10-09）<br/>v2.29.1更新 | [V3] Memory、ディレクトリ単位のエージェントアップグレード、V3 の ACP・MCP の挙動変更 | [V3] Memory（`/memories` の `read & write`／`read only`／`off`）、`kiro-cli agent upgrade <dir>`（`--dry-run`・`--no-backup`）、⚠️ [V3] ACP は既定で Kiro CLI のログイン（`--auth-method=client`）、⚠️ [V3] MCP サーバーの起動と環境、V2 TUI の Hook グループ・`tool_tags`、🔒 Classic `fs_write` のシンボリックリンク、v2.29.1: MCP OAuth の issuer 対応 |
| **[v2.30 新機能](49_v230NewFeatures.md)** 🆕 | v2.30.0<br/>（2026-10-12） | チャット開始時の V3 切替提案（V3 は 10 月末に CLI 3.0 の既定になる）とモデル切替の通知 | **Switch to V3 and upgrade my configs**（V3 を既定として保存・エージェントの自動アップグレードを有効化・設定の移行を開始）、[V3] モデルが切り替わったときの transcript 通知、アップグレード済みエージェントの権限更新と V2 権限の保持、スクリーンリーダー対応（`/settings display`）、Classic・V2 の Knowledge 検索の修正 |
| **[v2.31 新機能](50_v231NewFeatures.md)** 🆕 | v2.31.0<br/>（2026-10-13）<br/>v2.31.1更新 | [V3] ローカルコマンドサンドボックスと autonomous モード、`KIRO_HOME` の V3 全体への拡張 | [V3] `/sandbox`（shell コマンドと子プロセスを OS のサンドボックス内に置く）、[V3] `/autonomous on`、[V3] MCP ツールのオンデマンド読み込み、⚠️ `KIRO_HOME` が V3 のグローバル設定・サインイン・セッション・エージェント状態に適用、⚠️ 保存済み `sandbox.json` が V3 ヘッドレス実行に適用（`--sandbox`）、v2.31.1: Mermaid 図のチャット内描画 |
| **[v2.32 新機能](51_v232NewFeatures.md)** 🆕 | v2.32.0<br/>（2026-10-15） | [V3] 書き込み承認でのフォルダ許可、非対話実行のクラウドセッション、Workflow の拡張 | [V3] フォルダ単位の書き込み承認と承認スコープの表示、[V3] 非対話実行の `--cloud`／`--repo`、[V3] Workflow の計画プレビューと平易な言葉での変更、⚠️ [V3] Workflow の review loop は 2 回の却下で一時停止・ステップのセッションはタスクで開く、[V3] 出力スタイル 3 種、OSC 7501 の端末プログラム状態（`KIRO_NO_PROGRAM_STATUS`）、⚠️ V2 のサブエージェントがモデルフォールバック設定に従う |
| **[v2.33 新機能](52_v233NewFeatures.md)** 🆕 | v2.33.0<br/>（2026-10-20） | [V3] ワークスペースの信頼確認、Workflow の計画承認ツリー、V3 のモデルフォールバックの設定 | [V3] hooks・agents・MCP サーバー・steering・workflows・言語サーバー設定の読み込み前のワークスペース信頼確認（非対話実行と V1・V2 は対象外）、[V3] Workflow の計画承認ステップツリー・PR ウォッチ（コンフリクト・失敗チェック・スレッド）、V2 の `grep` の並列スキャン、Mermaid のサブグラフ（V2／V3 の適用範囲は未確認）、🔒 [V3] サンドボックスのネットワーク規則のホスト名の大文字小文字・Windows の hook コマンド |
| **[v2.34 新機能](53_v234NewFeatures.md)** 🆕 | v2.34.0<br/>（2026-10-23）<br/>v2.33.1含む | [V3] MCP elicitation、Workflow の起動方針（Workflow use）と計画の修正、Memory の削除、`/model edit` | [V3] MCP ツールがフォームやリンクで入力を求める、⚠ [V3] Workflows は依頼したときだけ開始（v2.33.1）、`chat.workflowLaunch`（Only when asked／Only for large tasks／As much as possible）、[V3] 計画承認への変更案の入力、[V3] `/memories` で `Ctrl+D` による削除、`/model edit`（V2／V3 の適用範囲は未確認）、[V3] `--trust-workspace`、🔒 [V3] HTTP の MCP サーバーは同一オリジンのリダイレクトだけに従う |
| **[v2.35〜v2.37 新機能](54_v237NewFeatures.md)** 🆕 | v2.37.0<br/>（2026-10-30）<br/>v2.35.0・v2.36.0<br/>v2.34.1〜v2.37.1のパッチ含む | [V3] Approve for me、V2 エージェントの起動時の自動アップグレード（既定で有効）、ACP のサインインとエンジン選択、root／Administrator 起動の警告 | [V3] `/permissions` の Policies で **approve for me**（`evaluate` 効果・ワークスペース単位）、[V3] サブコマンド単位の承認ルール（`git stash *`）、`kiro-cli agent upgrade` の権限の警告、⚠ [V3] `chat.enableAutoAgentUpgrade` 未設定でも V3 の起動時に V2 エージェントをアップグレード（`.json.bak` を作成）、`acp.agentEngine`（`v1`／`v2`／`v3`）、ACP クライアントのターミナルでのサインイン（**Log in to Kiro**）、`app.warnOnElevatedPrivileges`、`KIRO_RUNTIME_DIR`、Mermaid のノードの形状と入れ子の subgraph、fullscreen で長い回答の上端のプロンプト行から戻る、[V3] レジストリが隠した MCP サーバーを `/mcp` に表示 |
| **[v3.0 新機能](55_v30NewFeatures.md)** 🆕 | v3.0.0<br/>（2026-11-03） | ⚠ V3 が対話型の既定のハーネスに、Classic インターフェース・デスクトップアプリ・オートコンプリートの廃止 | V3 が対話型の既定（ヘッドレスは `--trust-all-tools` のとき V3、ACP は新しいクライアントが V3）、初回起動の選択プロンプト（**Continue with V3**／**Stay on V2**）、`--v2`・`--v3`・`chat.agentEngine`、Classic を選ぶ起動への **Continue with V3** の提案、`kiro-cli` 単一バイナリ、`autocomplete`・`inline`・`translate`・`theme`・`dashboard` の廃止と `doctor` の案内 |
| **[v3.1〜v3.3 新機能](56_v33NewFeatures.md)** 🆕 | v3.3.0<br/>（2026-11-12）<br/>v3.1.0・v3.2.0<br/>v3.2.1のパッチ含む | `PreCompact`・`PostCompact` Hook、セッションのクレジット表示、Output details、Mermaid 図の全画面ビューア、`/copy N`、自動 compaction の閾値 | `PreCompact`／`PostCompact` Hook、`/usage` と Session credits、`KIRO_DEFAULT_SETTINGS`、Session recap（`chat.enableSessionRecap`）、サブエージェントによる親の Memory の読み取り、`/diagram`（`Ctrl+]`・`chat.keybindings.viewDiagram`）、クライアント登録なしの MCP サインイン（CIMD）、ワークフローのループの上限での選択、**Output details**（`collapsed`・`lean`・`default`・`full`）、`/copy N`・`/copy last N`、`compaction.autoCompactionThreshold`、アップグレード時の許可ルールの縮小 |
| **[v3.4〜v3.8 新機能](57_v34NewFeatures.md)** 🆕 | v3.8.0<br/>（2026-11-30）<br/>v3.4.0〜v3.7.0<br/>v3.6.1・v3.6.2・v3.7.1のパッチ含む | `PreToolUse` の `updatedInput` と `PermissionRequest` Hook、MCP の組織サインイン、VPC のクラウドセッション、`SubagentStop`・`UserPromptSubmit` Hook、MCP サーバーのスキル、`/recap` | `updatedInput`・`PermissionRequest`・`SubagentStop`・`UserPromptSubmit` Hook、`kiro-cli mcp idp`（`--oauth-mode`・`--oauth-client-id`）、`auth.portalUrl`、クラウドセッションの VPC 接続、`/compact <指示>`、`/recap`、**Notifications**（`chat.notificationSound`）、`cli_v2.enabled`、MCP サーバーのスキル（`mcp/<server>::<skill>`）、`.agents/skills`、`/sandbox` の `fsMode`、Approve for me の有効化、`/memories` の同期・取り込み・書き出し・3 つの選択肢（v3.8.0） |
| **[v3.8.1〜v3.10 新機能](58_v310NewFeatures.md)** 🆕 | v3.10.0<br/>（2026-12-08）<br/>v3.8.1・v3.9.0<br/>v3.8.2のパッチ含む | Kiro reviewer (Preview)、バックグラウンドジョブ、Power の Hook、`!` のライブターミナルカード、`chat.mouseCapture`、MCP サーバーごとのサインイン | `/review`（`new [base branch]`）、`Ctrl+B`・Jobs monitor・`chat.enableAutoBackground`、Agent Plugins 1.1 の `hooks.json`、`/model edit`、Spec mode のサブエージェントの削減、`PreCompact`／`PostCompact` の `matcher`、`oauth.issuer`、`kiro-cli acp --workspace-trust`、サンドボックスでの Kiro のフォルダの保護、`Ctrl+\`、`chat.mouseCapture`・`KIRO_MOUSE_CAPTURE`、シェルの変数の権限ルール、アップグレードしたエージェントのファイルパス規則、V2 の `use_aws` の制限 |
| **[v3.11〜v3.13 新機能](59_v313NewFeatures.md)** 🆕 | v3.13.0<br/>（2026-12-18）<br/>v3.11.0・v3.12.0<br/>v3.11.1・v3.12.1のパッチ含む | kmux、テーマ、組織の ID プロバイダーでのデバイスサインイン、信頼しないヘッドレス実行、Approve for me の確認条件、fullscreen の SSH・tmux 対応 | `kiro-cli kmux`（`Ctrl+Q` 2 回）、`/theme` とテーマファイル、`kiro-cli login --use-device-flow` の組織対応、`--workspace-trust=untrusted`、`approveForMe.breakerConsecutiveSteps`・`approveForMe.breakerTotalBlocks`、`Alt+O` の MCP App のビュー、`requestTimeout`・`oauthScopes`・`oauth.resource`、`SessionStart`／`SessionEnd` Hook のセッションの種類、`KIRO_NO_HYPERLINKS`、`welcome.tips`、ACP クライアントのサンドボックス |
| **[v3.14 新機能](60_v314NewFeatures.md)** 🆕 | v3.14.0<br/>（2026-12-22） | kmux のレイアウトを Kiro に頼む、セッション間のメッセージの承認、Windows の kmux の条件、クリスマステーマ、ヘッドレスのクレジットと経過時間 | `kiro-cli kmux` の `layout`・`show`・`tab new`、`Ctrl+Q` → `e`／`s`、中クリック、New agent session...、`KMUX off:`・`KIRO_HOME`、`christmas` テーマ、`KIRO_CLI_CLIENT_APPLICATION`、`kiro-cli chat --cloud --repo` |

## 🔗 機能間の連携

### 計画から実装への流れ
1. **Planエージェント**で要件を整理し実装計画を作成
2. **サブエージェント**で並列実装を実行
3. **LSP統合**で高精度なコード理解を活用
4. **Grep/Globツール**で効率的なコード探索

### セッション管理
- **マルチセッション機能**で全ての作業履歴を管理
- プロジェクトごとの独立したセッション保持
- 重要な計画や実装過程の永続化

### コンテキスト管理の最適化（v1.24.0）
1. **Skills機能**で大規模ドキュメントをオンデマンドロード
2. **Conversation Compaction**で会話履歴を圧縮
3. **Improved Code Intelligence**で18言語を即座に理解
4. **Granular URL Permissions**でセキュアなURL制御

### 開発体験の向上（v1.24.0）
- **Custom Diff Tools**で好みのDiffツールを使用
- **AST Pattern Tools**で精密なリファクタリング
- **Remote Authentication**でリモート環境でもフル活用

### セキュア自動化（Hooks × Steering × Tool Trust）🆕
- **[Smart Hooks](22_Hooks.md)** の `preToolUse` で危険コマンドを実行前にブロック
- **[Agent Steering](23_Steering.md)** でプロジェクトのセキュリティポリシーを永続化
- **[Granular Tool Trust](17_GranularToolTrust.md)** で `shell` の信頼スコープを段階指定
- 3つを組み合わせて **エンタープライズグレードの自動化** を実現

### チーム標準化（Steering × Skills × @file）🆕
- **[Agent Steering](23_Steering.md)** / **AGENTS.md** でチーム規約をリポジトリにコミット
- **[Skills](07_Skills.md)** で専門ドキュメントを `.kiro/skills/` に配置（自動オンデマンドロード）
- **[@file references](24_FileReferences.md)** でメンバーが特定ファイルを即時参照
- 規約準拠のコード生成と **オンボーディングの劇的短縮**

## 📈 バージョン別の変更内容を知りたい時は

**バージョンごとの新機能・変更点・バグ修正の時系列一覧は [02_update/01_changelog.md](../02_update/01_changelog.md) に集約しています**（各エントリから該当の機能詳細ページへ「📖 詳細解説」リンクあり）。本ページの[機能一覧表](#-機能一覧リリース情報付き)の「リリース」列でも、各機能の導入・更新バージョンを確認できます。

### Q CLI 由来の基礎機能（全バージョン共通）

以下 3 機能は **Amazon Q Developer CLI 時代から継承された基礎機能** で、Kiro CLI でも継続提供されています。Kiro CLI 公式ドキュメントとして再整備されたため、本サイトでも独立した機能文書を提供しています。

- **[Smart Hooks](22_Hooks.md)** — Q CLI v1.13.0 時代から概念存在。Kiro CLI で形式化、v1.29.6 で `/hooks` コマンド追加（公式公開 2026-04-13）
- **[Agent Steering](23_Steering.md)** — Q CLI 時代から類似機能（context entries）あり。Kiro CLI で **Foundational 3 files / AGENTS.md 標準** に再整備（公式公開 2026-01-08）
- **[Auto Complete](25_AutoComplete.md)** — Q CLI 時代から提供。Kiro CLI v2.0.0 で **Terminal UI と統合**（公式公開 2025-11-16）。⚠ **3.0.0（2026-11-03）で廃止**

## 🎯 使用シナリオ例

### シナリオ1: 新機能開発
```mermaid
sequenceDiagram
    participant User as 開発者
    participant Plan as Planエージェント
    participant Sub as サブエージェント
    participant LSP as LSP統合
    participant Multi as マルチセッション
    
    User->>Plan: 新機能のアイデア提示
    Plan->>Plan: 要件収集・分析
    Plan->>User: 実装計画提示
    User->>Sub: 並列実装指示
    Sub->>LSP: コード理解・生成
    Sub->>User: 実装完了報告
    Multi->>Multi: セッション自動保存
```

### シナリオ2: コードリファクタリング
```mermaid
sequenceDiagram
    participant User as 開発者
    participant Grep as Grep/Globツール
    participant LSP as LSP統合
    participant Sub as サブエージェント
    participant Multi as マルチセッション
    
    User->>Grep: 対象コードの検索
    Grep->>User: 該当ファイル一覧
    User->>LSP: コード構造の分析
    LSP->>User: 依存関係の提示
    User->>Sub: リファクタリング実行
    Sub->>User: 変更完了報告
    Multi->>Multi: 作業履歴保存
```

### シナリオ3: 大規模プロジェクトの管理（v1.24.0）
```mermaid
sequenceDiagram
    participant User as 開発者
    participant Skills as Skills機能
    participant Compact as Conversation Compaction
    participant AST as AST Pattern Tools
    participant Diff as Custom Diff Tools
    
    User->>Skills: 大規模ドキュメント参照
    Skills->>Skills: メタデータのみロード
    User->>AST: コードリファクタリング
    AST->>User: 精密な変換結果
    User->>Diff: 変更内容確認
    Diff->>User: カスタムDiff表示
    Compact->>Compact: 会話履歴圧縮
```

### シナリオ4: リモート開発環境（v1.24.0）
```mermaid
sequenceDiagram
    participant User as 開発者
    participant Remote as Remote Auth
    participant LSP as Improved Code Intelligence
    participant URL as URL Permissions
    
    User->>Remote: SSH接続（ポートフォワーディング）
    Remote->>Remote: Google/GitHub認証
    User->>LSP: コード理解（18言語）
    LSP->>User: 即座に利用可能
    User->>URL: 公式ドキュメント参照
    URL->>User: 自動許可
```

### シナリオ5: セキュア自動化（Hooks × Steering × Trust）🆕
```mermaid
sequenceDiagram
    participant User as 開発者
    participant Steer as Steering Files
    participant Trust as Granular Tool Trust
    participant Hook as Smart Hooks (preToolUse)
    participant Tool as ビルトインツール

    User->>Steer: プロジェクト規約を .kiro/steering/ に定義
    Steer->>User: エージェントが規約を自動読み込み
    User->>Trust: shell コマンドの信頼スコープを段階指定
    User->>Hook: preToolUse で危険コマンドを監査・ブロック
    Tool->>Hook: ツール実行直前に hook 評価
    Hook-->>Tool: Exit Code 0 で許可、2 でブロック
    Tool->>User: セキュアな自動化結果
```

### シナリオ6: チーム標準化（Steering × Skills × @file）🆕
```mermaid
sequenceDiagram
    participant Lead as テックリード
    participant Steer as Steering / AGENTS.md
    participant Skills as Skills (.kiro/skills/)
    participant Member as チームメンバー
    participant File as @file/@directory

    Lead->>Steer: チーム規約を .kiro/steering/ に定義（コミット）
    Lead->>Skills: 専門ドキュメントを .kiro/skills/ に配置
    Member->>Steer: クローン後、エージェントが自動的に規約を理解
    Member->>File: @src/api.ts をプロンプトに含めて質問
    Member->>Skills: 必要時にエージェントが Skill をオンデマンドロード
    Member-->>Lead: 規約準拠のコード生成・PR
```

## 🚀 導入効果

### 開発効率の向上
- **計画立案**: Planエージェントによる構造化された要件定義
- **並列開発**: サブエージェントによる複数タスクの同時実行
- **コード理解**: LSP統合による高精度な開発支援
- **効率的検索**: Grep/Globツールによる高速ファイル探索

### 管理効率の向上
- **セッション管理**: マルチセッション機能による履歴の永続化
- **プロジェクト管理**: ディレクトリベースの独立した管理
- **知識共有**: セッション共有による チーム協業の促進

### コンテキスト管理の最適化（v1.24.0）
- **Skills機能**: 大規模ドキュメントをコンテキストウィンドウを圧迫せずに管理
- **Conversation Compaction**: 長時間セッションを中断せずに継続
- **Improved Code Intelligence**: 18言語で即座にコード理解

### セキュリティの強化（v1.24.0）
- **Granular URL Permissions**: URL権限の細粒度制御
- **Remote Authentication**: リモート環境でのセキュアな認証

## 📞 サポート・コミュニティ

- **公式サイト**: [kiro.dev](https://kiro.dev/)
- **GitHub**: [kirodotdev/Kiro](https://github.com/kirodotdev/Kiro)
- **Discord**: [Kiro Community](https://discord.gg/kirodotdev)

---

**最終更新**: 2026-12-30
**対象バージョン**: Kiro CLI v3.14.0+（v3.0.0 で V3 が対話型の既定）
**機能数**: 60 + Reference集約 ([04_reference/](../04_reference/README.md))
