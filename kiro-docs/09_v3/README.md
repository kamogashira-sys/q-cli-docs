[ホーム](../README.md) > Kiro CLI v3

# 09. Kiro CLI v3 概要

> 📌 **v3.0.0（2026-11-03）で V3 が既定になりました**: 公式 [Changelog v3.0](https://kiro.dev/changelog/cli/3-0/) によると、Kiro CLI 3.0.0 以降は、V3 が動作する環境の**対話型セッションの既定のエージェントハーネス**です（公式表記は「**CLI 3.0**」「**V3**」）。`--v3` は不要になり、V2 を使うには `kiro-cli --v2` を指定します。V2 は動き続けますが、新機能は届きません。このセクション（`09_v3/`）は、v2.8.0 から `--v3` で先行公開（Early Access）されていた時期に作ったもので、ディレクトリ名は維持しています。以下の記述のうち、v3.0.0 より前の版の説明は、当時の状況を示します。

> 📌 **3.0.0 の破壊的変更**: Classic インターフェース・デスクトップアプリ・インラインのオートコンプリート（とそのコマンド）が廃止されました（→ 下記「v3.0.0〜v3.14.0 での追加・変更」、[55. v3.0 新機能](../01_features/55_v30NewFeatures.md)）。CLI 2.x の設定・Hooks・権限・ACP クライアントの移行は、公式 [Upgrade from CLI 2.x](https://kiro.dev/docs/cli/v3/) と [Migration guide](https://kiro.dev/docs/cli/v3/migration-guide/) に従います。起動時にどのハーネスが選ばれるかは、公式 [Choose an agent harness](https://kiro.dev/docs/cli/agent-harness/)（Page updated: December 4, 2026）にまとまっています。

> 💡 **どちらを読めばいい？**: V3 が既定になったため、新規の利用は V3 を前提に、[機能詳細ガイド](../01_features/README.md)・[リファレンス](../04_reference/README.md)と本セクションを併読してください。V2 のままの環境（V2 を選んだ、または glibc が古い Linux）は、機能詳細ガイドの各ページの V2 の記述に従います。

**位置付け**: v3 は単一機能の追加ではなく、**エージェント実行基盤（エンジン）の刷新＋仕様駆動開発（Spec-driven development）の導入**という「開発パラダイムの更新」です。そのため本サイトでは独立セクション（`09_v3/`）にまとめています。

**出典（一次情報）**:
- [Kiro CLI v3 概要（公式・What's new in CLI 3.0）](https://kiro.dev/docs/cli/v3/)
- [Spec-driven development（公式・機能自体）](https://kiro.dev/docs/specs/)
- [新機能一覧（公式 New features in 3.0）](https://kiro.dev/docs/cli/v3/)
- [Permissions（公式・機能自体）](https://kiro.dev/docs/permissions/) ／ [Hooks（公式・機能自体）](https://kiro.dev/docs/hooks/) ／ [Agent config changes（公式・v3移行）](https://kiro.dev/docs/custom-agents/configuration-reference/)
- [公式 Changelog v2.8](https://kiro.dev/changelog/cli/2-8/)
- [Choose an agent harness（公式・V3 と V2 の選び方）](https://kiro.dev/docs/cli/agent-harness/) ／ [公式 Changelog v3.0](https://kiro.dev/changelog/cli/3-0/)

> **出典URLについての注記**: kiro.dev は 2026-08-04〜08-12 に v3 関連ドキュメントを再構成しました。旧 `/docs/cli/v3/specs/` は `/docs/specs/` への移転スタブとなり、`/docs/cli/v3/feature-overview/` は存在しなくなりました（機能比較・Breaking changes は `/docs/cli/v3/` 本体のアンカーに統合）。`/docs/cli/v3/permissions/`・`/docs/cli/v3/hooks-migration/`・`/docs/cli/v3/agent-config/` は v3 移行ガイド専用ページとして現存します。本ページの出典は再構成後の現行 URL に更新済みです（2026-08-16 確認）。

---

## このセクションの構成

- **本ページ（README）** — v3 の全体像、4 本柱、Breaking changes / Known gaps、v3.0.0 での既定化とその後の追加
- **[01. 仕様駆動開発（Spec-driven development）](01_spec-driven-development.md)** — `/spec` を使った CLI での実践、`.kiro/specs/` の3ファイル、AI-DLC との違い
- **[02. Kiro IDE 版との比較](02_kiro-ide-vs-cli.md)** — 「同様にできること／IDE が優位なこと／CLI ならではのこと」を一次情報ベースで整理

---

## v3 とは（統一エンジンとメジャー更新）

Kiro CLI v3 の核心は **「統一エンジン（single engine for all Kiro surfaces）」** です。CLI 3.0 は Kiro IDE / Kiro Web と**同じエージェント基盤**の上に構築され、エンジン側の改善（新しいツール、計画立案、ツール選択など）が**全クライアントへ同時に届く**ようになりました。

- **v3.0.0 以降**: V3 が対話型の既定です。`kiro-cli --v3`（その 1 回だけ V3）と `kiro-cli --v2`（その 1 回だけ V2）で切り替えます。
- **併存**: V2 のセッションと設定はそのまま残ります。V3 は V2 のセッションを V3 のコピーとして再開でき、V2 は V3 のセッションを開けません。
- **経緯**: v2.8.0（公式表示日 2026-06-17）で **Early Access** として `--v3` による先行公開が始まり、v3.0.0（2026-11-03）で既定になりました。

```bash
# この 1 回だけ V3 で起動（v3.0.0 以降は既定が V3 なので、V3 が既定の環境では不要）
kiro-cli --v3

# この 1 回だけ V2 で起動
kiro-cli --v2
```

---

## v3 の 4 本柱

公式 v3 ドキュメントは、v3 の新規性を次の 4 つで説明しています。

| 柱 | 概要 | 詳細 |
|----|------|------|
| **仕様駆動開発**（Spec-driven development） | 組み込みの **Spec agent**。要件 → 設計 → タスク → 実行を計画してから進める | [01. 仕様駆動開発](01_spec-driven-development.md)、[公式](https://kiro.dev/docs/specs/) |
| **Capability ベースの権限**（Permissions） | `permissions.yaml` に許可/拒否ルールを宣言。`--trust-all-tools` / `/tools trust` を置換 | [公式 Permissions](https://kiro.dev/docs/cli/v3/permissions/) |
| **強化版 Hooks** | 独立ファイル `.kiro/hooks/*.json`（バージョン付きスキーマ）、2 アクション型（shell / agent）、新トリガ | [公式 Hooks migration](https://kiro.dev/docs/cli/v3/hooks-migration/) |
| **強化版 Agent 設定** | タグでツール種別を選択、`permissions` ブロック統合、Markdown 形式、inline MCP | [公式 Agent config](https://kiro.dev/docs/custom-agents/configuration-reference/) |

### 4 本柱のポイント（一次情報の要約）

- **Permissions**: 1 つのルールは `capability`（操作種別）/ `match`（グロブ）/ `exclude` / `effect`（`deny`・`ask`・`allow`）の 4 フィールド。効果は **deny > ask > allow** の順で厳しい方が勝ちます。ルールは **User**（`~/.kiro/settings/permissions.yaml`）と **Workspace**（`~/.kiro/workspace-roots/<hash>/permissions.yaml`、**リポジトリ外・ユーザー単位**で保持されるためクローンしたリポジトリが権限を注入できない）の2スコープ。CI 向けには `capability: all / effect: allow` の例が示されています。
- **Hooks**: `.kiro/hooks/<name>.json`（`"version": "v1"`）に定義。**command**（シェル実行、stdin に JSON、終了コード 0=成功 / 2=ブロック）と **agent**（プロンプトを文脈へ追記）の 2 型。トリガは `SessionStart` / `SessionEnd`（v2.25.0 追加）/ `Stop` / `PreToolUse` / `PostToolUse` / `UserPromptSubmit` / `PostFileCreate` / `PostFileSave` のほか、**3.0 新規**の `PreTaskExec` / `PostTaskExec` / `PostFileDelete` / `Manual`。旧 hooks は `kiro-cli agent migrate` で新形式へ変換できます。**v2.13.0（2026-07-17）** では、`~/.kiro/hooks/` に置いた**グローバル hooks** が追加され、**全ワークスペースへ自動適用**されるようになりました（従来のワークスペース単位 `.kiro/hooks/` に加えた、ユーザーグローバルの適用先）。**v2.28.0（2026-10-05）** では、`PreToolUse`／`PostToolUse` の Hook が、内部のツール ID だけでなく、shell・read・write などの**カテゴリ**、または特定の MCP サーバー・ツールでも一致できるようになりました（詳細は下記「v2.28.0〜v2.33.0 での追加」）。
- **Agent 設定**: Markdown の本文がシステムプロンプト、フロントマターに `description` / `model` / `tools`（タグ）/ `mcpServers` / `resources` / `permissions` / `welcomeMessage` を記述（JSON でも等価）。タグは `read` / `write` / `shell` / `web` / `subagent` / `knowledge` / `todo_list` / `@mcp` / `@builtin` / `*`。新しいツールがカテゴリに追加されると**自動で取り込まれます**。配置は `.kiro/agents/`（ワークスペース）・`~/.kiro/agents/`（ユーザー）。

### v2.13.0 での追加（Introspect サブエージェント・グローバル hooks）

**v2.13.0（2026-07-17）** で、V3（当時は Early Access）に2つの機能が追加されました。

- **Introspect サブエージェント**: Kiro の機能に関する質問に答え、**カスタムエージェント・hooks・steering の作成を支援**する組み込みサブエージェント。Spec agent（仕様駆動）に加わる新しい組み込みエージェントで、v3 の設定（上記 4 本柱）を書く際の対話的なガイドとして使えます。
- **グローバル hooks**: `~/.kiro/hooks/` に置いた hooks が**全ワークスペースへ自動適用**されます（詳細は上記「Hooks」ポイント）。プロジェクト横断で共通のフック（例: セッション開始時の共通セットアップ）をユーザー単位で一元管理できます。

出典: [公式 Hooks migration](https://kiro.dev/docs/cli/v3/hooks-migration/)、[公式 Changelog v2.13](https://kiro.dev/changelog/cli/2-13/)。

### v2.14.0 での追加（`/upgrade-agent`・自動ストリームリトライ）

**v2.14.0（2026-07-22）** で、V2 のカスタムエージェント設定を **V2/V3 両対応の universal 形式へ変換する `/upgrade-agent`** が追加されました。

- **`/upgrade-agent`**: V3 セッション内で実行し、`.kiro/agents/`（ワークスペース）と `~/.kiro/agents/`（ユーザー）をスキャンして変換対象を選択。元ファイルは `<filename>.json.bak` にバックアップされ、既存設定に併存する形で新形式の権限フィールドが追加されます。`/upgrade-agent diagnostics` で変換警告（`regex-shell-pattern` 等 8 種）を確認できます。
  → 詳細: [01_features/34. v2.14 /upgrade-agent](../01_features/34_v214UpgradeAgent.md)、[公式ドキュメント](https://kiro.dev/docs/cli/v3/upgrade-agent/)
- **自動ストリームリトライ**: 空で届いた応答・ストリーム途中で切り詰められた応答を自動的に再試行。
- **バグ修正**: カスタムエージェント切替後に model・effort の選択肢が更新される、`/plan` が複数の確認質問でデッドロックしない、アクティブなエージェントが自身のサブエージェント委譲リストに出ない、supervised モードのターン承認がセッション再開後も維持される、`web_fetch` の二重リトライを 1 回へ統合、不正なツール入力時のエラーメッセージ改善。

出典: [公式 Changelog v2.14](https://kiro.dev/changelog/cli/2-14/)、[Upgrading agent configs（公式）](https://kiro.dev/docs/cli/v3/upgrade-agent/)。

### v2.19.0 での追加（session resume タイトル要約・MCP protocol revision 対応）

**v2.19.0（2026-08-19）** で、V3 に2つの改善が追加されました。

- **session resume ピッカーのAI生成タイトル**: セッション再開ピッカーに、最初のプロンプトを要約した短いAI生成タイトルが表示されるようになりました。似た内容のセッションが並んでいても識別しやすくなります。
- **MCP protocol revision 2026-07-28 対応**: このprotocol revisionを要求するMCPサーバーへの接続に対応しました。

出典: `kiro-cli version --changelog=2.19.0`、[公式 Changelog v2.19](https://kiro.dev/changelog/cli/2-19/)。

### v2.20.x での追加（全画面 Spec 実行・`/powers`）

**v2.20.0（2026-08-26）** では、`/spec run` に専用の**全画面タスク実行ビュー**が追加されました。実行中の進捗をリアルタイムで追跡でき、実行開始前にタスクスコープを選択できます。

**v2.20.1（2026-08-27）** では、インストール済み Powers を表示する **`/powers`** が追加されました。Powers は Agent Plugins 形式で tools・Skills・ナレッジ・ワークフローをまとめ、会話のキーワードに応じてオンデマンドで活性化します。CLI での Powers の install / use / create は V3 対応です。

→ 詳細: [39. v2.20 新機能](../01_features/39_v220NewFeatures.md)、[Specs（公式）](https://kiro.dev/docs/specs/)、[Powers（公式）](https://kiro.dev/docs/powers/)

### v2.21.x での追加（セッションダッシュボード・設定パネル・クラウド設定・セッション検索）

**v2.21.0（2026-09-01）** では、V3 限定の機能が次のとおり追加されました。

- **セッションダッシュボード（`/sessions`）**: ローカルまたはクラウドに保存された過去セッションを閲覧・検索・再開・整理する。起動時に `kiro-cli chat --sessions` を渡すとダッシュボードへ直接入り、閉じるとチャットに落ちずに終了する。
- **設定パネル（`/config`）**: 設定済みの agents・MCP servers・Powers・Steering・Skills・Hooks を 1 画面で表示。ソース情報が利用可能な場合、各項目を local / cloud / both として識別する。
- **ローカルセッションへのクラウド設定適用**: Kiro Web の Configuration Sync でアップロードした個人の `.kiro` 設定を、新規ローカル V3 セッションへ適用する（**ローカルの `.kiro` にファイルは書き込まれない**）。

**v2.21.3（2026-09-10）** では、インストール済み Powers が **`/` コマンドピッカー**に表示されるようになりました（v2.20.1 の `/powers` に続く呼び出し経路の拡張）。

**v2.21.4（2026-09-11）** では、`/sessions` の検索がセッションタイトル・プロンプトに加えて**エージェントの応答**もインデックスするようになりました。`/settings` の **Session search** で **Prompts only** と **Prompts and agent responses** を切り替えます（**ツール出力はどちらのモードでもインデックスされない**）。実機 2.21.4 の対応キーは `chat.sessionDashboard.indexResponses` です。

あわせて **`--v2`** フラグが追加され、1 回の実行だけを V2 ハーネスで走らせられます（保存済み既定は上書きしない）。

> **V3 限定であることの確認**: セッションダッシュボードを V2 で開こうとすると「Session dashboard is available on the V3 (KAS) engine only」の警告が表示されます。`/sessions`・`/config` は [04_reference/02_slash-commands.md](../04_reference/02_slash-commands.md) に「V3 のみ」の節があり、コマンド数（54）に含まれます（以前の「含めない」方針から変更）。

→ 詳細: [40. v2.21 新機能](../01_features/40_v221NewFeatures.md)、[Session management（公式）](https://kiro.dev/docs/cli/chat/session-management/)、[Configuration（公式）](https://kiro.dev/docs/configuration/)、[Cloud configuration（公式）](https://kiro.dev/docs/web/cloud-configuration/)

### v2.22.0〜v2.27.1 での追加（Workflows・`/tools trust-all`・Output style・`SessionEnd` ほか）

V3 限定の追加・変更は次のとおりです（V2 でも使える `/fullscreen`・`/model` の推論設定は [41](../01_features/41_v222NewFeatures.md)・[42](../01_features/42_v223NewFeatures.md) を参照）。

| 版 | V3 の追加・変更 | 詳細 |
|----|---------------|------|
| v2.22.0 | `/sessions` の再設計（操作部と一覧の分離、ソートの記憶）、大きなツール結果をセッションへ保存しモデルにはプレビューを渡す | [41](../01_features/41_v222NewFeatures.md) |
| v2.23.0 | リポジトリ接続前のクラウドセッション（後から `/repo`） | [42](../01_features/42_v223NewFeatures.md) |
| v2.24.0 | **`/tools trust-all`**（セッション全体の自動承認。既定で安全警告と確認）、`/sessions` の Filter・Sort・Group とフィルタの組み合わせ | [43](../01_features/43_v224NewFeatures.md) |
| v2.24.1 | `/sessions` の既定が現在のディレクトリ（`chat.sessionDashboard.scope`）、引数なしの `/effort` が `/model` の Effort 設定を開く | [43](../01_features/43_v224NewFeatures.md) |
| v2.25.0 | **`/powers install <name\|path>`・`/powers uninstall <name>`**（ローカルセッションのみ）、**Output style**（`chat.outputStyle`）、**`SessionEnd` Hook トリガー** | [44](../01_features/44_v225NewFeatures.md) |
| v2.26.0 | **Workflows**（`/settings features` で有効化・再起動、`/workflow`）、Hook・LSP 書き込みのファイル単位承認、未信頼ワークスペースでの MCP・shell の都度承認、実行直前の承認再確認 | [45](../01_features/45_v226NewFeatures.md) |
| v2.26.1 | OS の証明書ストアを既定で信頼（`NODE_USE_SYSTEM_CA` の明示値が優先） | [45](../01_features/45_v226NewFeatures.md) |
| v2.27.0 | **Workflows: sub-agent tool**（`chat.enableMainAgentSubagentTool`）、Steering の行指定・行範囲・`#[[folder:...]]`、**保存済みプロンプトのスラッシュコマンド化**、⚠️ **`todo_list` ツールの廃止**（`chat.enableTodoList` は V3 で無効）、Output style が `/settings display` 配下へ移動 | [46](../01_features/46_v227NewFeatures.md) |
| v2.27.1 | **`/tangent merge [dest]`**、非対話実行での hooks・knowledge・code intelligence 対応、`--no-interactive` の Workflows の完了までの接続維持と進捗・使用量の計上（公式 [Changelog v2.27 の Patches 節](https://kiro.dev/changelog/cli/2-27/#patch-2-27-1)に掲載） | [46](../01_features/46_v227NewFeatures.md) |

**Hooks のトリガー**: v2.25.0 で `SessionEnd`（V3 セッションの終了時）が加わりました。公式 [Hook types](https://kiro.dev/docs/hooks/types/) の記載は「The `SessionEnd` trigger fires when a CLI V3 session is torn down.」の 1 文のみです。

> **V3 専用コマンドの扱い**: `/workflow`・`/sessions`・`/config`・`/powers` は、[04_reference/02_slash-commands.md](../04_reference/02_slash-commands.md) に「V3 のみ」の節があり、コマンド数にも含まれます（以前の「含めず本セクションで扱う」方針から変更）。公式 [Slash commands](https://kiro.dev/docs/reference/slash-commands/) には `/workflow` のサブコマンド（`run`・`new`・`list`・`status`・`pause`・`resume`・`cancel`・`retry`）が掲載されています（→ [45](../01_features/45_v226NewFeatures.md)）。

### v2.28.0〜v2.34.0 での追加（Hook のカテゴリ一致・Memory・サンドボックス・autonomous・MCP elicitation ほか）

V3 限定の追加・変更は次のとおりです。v2.33.0 は前回の反映時には公式 Changelog に未掲載で CLI 内蔵 changelog のみを出典としていましたが、現在は公式 `kiro.dev/changelog/cli/2-33/` に掲載されているため、公式を出典としています。

| 版 | V3 の追加・変更 | 詳細 |
|----|---------------|------|
| v2.28.0 | **Hook のツールカテゴリ一致**（shell・read・write・特定の MCP サーバー／ツール）、⚠ **`Workflows: sub-agent tool` の設定行を廃止**（保存値は動作に影響せず、Workflows が有効なら常に Workflows で委譲。並列の同一ロールのサブエージェントは行を分けて個別に承認）、長いセッションで終了ターンを解放、中断されたツールの状態表示 | [47](../01_features/47_v228NewFeatures.md) |
| v2.29.0 | **Memory**（ローカル V3 セッションの `/memories`。`read & write`／`read only`／`off`）、⚠ **V3 の ACP は既定で Kiro CLI のログインを使う**（クライアントがサインインを扱う場合は `--auth-method=client`）、⚠ カスタムエージェントはツール設定が許可する `mcp.json` のサーバーだけを起動、⚠ `stdio` MCP サーバーがエージェントの環境全体を継承、`/upgrade-agent` が旧 Hook マッチャー（`fs_read` など）を書き換え | [48](../01_features/48_v229NewFeatures.md) |
| v2.30.0 | ⚠ **起動時の V3 への切り替えプロンプト（2026 年 10 月末に V3 が CLI 3.0 の既定になる）**、モデルフォールバックの通知（transcript）、アップグレード済みエージェントの権限の更新と、V2 のワークスペース読み取り・`fs_read` のスキル信頼の保持 | [49](../01_features/49_v230NewFeatures.md) |
| v2.31.0 | **ローカルコマンドサンドボックス（`/sandbox`）**、**ローカル autonomous モード（`/autonomous`）**、MCP ツールのオンデマンド読み込み（既定）、⚠ **`KIRO_HOME` が V3 のグローバル設定・サインイン・セッション・エージェント状態に適用**、⚠ 保存済み `sandbox.json`（`enabled: true`）が V3 ヘッドレス実行に適用 | [50](../01_features/50_v231NewFeatures.md) |
| v2.31.1 | 非対話実行が保存済みの compaction と Tool Search の設定を適用、Mermaid 図の描画（公式 Terminal UI は 2.31.1 以降と記載。V2／V3 の区別は changelog にない）、Windows の `/sandbox setup` | [50](../01_features/50_v231NewFeatures.md) |
| v2.32.0 | 書き込み承認でのフォルダ許可と承認スコープ表示、非対話実行の `--cloud`／`--repo`、Workflow の実行前の計画プレビュー・平易な言葉での変更・Powers／MCP の利用、⚠ review loop が 2 回の却下で一時停止、⚠ ステップのセッションがタスクで開く、出力スタイル 3 種（Proactive／Explanatory／Learning）、組織の MCP レジストリの `oauth`／`oauthScopes` | [51](../01_features/51_v232NewFeatures.md) |
| v2.33.0 | **ワークスペースの信頼確認**（hooks・agents・MCP サーバー・steering・workflows・言語サーバー設定の読み込み前。対象は対話型の V3 セッションで、非対話実行と V1・V2 は確認なしに読み込む）、**モデルフォールバックの設定**、Workflow の計画承認のステップツリー、Workflow の GitHub PR ウォッチ、🔒 サンドボックスのネットワーク規則の大文字小文字、🔒 Windows の hook コマンド | [52](../01_features/52_v233NewFeatures.md) |
| v2.33.1 | ⚠ **Workflows は依頼したときだけ開始**（有効にしても自動では始まらない）、V2 のセッションを V3 で再開したときの保存済みツール承認の案内、サブエージェントの Skills・ナレッジベース、`@builtin` の Web 検索、ホームフォルダでのユーザーエージェントのルール保持 | [53](../01_features/53_v234NewFeatures.md) |
| v2.34.0 | **MCP elicitation**（ローカルの V3 セッションで MCP ツールがフォームやリンクで入力を求める）、**Workflow use**（`chat.workflowLaunch`）、Workflow の計画承認への変更案の入力、**`/memories` からの Memory の削除**（`Ctrl+D`）、**`--trust-workspace`**、ツール承認の Allow once／Deny once の順序、解析できない shell コマンドの自動拒否、サブエージェントの MCP の範囲、🔒 HTTP のリモート MCP サーバーの同一オリジンのリダイレクト、ヘッドレス実行の MCP サインインの再利用 | [53](../01_features/53_v234NewFeatures.md) |

**Hook のカテゴリ一致（v2.28.0）**: 公式 [Hook types](https://kiro.dev/docs/hooks/types/)（公式更新日 2026-10-10）の CLI タブは、`matcher` がツールのセレクターまたは正規表現であり、タグにはカテゴリ `read`・`write`・`shell`・`web`・`subagent`・`spec`・`context`、ソースセレクター `@builtin`・`@mcp`・`@powers`、MCP ツール用の `@<server>`・`@<server>/<tool>` があると説明しています。**V3 は CLI 2.x のツール名を展開しません。** `fs_read` や `grep` は V3 の ID でもタグでもないため、カテゴリのタグ（`read`）または V3 の ID（`read_file`、`grep_search`）を使います。旧名がどのグループに対応するかは公式 [Hooks migration](https://kiro.dev/docs/cli/v3/hooks-migration/#migrate-tool-matchers) にあり、V2 の端末 UI（v2.29.0 以降）での V2 エンジンのグループ一致と `tool_tags` は [22. Hooks](../01_features/22_Hooks.md) を参照してください。

> **V3 専用コマンドの扱い（v2.29.0〜v2.31.0 の追加分）**: `/memories`（Memory）、`/sandbox`（ローカルコマンドサンドボックス）、`/autonomous`（ローカル autonomous モード）は V3 専用です。`/sandbox`・`/autonomous` は [04_reference/02_slash-commands.md](../04_reference/02_slash-commands.md) に「V3 のみ」の節があり、コマンド数に含まれます（`/memories` は公式の Slash commands に見出しがなく、含まれません）。各詳細文書（[48](../01_features/48_v229NewFeatures.md)・[50](../01_features/50_v231NewFeatures.md)）を参照します。公式 [Slash commands](https://kiro.dev/docs/reference/slash-commands/) には `/sandbox` と `/autonomous` が掲載され（local V3）、`/memories` の見出しはありません（公式 [Memory](https://kiro.dev/docs/memory/) に記載）。


### v2.35.0〜v2.37.1 での追加（Approve for me・自動アップグレード・組織設定の追従ほか）

V3 限定の追加・変更は次のとおりです（出典は公式 Changelog [v2.35](https://kiro.dev/changelog/cli/2-35/)・[v2.36](https://kiro.dev/changelog/cli/2-36/)・[v2.37](https://kiro.dev/changelog/cli/2-37/)）。詳細は [01_features/54. v2.35〜v2.37 新機能](../01_features/54_v237NewFeatures.md) を参照してください。

| 版 | V3 の追加・変更 |
|----|---------------|
| v2.35.0 | **組織の MCP と Web ツールの設定への追従**（MCP サーバーと `web_search`・`web_fetch` を組織の設定で有効・無効に）、`/mcp` が組織のレジストリに隠された設定済みサーバーを表示、`kiro-cli mcp list` がスキップされたレジストリのサーバーを有効と表示しない、モデルが出力なしで拒否したときのループの修正、V2 セッション再開時の `default` エージェントの警告と planner の修正、HTTP 403 を返す MCP サーバーへの接続、`read_file` のオフセットの修正 |
| v2.36.0 | **Approve for me**（`/permissions` → **Policies**。ワークスペース単位の `approve-for-me` プリセット）、**サブコマンド単位の承認ルール**（`git stash *`）、`kiro-cli agent upgrade` と V3 セッションの権限の警告（V2 で許可されていたものを V3 のルールが拒否・非表示・承認要求にする場合）、`/spec` の質問数表示、shell ツールカードの題名、承認プロンプトのルール行 |
| v2.37.0 | ⚠ **V2 エージェントの起動時の自動アップグレードが既定で有効**（`chat.enableAutoAgentUpgrade` が未設定でも動く。`.json.bak` を作成）、承認プロンプトで複数行コマンドの先頭 1 行のみ表示（`Ctrl+O` で全体）、承認ルールのページの強調、`/spec` の表示でエスケープシーケンスを出力しない修正、V2 形式のエージェントで止まった `--no-interactive` 実行が `kiro-cli agent upgrade <directory>` を案内 |
| v2.37.1 | 出力上限で打ち切られた回答の案内、アイドル時の CPU 使用の低下、この版で開始したセッションが更新後もサインインを維持 |

> **V3 専用コマンドの扱い（v2.36.0）**: `/permissions`（**Policies** の **approve for me**・**ask for approval**）は対話型の V3 セッション専用で、[04_reference/02_slash-commands.md](../04_reference/02_slash-commands.md) に「V3 のみ」の節があり、コマンド数に含まれます。公式 [Slash commands](https://kiro.dev/docs/reference/slash-commands/#permissions) に掲載されています。

> **ACP のエンジン選択（v2.36.0）と サインイン（v2.37.0）**: `kiro-cli acp` は、v2.36.0〜v2.37.x では既定で V2 エンジンで動き、`acp.agentEngine` または `--agent-engine` で `v3` を選びました。**3.0.0 以降は、V3 を動かせる環境で既定が V3** です（例外あり。→ [13. ACP](../01_features/13_ACP.md)）。V3 の ACP のサインイン既定は v2.29.0 で変わっています（→ [13. ACP](../01_features/13_ACP.md)）。v2.37.0 からは、ターミナル認証を宣言する ACP クライアントが、サインアウト中の `kiro-cli acp` からターミナルでサインインできます。

### v3.0.0〜v3.14.0 での追加・変更（V3 の既定化・Classic の廃止・Hook の拡張・MCP の組織サインイン・VPC・バックグラウンドジョブ・kmux・テーマほか）

V3 が既定になった v3.0.0 以降の追加・変更は次のとおりです（出典は公式 Changelog [v3.0](https://kiro.dev/changelog/cli/3-0/)・[v3.1](https://kiro.dev/changelog/cli/3-1/)・[v3.2](https://kiro.dev/changelog/cli/3-2/)・[v3.2.1](https://kiro.dev/changelog/cli/3-2-1/)・[v3.3](https://kiro.dev/changelog/cli/3-3/)・[v3.4](https://kiro.dev/changelog/cli/3-4/)・[v3.5](https://kiro.dev/changelog/cli/3-5/)・[v3.6](https://kiro.dev/changelog/cli/3-6/)・[v3.7](https://kiro.dev/changelog/cli/3-7/)・[v3.8.0（Memory Across Devices）](https://kiro.dev/changelog/cli/memory-sync-in-kiro-cli/)・[v3.8.1](https://kiro.dev/changelog/cli/3-8-1/)・[v3.9](https://kiro.dev/changelog/cli/3-9/)・[v3.10](https://kiro.dev/changelog/cli/3-10/)・[v3.11](https://kiro.dev/changelog/cli/3-11/)・[v3.11.1](https://kiro.dev/changelog/cli/3-11-1/)・[v3.12](https://kiro.dev/changelog/cli/3-12/)・[v3.13](https://kiro.dev/changelog/cli/3-13/)。v3.6.1・v3.6.2・v3.7.1 は v3.6・v3.7 の Patches 節、v3.8.2 は v3.8.1 のページの Patches 節、v3.12.1 は v3.12 の Patches 節）。v3.10.1〜v3.10.3 は未反映です。v3.8.0 は番号でない名前の公式ページに掲載されています（系列ページ `3-8/` は 404。2026-12-01 の反映では公式未掲載として CLI 内蔵 changelog だけを出典にしていました）。詳細は [01_features/55. v3.0 新機能](../01_features/55_v30NewFeatures.md)・[01_features/56. v3.1〜v3.3 新機能](../01_features/56_v33NewFeatures.md)・[01_features/57. v3.4〜v3.8 新機能](../01_features/57_v34NewFeatures.md)・[01_features/58. v3.8.1〜v3.10 新機能](../01_features/58_v310NewFeatures.md)・[01_features/59. v3.11〜v3.13 新機能](../01_features/59_v313NewFeatures.md) を参照してください。

| 版 | 追加・変更 |
|----|-----------|
| v3.0.0 | ⚠ **V3 が対話型の既定のハーネス**（ヘッドレスは `--trust-all-tools` のとき V3、ACP は新しいクライアントが V3。既存の V2 利用者には先に確認）、⚠ **Classic インターフェースの廃止**（Classic を選ぶ起動には **Continue with V3** を提案）、⚠ **デスクトップアプリとインラインのオートコンプリートの廃止**（`kiro-cli` の単一バイナリ。`autocomplete`・`inline`・`translate`・`theme`・`dashboard` は使えず、`doctor` は `diagnostic` か `issue` を案内） |
| v3.1.0 | **`PreCompact`・`PostCompact` Hook**（CLI V3）、セッションのクレジット表示（`/usage`・ステータス行の **Session credits**・ワークフローのステップ行）、`KIRO_DEFAULT_SETTINGS`（macOS・Linux）、Session recap（`chat.enableSessionRecap`）、サブエージェントによる親の Memory の読み取り、通知の 1 行化、エージェントの `file://` リソースの上限（32 ファイル・100,000 文字） |
| v3.2.0 | **Mermaid 図の全画面ビューア**（`/diagram`・`Ctrl+]`・`chat.keybindings.viewDiagram`）、クライアント登録なしの MCP サインイン（Client ID Metadata Documents）、ワークフローのループの上限でのあと 1 回／完了の選択、autonomous モードでのワークフローの案内 |
| v3.2.1 | **Output details**（`/settings output-details`。`collapsed`・`lean`・`default`・`full`）、ツール呼び出しの見た目の統一、thinking の表示の移動、Linux でのデバイスフローのサインイン |
| v3.3.0 | **`/copy N`・`/copy last N`**、自動 compaction の閾値（`/settings` の **Compaction**・`compaction.autoCompactionThreshold`）、サブエージェントのタスクの表示、`/model` の操作、🔒 V2 エージェントのアップグレードで正規表現の許可ルールを広げない（`unconvertible-pattern`） |
| v3.4.0 | **`PreToolUse` の `updatedInput`・`PermissionRequest` Hook**、`/memories` の 4 つの選択（v3.5.0 でアクセスレベル 3 つと別のチェックボックスに戻る）、クラウドセッションのヘッドレス再開・ヨーロッパ（フランクフルト）・実行できないコマンドの非表示 |
| v3.5.0 | **クラウドセッションの VPC 接続**（公式 Changelog v3.5 は preview と記載）、**MCP の組織サインイン**（`kiro-cli mcp idp`・`--oauth-mode`・`--oauth-client-id`）、`auth.portalUrl`、`stream-json` の `errorType` |
| v3.6.0〜v3.6.2 | **`SubagentStop` Hook**、Hook の長い出力の全文保存、`/compact <指示>`、**`/recap`**、Notifications の設定、`cli_v2.enabled`（管理者が V2 を止める）、全ユーザー向けの Windows インストーラー、権限のプロンプトからの Approve for me の有効化 |
| v3.7.0・v3.7.1 | **`UserPromptSubmit` Hook によるプロンプトの拒否**、**MCP サーバーのスキル**、`.agents/skills`、`/sandbox` の `fsMode` と組織の設定、OSC 7577 による再開 |
| v3.8.0 | `/memories` の端末間の同期（**Sync memories across your account**）・取り込み・書き出し、3 つの選択肢（Use and create new memories・Use but don't create・Off）、一覧の同期の状態 |
| v3.8.1・v3.8.2 | **Kiro reviewer (Preview)**（`/review`）、V2 の AWS 呼び出しの承認、`kiro-cli acp` の V3 セッションが保存済みの compaction・Tool Search の設定を使う、tmux でのコピー。v3.8.2 はバグ修正と安定性の改善のパッチ |
| v3.9.0 | **バックグラウンドジョブ**（`Ctrl+B`・Jobs monitor・`chat.enableAutoBackground`）、**Power の Hook**（Agent Plugins 1.1 の `hooks.json`）、`/model` のピッカーの再設計、Spec mode のサブエージェントの削減、ACP の `--workspace-trust`、⚠ compaction の Hook の `matcher` が理由を選ぶ、⚠ Power の manifest の厳格化、`oauth.issuer`、サンドボックスでの Kiro のフォルダの保護 |
| v3.10.0 | **`!` のライブターミナルカード**（`Ctrl+\`）、**`chat.mouseCapture`**・ダブルクリック／トリプルクリックのコピー、⚠ シェルの変数の権限ルール、⚠ MCP サーバーごとのサインイン（一部はサインインし直し）、⚠ アップグレードしたエージェントのファイルパス規則、V2 の `use_aws` の制限 |
| v3.11.0・v3.11.1 | **`kiro-cli login --use-device-flow` の組織の ID プロバイダー対応**、**ヘッドレスの `--workspace-trust=untrusted`**（フォルダ自身の設定と Hook を読み込まない。サンドボックスではない）、ACP クライアントへのサンドボックスの適用。v3.11.1 は **MCP App のビュー**（`Alt+O`）、Post Tool Use Hook の `systemMessage` のチャット表示、`kiro-cli diagnostic`・`kiro-cli issue` の認証情報の伏せ字化 |
| v3.12.0・v3.12.1 | **kmux**（`kiro-cli kmux`・`Ctrl+Q` 2 回）、**`/theme` とテーマファイル**、端末のタイトルにセッション名（既定）、MCP の `requestTimeout`・`oauthScopes`・スキルの付属ファイル・Power の入力、`SessionStart`／`SessionEnd` Hook のセッションの種類、ワークフローの `include`、⚠ `@file` の参照とファイルの添付がシンボリックリンクをたどらない。v3.12.1 は kmux の文言のパッチ |
| v3.13.0 | ⚠ **Approve for me が 1 回のブロックで確認を求める**（回数を変更可）、**fullscreen の SSH／tmux 向けの差分の再描画**、Kiro からのお知らせ、`oauth.resource`（Microsoft Entra ID）、`welcome.tips`、macOS・Windows のサンドボックスの強化（Windows は管理者として `/sandbox setup` を再実行） |
| v3.14.0 | ⚠ **セッション間のメッセージを送る前に Kiro が確認**（許可ルールがある場合を除く）、**kmux のレイアウトを Kiro に頼む**（`kiro-cli kmux` の `layout`・`show`・`tab new`）、Windows の kmux は Kiro のホームが自分専用のときだけ動く（`KMUX off:`）、kmux のキーボード・マウスの操作、端末 UI の起動の高速化（まれな言語の構文の色は出ない）、`christmas` テーマ、ヘッドレスのクレジットと経過時間、`KIRO_CLI_CLIENT_APPLICATION` |

> **V3 専用コマンドの扱い（v3.0.0 以降）**: 公式 [Slash commands](https://kiro.dev/docs/reference/slash-commands/)（Page updated: December 8, 2026）は、`/permissions`・`/sessions`・`/config`・`/powers`・`/diagram`・`/autonomous`・`/sandbox`・`/workflow`・`/spec`・`/upgrade-agent`・`/recap` を、V3 専用の別枠ではなく、ほかのコマンドと同じ扱いで掲載しています。本サイトの [04_reference/02_slash-commands.md](../04_reference/02_slash-commands.md) は、見出し数をコマンド数の正準値（現在 54）とし、これらの 11 コマンドにも、「V3 のみ」と導入版を書いた節を持ちます。v3.8.1 の `/review` は、公式 Slash commands が V2／V3 を明記していないため、この 11 コマンドに数えていません（節は持ち、コマンド数に含みます）。

---

## Breaking changes（v2 → v3）

v3 は **後方互換ではない変更**を含みます。切り替え前に確認してください。

| 領域 | 変更内容 |
|------|----------|
| **権限** | `--trust-all-tools` / `/tools trust` を **`permissions.yaml`** で置換（※v2.24.0 で V3 にもセッション限定の自動承認 `/tools trust-all` が追加。公式 [Permissions](https://kiro.dev/docs/permissions/) は `--trust-all-tools` が CI 向けのセッション単位の上書きとして引き続き動作すると説明） |
| **Hooks** | 埋め込み hooks を**独立ファイル** `.kiro/hooks/*.json` へ。トリガ名は PascalCase |
| **Agent 設定** | `toolsSettings` を **`permissions`** フィールドへ、個別ツール ID を**タグ**へ |
| **aws_tool** | **削除**（MCP サーバーで代替。公式の移行手順 5 は、`.kiro/settings/mcp.json` に AWS の MCP サーバーを追加する例を示している） |
| **セッション形式** | V3 は別のセッションストアを持つ。V3 は V2 のセッションを V3 のコピーとして再開でき（`/sessions`・`--resume`・`--resume-id`）、**V2 は V3 のセッションを開けない**。切り替え前に `~/.kiro/sessions/` をバックアップ推奨 |
| **サブエージェントの権限** | サブエージェントのツール呼び出しは、親のセッションのポリシーも許可するときだけプロンプトなしで動く。以前はサブエージェント自身の承認済みツールが、親が許可しなくても動いた。ヘッドレスでは拒否される（公式 [Sub-agent permissions](https://kiro.dev/docs/custom-agents/subagents/#sub-agent-permissions)） |
| **Classic インターフェース**（v3.0.0） | 廃止。Classic を選ぶ起動は V3 を提案される |
| **デスクトップアプリ・オートコンプリート**（v3.0.0） | 廃止。`autocomplete`・`inline`・`translate`・`theme`・`dashboard` は使えない。`doctor` は `diagnostic` か `issue` を案内 |

> **移行手段（v2.14.0 で追加）**: V2 のカスタムエージェント設定は **`/upgrade-agent`**（V3 セッション内で実行）で V2/V3 両対応の universal 形式へ変換できます。公式 [v3 概要](https://kiro.dev/docs/cli/v3/) も同コマンドと [migration guide](https://kiro.dev/docs/cli/v3/upgrade-agent/) を案内しています。→ [01_features/34. v2.14 /upgrade-agent](../01_features/34_v214UpgradeAgent.md)
>
> ⚠️ **Supervised mode についての注記**: 公式 [Changelog v2.14](https://kiro.dev/changelog/cli/2-14/)（v2.14.0）のバグ修正には「[V3] supervised モードのターン承認がセッション再開後も維持される」という項目があり、当時 V3 に supervised モードが存在したことが分かります。しかし、**2026-08-16 時点の公式 v3 概要ページ（[What's new in CLI 3.0](https://kiro.dev/docs/cli/v3/)）の Feature overview 表・Breaking changes 表のいずれにも「Supervised mode」の記載は存在しません**（旧版で本サイトが出典としていた「Removed（permissions.yaml で代替）」という記載も現行ページには見当たりません）。現状は公式ドキュメント上で言及が確認できないため、本サイトも断定を避け、Changelog の事実のみを記録します。

### v2 の類似機能を置き換える新機能（Tangent）

Breaking changes（置換・削除）とは別に、v2 に**名前や見た目が似た機能があった**ため注意が必要な新機能もあります。

| 領域 | 状況 |
|------|------|
| **Tangent**（`/tangent`） | 公式 [Feature overview](https://kiro.dev/docs/cli/v3/)（2026-08-12 更新版）ではステータス **「✅ New」**、Change from 2.x は「Named, nestable side-conversations」。公式 [Tangent ページ](https://kiro.dev/docs/cli/chat/tangent/) は「This page covers tangent in CLI 3.0 ... The earlier experimental tangent mode behaves differently — a single checkpoint toggled with `/tangent` or `Ctrl+T`, with no naming or nesting」と明記し、V2 classic 版とは**別物**であることを明示。コマンド名 `/tangent` は同じですが、V3 版は名前付き・ネスト可能・ビジュアルピッカー（`/tangent ls`）対応という別仕様です（→ [01_features/35. v2.16 Tangent（V3側枝会話）](../01_features/35_v216Tangent.md)、[04_reference/02_slash-commands.md](../04_reference/02_slash-commands.md#tangent)） |

> 📝 **旧記述の訂正（2026-08-16）**: 本サイトは以前、Tangent を「⬆️ Enhanced（強化）」と分類し、公式が「replace the single-checkpoint experiment」と記載していると引用していましたが、現行の公式 Feature overview 表のステータスは **「✅ New」** であり、該当の引用文は現行公式ページのいずれにも存在しません。上記表は現行記述に基づき修正しています。

---

## Known gaps（既知の制限）

公式 [Upgrade from CLI 2.x](https://kiro.dev/docs/cli/v3/)（Page updated: 2026-11-03）の「Remaining differences from V2」と、公式 [Choose an agent harness](https://kiro.dev/docs/cli/agent-harness/) をもとにしています。

| 制限 | 内容 |
|------|------|
| **セッション再開の非互換** | **V3 セッションは V2 で再開できません**（保存形式が異なる）。V2 のセッションは V3 のコピーとして再開できます |
| **ワークスペースのチェックポイント** | 実験機能の `/checkpoint` は V3 にありません。V3 は会話の分岐を再訪する `/rewind` を提供します。ファイルの復元はバージョン管理で行います |
| **glibc が古い Linux** | V3 が必要とする版より glibc が古い Linux では、ハーネスを指定しない起動は V2 で開きます。`kiro-cli --v3` は「V3 is currently not supported on this system」で止まります（macOS と Windows は常に V3 を動かせます） |
| **Classic インターフェース** | どちらのハーネスでも動きません。ターミナル UI（V3 または V2）を使います |

> 📝 **旧記述の訂正（2026-11-17）**: 本サイトは以前、Known gaps に「Amazon Linux 2 非対応」と「非 TUI（Classic）モード非対応」を載せていました。現行の公式 Upgrade from CLI 2.x の「Remaining differences from V2」には前者の記載がなく、Classic は 3.0.0 で V2 でも動かなくなったため、上の表に置き換えました。公式 [Installation](https://kiro.dev/docs/getting-started/installation/)（Page updated: 2026-11-12）は、Amazon Linux 2023 を RPM リポジトリでのインストール対象とし、glibc 2.34 以降向けの zip と、それより古い glibc 向けの musl 版の zip を案内しています。Amazon Linux 2 の可否は、公式が現行のページで述べていないため**未確認**です。

---

## 環境の確認

v3 を試す前後の環境確認には `kiro-cli diagnostic` が使えます（公式 v3 ドキュメントでも環境検証ツールとして案内）。

```bash
# 環境の診断テストを実行（出力形式は plain / json / json-pretty）
kiro-cli diagnostic
kiro-cli diagnostic --format json-pretty
```

---

## 関連リンク

### 本セクション内
- [01. 仕様駆動開発（Spec-driven development）](01_spec-driven-development.md)
- [02. Kiro IDE 版との比較](02_kiro-ide-vs-cli.md)

### 本サイトの関連文書
- [01_features/30. v2.8 / V3 プレビュー](../01_features/30_v28V3Preview.md) — v2.8.0 / v2.8.1 の事実と `--v3` の入口
- [01_features/33. v2.13 Introspect サブエージェント・グローバル hooks](../01_features/33_v213IntrospectGlobalHooks.md) — v2.13.0 の V3 追加機能
- [01_features/34. v2.14 /upgrade-agent](../01_features/34_v214UpgradeAgent.md) — V2 → V3 エージェント設定移行（v2.14.0）
- [01_features/41〜46. v2.22〜v2.27 新機能](../01_features/46_v227NewFeatures.md) — Workflows・`/tools trust-all`・Output style・`SessionEnd`・保存済みプロンプトのコマンド化ほか（[41](../01_features/41_v222NewFeatures.md)・[42](../01_features/42_v223NewFeatures.md)・[43](../01_features/43_v224NewFeatures.md)・[44](../01_features/44_v225NewFeatures.md)・[45](../01_features/45_v226NewFeatures.md)・[46](../01_features/46_v227NewFeatures.md)）
- [07_aidlc/](../07_aidlc/README.md) — AI-DLC（AWS Labs OSS 方法論）。v3 の純正 Spec agent とは別物（→ [01. 仕様駆動開発](01_spec-driven-development.md) の比較表）
- [01_features/55. v3.0 新機能](../01_features/55_v30NewFeatures.md) — V3 の既定化・Classic／デスクトップアプリ／オートコンプリートの廃止・デスクトップアプリからの移行
- [01_features/56. v3.1〜v3.3 新機能](../01_features/56_v33NewFeatures.md) — compaction の Hook・セッションのクレジット・Output details・`/diagram`・`/copy N`
- [01_features/57. v3.4〜v3.8 新機能](../01_features/57_v34NewFeatures.md) — Hook の拡張（`updatedInput`・`PermissionRequest`・`SubagentStop`・`UserPromptSubmit`）・MCP の組織サインイン・VPC のクラウドセッション・MCP サーバーのスキル・`/recap`
- [01_features/58. v3.8.1〜v3.10 新機能](../01_features/58_v310NewFeatures.md) — Kiro reviewer (Preview)・バックグラウンドジョブ・Power の Hook・ライブターミナルカード・マウスの扱い・MCP サーバーごとのサインイン
- [01_features/59. v3.11〜v3.13 新機能](../01_features/59_v313NewFeatures.md) — kmux・テーマ・組織サインイン・信頼しないヘッドレス実行・Approve for me の確認条件・MCP App のビュー・fullscreen の SSH／tmux 対応
- [01_features/54. v2.35〜v2.37 新機能](../01_features/54_v237NewFeatures.md) — Approve for me・V2 エージェントの起動時の自動アップグレード・組織の MCP と Web ツールの設定への追従・ACP のサインインとエンジン選択
- [01_features/47〜53. v2.28〜v2.34 新機能](../01_features/53_v234NewFeatures.md) — Hook のカテゴリ一致・Memory・サンドボックス・autonomous・`KIRO_HOME`・Workflows の拡張・ワークスペースの信頼確認・MCP elicitation・Workflow use ほか（[47](../01_features/47_v228NewFeatures.md)・[48](../01_features/48_v229NewFeatures.md)・[49](../01_features/49_v230NewFeatures.md)・[50](../01_features/50_v231NewFeatures.md)・[51](../01_features/51_v232NewFeatures.md)・[52](../01_features/52_v233NewFeatures.md)・[53](../01_features/53_v234NewFeatures.md)）
- [02_update/01_changelog.md](../02_update/01_changelog.md) — v2.8.0 / v2.8.1 の変更履歴

### 公式情報源
- [Kiro CLI v3 概要（What's new in CLI 3.0）](https://kiro.dev/docs/cli/v3/)
- [Spec-driven development（機能自体）](https://kiro.dev/docs/specs/)
- [新機能一覧（New features in 3.0）](https://kiro.dev/docs/cli/v3/)
- [Tangent](https://kiro.dev/docs/cli/chat/tangent/)
- [Permissions（機能自体）](https://kiro.dev/docs/permissions/) ／ [Hooks（機能自体）](https://kiro.dev/docs/hooks/) ／ [Agent config changes（v3移行）](https://kiro.dev/docs/custom-agents/configuration-reference/)
- [Upgrading agent configs（`/upgrade-agent`）](https://kiro.dev/docs/cli/v3/upgrade-agent/)
- [Workflows](https://kiro.dev/docs/workflows/) ／ [Hook types](https://kiro.dev/docs/hooks/types/) ／ [Install powers](https://kiro.dev/docs/powers/installation/)
- [Memory](https://kiro.dev/docs/memory/) ／ [Local command sandbox](https://kiro.dev/docs/sandbox/)（Kiro IDE と Kiro CLI の両方を扱うページです。CLI の記述だけを参照してください）
- [Migrate an ACP client to CLI V3](https://kiro.dev/docs/cli/v3/acp-migration/)

---

**最終更新**: 2026-12-30（v3.14.0 の追加・変更を追加）／ 2026-12-22（v3.11.0〜v3.13.0 の追加・変更を追加）／ 2026-12-10（v3.8.1〜v3.10.0 の追加・変更を追加し、v3.8.0 の出典を公式の名前付きページに差し替え）／ 2026-12-01（v3.4.0〜v3.8.0 の追加・変更を追加）／ 2026-11-17（v3.0.0〜v3.3.0 の追加・変更、V3 の既定化、Classic の廃止、Known gaps の更新）／ 2026-11-03（v2.35.0〜v2.37.1 の V3 追加・変更を追加）／ 2026-10-25（v2.33.1・v2.34.0 の V3 追加・変更を追加し、v2.33.0 の出典を公式 Changelog に更新）／ 2026-10-21（v2.28.0〜v2.33.0 の V3 追加・変更（Hook のカテゴリ一致、Memory、サンドボックス、autonomous、`KIRO_HOME`、Workflows の拡張、フォルダの信頼確認ほか）と、CLI 3.0 での V3 既定化・Classic からの切り替え提案の注記を追加。v2.27.1 の出典を公式 Changelog の Patches 節に更新）
**対象バージョン**: Kiro CLI v3.14.0（v3.0.0 で V3 が対話型の既定。v2.8.x〜v2.37.x は `--v3` による Early Access）
