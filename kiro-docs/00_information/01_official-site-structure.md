# Kiro CLI公式サイト構造とナビゲーション

[ホーム](../README.md) > [基本情報](README.md) > 公式サイト構造

**出典**: [Kiro CLI公式サイト](https://kiro.dev/cli/) - 公式ウェブサイト  
**反映時点**: 2026-07-04（公式更新の継続的な追跡対象）

## 概要

Kiro CLI公式サイト（[https://kiro.dev/cli/](https://kiro.dev/cli/)）の画面遷移とページ構成について詳細に解説します。Kiro CLIは、ターミナルでのプロンプトからコード、デプロイまでの流れを提供するAI駆動の開発ツールです。

## 📋 サイトの主要機能

### 1. CLI機能
- **Interactive Chat**: ターミナルでの自然言語対話
- **Custom Agents**: ワークフロー特化エージェント作成
- **MCP Integration**: 外部ツール・データソース接続
- **Smart Hooks**: インテリジェントな自動化フック
- **Agent Steering**: エージェントのガイダンス設定
- **Auto Complete**: コンテキスト認識型補完

### 2. 料金プラン
- **Free**: $0/月、50クレジット
- **Pro**: $20/月、1,000クレジット
- **Pro+**: $40/月、2,000クレジット
- **Power**: $200/月、10,000クレジット
- **超過分**: $0.04/クレジット

### 3. エンタープライズ機能
- 組織レベルの管理機能（サブスクリプション、アクセス、権限、請求）
- AWS セキュリティ基準準拠
- IP補償
- 各種統合（MCP、ターミナル、CI/CDパイプライン、VS Code拡張）

## 🗂️ サイト構造（詳細）

| レベル | パス | 説明 |
|--------|------|------|
| **ルート** | [https://kiro.dev/](https://kiro.dev/) | |
| ├── | **CLI** [(/cli/)](https://kiro.dev/cli/) | ターミナルでのプロンプトからコード、デプロイまでの流れを紹介。カスタムエージェント、高度なコンテキスト管理、MCP統合などの主要機能を説明 |
| │　├── | Interactive Chat [(/docs/cli/chat/)](https://kiro.dev/docs/cli/chat/) | ターミナルでの自然言語対話機能 |
| │　├── | Custom Agents [(/docs/cli/custom-agents/)](https://kiro.dev/docs/custom-agents/) | ワークフロー特化エージェント作成。Creating custom agents、Agent configuration reference、Agent Examples、Troubleshooting custom agents |
| │　├── | MCP Integration [(/docs/cli/mcp/)](https://kiro.dev/docs/mcp/) | 外部ツール・データソース接続 |
| │　├── | Smart Hooks [(/docs/cli/hooks/)](https://kiro.dev/docs/hooks/) | インテリジェントな自動化フック |
| │　├── | Agent Steering [(/docs/cli/steering/)](https://kiro.dev/docs/steering/) | エージェントのガイダンス設定 |
| │　├── | Auto Complete [(/docs/cli/autocomplete/)](https://kiro.dev/docs/cli/autocomplete/) | コンテキスト認識型補完 |
| │　└── | Installation [(/docs/cli/installation/)](https://kiro.dev/docs/getting-started/installation/) | CLIインストール手順 |
| ├── | **Powers** [(/powers/)](https://kiro.dev/powers/) | Kiroの特殊機能 |
| ├── | **Autonomous agent** [(/autonomous-agent/)](https://kiro.dev/autonomous-agent/) | 自律エージェント機能 |
| ├── | **Enterprise** [(/enterprise/)](https://kiro.dev/enterprise/) | 企業向け機能とソリューション。組織レベルの管理機能、AWS セキュリティ基準、IP補償、各種統合 |
| ├── | **Pricing** [(/pricing/)](https://kiro.dev/pricing/) | 料金体系とプラン比較。Free($0)、Pro($20)、Pro+($40)、Power($200)、超過分$0.04/クレジット |
| ├── | **Docs** [(/docs/cli/)](https://kiro.dev/docs/cli/) | CLI専用技術ドキュメント |
| │　├── | **Getting Started** | |
| │　│　└── | Installation [(/docs/cli/installation/)](https://kiro.dev/docs/getting-started/installation/) | CLIインストール手順 |
| │　├── | **Core Capabilities** | |
| │　│　├── | Interactive Chat [(/docs/cli/chat/)](https://kiro.dev/docs/cli/chat/) | ターミナルでのAI対話機能。Starting a session、Multi-line statements、Conversation persistence、Model selection、Authentication |
| │　│　├── | Custom Agents [(/docs/cli/custom-agents/)](https://kiro.dev/docs/custom-agents/) | ワークフロー特化エージェント |
| │　│　├── | Smart Hooks [(/docs/cli/hooks/)](https://kiro.dev/docs/hooks/) | インテリジェントな自動化フック。Hook types（AgentSpawn、UserPromptSubmit、PreToolUse、PostToolUse、Stop）、Tool matching、Examples |
| │　│　├── | Agent Steering [(/docs/cli/steering/)](https://kiro.dev/docs/steering/) | エージェントのガイダンス設定。Steering file scope（Workspace、Global、Team）、Foundational steering files、Creating custom steering files、Best practices |
| │　│　├── | MCP Integration [(/docs/cli/mcp/)](https://kiro.dev/docs/mcp/) | 外部ツール・データソース接続。Setting up MCP（Command line、mcp.json file、Agent configuration）、Troubleshooting、Examples、Security Best Practices |
| │　│　├── | Auto Complete [(/docs/cli/autocomplete/)](https://kiro.dev/docs/cli/autocomplete/) | コンテキスト認識型補完。Autocomplete dropdown menu、Inline suggestions、Configuration、Supported tools、Troubleshooting |
| │　│　├── | File References [(/docs/cli/chat/file-references/)](https://kiro.dev/docs/cli/chat/file-references/) 🆕 | チャット入力での `@file` `@directory` ファイル参照。解決順序（Prompts→Files→Directories）、Tab補完、Manage Prompts |
| │　│　├── | Memory [(/docs/memory/)](https://kiro.dev/docs/memory/) 🆕 | チャットセッションをまたいで有用なコンテキストを引き継ぐ Memory（CLI は V3 のローカルセッションの `/memories`。→ 本サイト [01_features/48](../01_features/48_v229NewFeatures.md)） |
| │　│　├── | Workflows [(/docs/workflows/)](https://kiro.dev/docs/workflows/) 🆕 | 再利用できる複数ステップのエージェント計画をバックグラウンドで実行（IDE・CLI・Web 共通のページ）。配下に Author workflows（`/docs/workflows/authoring/`）、Workflow examples（`/docs/workflows/patterns/`）、Run and manage workflows（`/docs/workflows/manage/`）がある（→ 本サイト [01_features/45](../01_features/45_v226NewFeatures.md)、[51](../01_features/51_v232NewFeatures.md)） |
| │　│　├── | Local command sandbox [(/docs/sandbox/)](https://kiro.dev/docs/sandbox/) 🆕 | ローカルのエージェントが実行する shell コマンドと子プロセスの到達範囲・ネットワークアクセスの制限、stdio MCP サーバーのラッピング（Kiro IDE 1.3 以降と Kiro CLI 2.31 以降のローカル V3 セッション。→ 本サイト [01_features/50](../01_features/50_v231NewFeatures.md)） |
| │　│　└── | Privacy First [(/docs/privacy-and-security/)](https://kiro.dev/docs/privacy-and-security/) | プライバシー・セキュリティ |
| │　├── | **Reference**（リファレンス） 🆕 | |
| │　│　├── | Settings [(/docs/cli/reference/settings/)](https://kiro.dev/docs/reference/settings/) | 全設定項目（Telemetry/Chat/Knowledge/Keybindings/Tool Search/Feature toggles/API+MCP）と環境変数 |
| │　│　├── | Slash Commands [(/docs/cli/reference/slash-commands/)](https://kiro.dev/docs/reference/slash-commands/) | 全スラッシュコマンド54種＋キーボードショートカット |
| │　│　├── | CLI Commands [(/docs/cli/reference/cli-commands/)](https://kiro.dev/docs/reference/cli-commands/) | `kiro-cli` 全16コマンド、グローバル引数、セッション管理 |
| │　│　├── | Built-in Tools [(/docs/cli/reference/built-in-tools/)](https://kiro.dev/docs/reference/built-in-tools/) | 組み込みツール18種（read/glob/grep/write/shell/aws/web_*/code/tool_search/subagent 他） |
| │　│　└── | Exit codes [(/docs/reference/exit-codes/)](https://kiro.dev/docs/reference/exit-codes/) | CI/CD 向けの終了コード（0／1／3／4。4 は Requested Agent Not Found。→ 本サイト [01_features/15](../01_features/15_ExitCodes.md)） |
| │　├── | **Upgrade from CLI 2.x（V3）** [(/docs/cli/v3/)](https://kiro.dev/docs/cli/v3/) 🆕 | v3 の全体像（統一エンジン・Breaking changes・移行手順）。3.0.0 以降、V3 は対話型の既定（→ 本サイト [09_v3/](../09_v3/README.md)） |
| │　│　├── | Choose an agent harness [(/docs/cli/agent-harness/)](https://kiro.dev/docs/cli/agent-harness/) 🆕 | V3／V2 の選び方（起動の種類ごとの既定、`--v2`・`--v3`、`chat.agentEngine`、初回起動のプロンプト、Classic を選ぶ起動、V2 への戻し方。→ 本サイト [01_features/55](../01_features/55_v30NewFeatures.md)） |
| │　│　├── | Spec-driven development [(/docs/cli/v3/specs/)](https://kiro.dev/docs/specs/) | 組み込み Spec agent による仕様駆動開発（要件→設計→タスク→実行） |
| │　│　├── | Feature overview [(/docs/cli/v3/feature-overview/)](https://kiro.dev/docs/cli/v3/) | v2 → v3 の機能比較 |
| │　│　├── | Permissions [(/docs/cli/v3/permissions/)](https://kiro.dev/docs/cli/v3/permissions/) | `permissions.yaml` による capability ベースの権限管理 |
| │　│　├── | Hooks [(/docs/cli/v3/hooks/)](https://kiro.dev/docs/cli/v3/hooks-migration/) | 独立ファイル `.kiro/hooks/*.json` の強化版 Hooks |
| │　│　├── | Agent config [(/docs/cli/v3/agent-config/)](https://kiro.dev/docs/custom-agents/configuration-reference/) | タグベースのツール選択・Markdown 形式の Agent 設定 |
| │　│　└── | Upgrade Agent [(/docs/cli/v3/upgrade-agent/)](https://kiro.dev/docs/cli/v3/upgrade-agent/) 🆕 | `/upgrade-agent` による V2 → V2/V3 両対応（universal）エージェント設定への移行（v2.14.0 追加。→ 本サイト [01_features/34](../01_features/34_v214UpgradeAgent.md)） |
| ├── | **Resources** | |
| │　├── | Blog [(/blog/)](https://kiro.dev/blog/) | 技術ブログ |
| │　├── | Changelog [(/changelog/)](https://kiro.dev/changelog/) | バージョン履歴 |
| │　│　└── | CLI Changelog [(/changelog/cli/)](https://kiro.dev/changelog/cli/) | Kiro CLI のリリースノート。3 種類のページを持つ。(1) 系列ページ `/changelog/cli/<メジャー>-<マイナー>/`（1-20〜1-28・2-0〜2-37・3-0〜3-7・3-9〜3-14。`3-8/` は HTTP 404）。(2) 系列内パッチの専用ページ `/changelog/cli/<メジャー>-<マイナー>-<パッチ>/`（`2-21-4/`（v2.21.4）・`2-31-1/`（v2.31.1）・`2-33-1/`（v2.33.1）・`3-2-1/`（v3.2.1）・`3-8-1/`（v3.8.1。v3.8.2 はこのページの Patches 節に掲載）・`3-10-1/`〜`3-10-3/`（v3.10.1〜v3.10.3）・`3-11-1/`（v3.11.1。v3.11 の Patches 節にも掲載））。v3.12.1 は専用ページがなく、`3-12/` の Patches 節にだけ掲載。(3) 番号でない名前付きページ（`memory-sync-in-kiro-cli/`（v3.8.0、Memory Across Devices）・`introducing-kiro-reviewer-preview-cli/`（Kiro reviewer (Preview) の紹介。ページに版番号の表示なし）・`external-identity-provider-support-for-kiro-cli/`（v1.25.1））。ほかのパッチ版（例: v2.29.1）は系列ページの Patches 節に掲載される。一覧の `page/2/`〜`page/7/` は過去のエントリのページ送り（→ 本サイト [変更履歴](../02_update/01_changelog.md)） |
| │　├── | FAQs [(/faq/)](https://kiro.dev/faq/) | よくある質問 |
| │　├── | Report a bug [(GitHub Issues)](https://github.com/kirodotdev/Kiro/issues/new/choose) | バグ報告 |
| │　├── | Suggest an idea [(GitHub Issues)](https://github.com/kirodotdev/Kiro/issues/new?template=feature_request.yml) | 機能提案 |
| │　└── | Billing support [(AWS Support)](https://support.aws.amazon.com/#/contacts/kiro) | 請求サポート |
| ├── | **Downloads** [(/downloads/)](https://kiro.dev/downloads/) | インストーラーダウンロード |
| └── | **Sign In** [(https://app.kiro.dev)](https://app.kiro.dev) | アプリケーションログイン |

## 🎯 主要なユースケース

### CLI活用シーン
- **Interactive Development**: ターミナルでの直接的なAI支援
- **Custom Automation**: 特化エージェントによるワークフロー自動化
- **Team Standardization**: チームレベルのベストプラクティス適用
- **External Integrations**: MCPサーバーによるツール・サービス連携
- **Intelligent Assistance**: コンテキスト認識型の提案と自動補完
- **Workflow Optimization**: スマートフックによる反復タスク自動化

### エンタープライズ活用
- **Custom Automation**: 特化エージェントによるワークフロー自動化
- **Team Standardization**: チームレベルのベストプラクティス適用
- **Quality Assurance**: ベストプラクティス強制とコード品質向上
- **Security Compliance**: AWS セキュリティ基準準拠
- **Integration Flexibility**: 既存ツールチェーンとの統合

## 🔗 関連リンク

### 公式サイト
- **[Kiro CLI公式サイト](https://kiro.dev/cli/)**
- **[Kiro CLI専用ドキュメント](https://kiro.dev/docs/cli/)**
- **[Kiro GitHub リポジトリ](https://github.com/kirodotdev/Kiro)**
- **[Kiro Discord コミュニティ](https://discord.gg/kirodotdev)**
- **[Kiro公式ブログ](https://kiro.dev/blog/)**

### 本サイトでの対応文書
- [機能詳細ガイド](../01_features/README.md) — 60機能 + カテゴリ別ナビゲーション
- [Smart Hooks](../01_features/22_Hooks.md) 🆕
- [Agent Steering](../01_features/23_Steering.md) 🆕
- [@file references](../01_features/24_FileReferences.md) 🆕
- [Auto Complete](../01_features/25_AutoComplete.md) 🆕
- [04_reference/](../04_reference/README.md) 🆕 — Settings/Slash/CLI/Tools の辞書
- [公式インストール手順](../03_deployment/03_official-installation.md) 🆕
- [09_v3/](../09_v3/README.md) 🆕 — Kiro CLI v3 専用セクション

---

**最終更新**: 2026-12-30（機能数 60 に同期。CLI Changelog の行の系列ページに 3-14 を追加）／ 前回 2026-12-22（機能数 59 に同期。CLI Changelog の行に系列ページ 3-11・3-12・3-13、専用ページ 3-10-1〜3-10-3・3-11-1 を追加し、v3.12.1 が系列ページの Patches 節だけに載ることを追記。入力パックの sitemap の `changelog/cli/` のスラッグは 72 件で、HTTP の状態は今回確認していない）／ 前回 2026-12-10（機能数 58 に同期、スラッシュコマンドを 54 種に、CLI Changelog の行を系列ページ（3-9・3-10 を追加、1-20〜2-27 を明記）・専用ページ（2-21-4・3-8-1 を追加）・名前付きページ（memory-sync-in-kiro-cli ほか 3 つ）の 3 種類で書き直し、「v3.8.0 は公式 Changelog に未掲載」を削除。`https://kiro.dev/sitemap.xml` の `changelog/cli/` のスラッグ 71 件はすべて HTTP 200）／ 前回 2026-12-01（機能数 57 に同期、スラッシュコマンドを 53 種に、CLI Changelog の系列ページを 3-7 までに更新。`https://kiro.dev/sitemap.xml` の系列スラッグは 3-7 まで）／ 前回 2026-11-17（機能数 56 に同期、CLI Changelog の系列ページを 3-3 までに更新、Upgrade from CLI 2.x と Choose an agent harness を追記）／ 前回 2026-10-25（機能数 53 に同期、CLI Changelog の系列ページを 2-34 まで・パッチの専用ページに 2-33-1 を追記し、v2.33.0 の「未掲載」の記述を削除）／ 前回 2026-10-21（機能数 52 に同期、スラッシュコマンドは 42 種のまま。Memory・Workflows・Local command sandbox・Exit codes・CLI Changelog の系列ページをサイト構造表に追加）／ 前回 2026-10-04（機能数 46・スラッシュコマンド 42 種に同期）／ 前回 2026-07-25（公式 v3 ドキュメントに新設された Upgrade Agent（/docs/cli/v3/upgrade-agent/）をサイト構造表に追加、機能数 34 に同期）／ 前回 2026-07-04（公式 v3 ドキュメント /docs/cli/v3/ 系5ページをサイト構造表に反映）
