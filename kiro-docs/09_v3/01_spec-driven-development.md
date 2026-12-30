[ホーム](../README.md) > [Kiro CLI v3](README.md) > 仕様駆動開発

# 09-01. 仕様駆動開発（Spec-driven development）— CLI での実践

> 📌 本ページは Kiro CLI v3 の機能を扱います。v3.0.0 以降、V3 は対話型の既定です（V2 を選んだ環境では `kiro-cli --v3` で V3 を選びます）。仕様は公式ドキュメントの更新に追従して見直します（→ [09. v3 概要](README.md)）。

**出典（一次情報）**:
- [Spec-driven development（公式・機能自体）](https://kiro.dev/docs/specs/)
- [Feature Specs（公式）](https://kiro.dev/docs/specs/feature-specs/)
- [Kiro CLI v3 概要（公式・Upgrade from CLI 2.x の「What's new in V3」）](https://kiro.dev/docs/cli/v3/)

> **出典URLについての注記**: 旧 `/docs/cli/v3/specs/` は `/docs/specs/` への移転スタブです（2026-08 のドキュメント再構成）。本ページの出典は移転先の現行 URL に更新済みです（2026-08-16 確認）。

> **クラウドセッションでの `/spec`**: 公式 [Slash commands](https://kiro.dev/docs/reference/slash-commands/#spec)（Page updated: December 8, 2026）は、クラウドセッションの実行中は `/spec` が使えないと書き、公式 [Cloud sessions](https://kiro.dev/docs/cloud-sessions/)（Page updated: November 20, 2026）は `/spec` がローカルのマシンを指すと説明しています。
>
> **照合した公式ページ**: 本ページの本文全体を、引用している公式ページの現行の内容と照合しました。Page updated は、Specs・Feature Specs が November 15, 2026、Kiro CLI v3 概要が November 3, 2026、Quick Spec が August 4, 2026、Hooks が November 15, 2026、Hook types・Migration guide・Terminal UI が December 8, 2026 です（ほかに公式 Changelog [v2.15](https://kiro.dev/changelog/cli/2-15/)・[v2.20](https://kiro.dev/changelog/cli/2-20/)・[v3.9](https://kiro.dev/changelog/cli/3-9/)）。

---

## 仕様駆動開発とは

**仕様駆動開発（Spec-driven development）** は、いきなりコードを書くのではなく、**「要件 → 設計 → タスク」を順に固めてから実装する**進め方です。Kiro CLI v3 には、この進め方を担う**組み込みの Spec agent** が用意されています。

ねらいは「**計画してから実行する（plan-then-execute）**」こと。あいまいな指示で AI に丸投げするのではなく、**何を作るか（要件）→ どう作るか（設計）→ どの順で作るか（タスク）**を文書として残し、合意してから実装に入ります。生成物はすべてファイルとして残るため、**レビュー・編集・追跡**ができます。

---

## ワークフロー（3 フェーズ＋実行）と生成ファイル

Spec agent のワークフローは **要件・設計・タスクの 3 フェーズ**で計画を固め、その後 **Execution（実行）** へ進みます。**ファイルを生成するのはこの 3 フェーズ**で、各フェーズが `.kiro/specs/<name>/` に 1 つずつ生成します（公式 Specs「Three-Phase Workflow」と CLI の Getting Started「artifacts are generated in `.kiro/specs/<name>/`」）。**Execution はフェーズではなく実行段階**で、ファイルを新規生成せず、上記 3 ファイルを更新しながら進みます。フェーズの区切りでユーザーが内容を編集できます。

| ステップ | 内容 | 生成ファイル |
|---------|------|-------------|
| **Requirements / Bug Analysis**（フェーズ 1） | Feature Specs は受入基準を含む要件を定義。Bugfix Specs はバグの現在・期待・不変の挙動を分析 | Feature Specs: `.kiro/specs/<name>/requirements.md`／Bugfix Specs: `.kiro/specs/<name>/bugfix.md` |
| **Design**（フェーズ 2・設計） | アーキテクチャ・設計を記述 | `.kiro/specs/<name>/design.md` |
| **Tasks**（フェーズ 3・タスク） | 依存関係を追跡した順序付き実装計画 | `.kiro/specs/<name>/tasks.md` |
| **Execution**（実行段階・※フェーズではない） | タスクを実行し進捗を追跡（実行方式は次節「タスク実行」を参照） | （新規生成なし。上記ファイルを更新しながら進行） |

> 📝 **生成ファイル名の訂正（2026-08-16）**: Bugfix Specs は `requirements.md` ではなく **`bugfix.md`** を生成します（公式 [Specs](https://kiro.dev/docs/specs/) の Core Structure「requirements.md (or bugfix.md)」より）。旧版の本ページはタイプを問わず `requirements.md` と記載していましたが誤りです。

---

## CLI での使い方（`/spec` コマンド）

```bash
# V3 エンジンで起動
kiro-cli --v3

# spec の一覧・選択
> /spec

# 新規 spec を作成（要件定義から開始）
> /spec new add-user-auth

# 既存 spec を再開
> /spec add-user-auth

# タスクを自律実行（依存関係のないタスクは並列実行）
> /spec run add-user-auth
```

- **`/spec`**: spec の一覧を示し、Spec mode に切り替える（公式 Slash commands「List specs and switch to spec mode」）。
- **`/spec new <name>`**: 新規作成。エージェントが Spec mode に切り替わり、spec の種類（Feature・Bug・Quick Spec）を尋ねます（公式 Specs の CLI の Getting Started）。**v2.15.0 以降**、spec 名を指定した直後に「このspecが何をカバーするか」を尋ねるガイド付き説明ステップが追加されました。ここで入力した説明はエージェントが要件を生成する際のground truth（正解データ）として使用され、spec名のみから推測するよりも精度の高い要件定義が可能になります（出典: [公式Changelog v2.15](https://kiro.dev/changelog/cli/2-15/)、詳細: [Specs（公式）](https://kiro.dev/docs/specs/)）。
- **`/spec <name>`**: 既存 spec を再開。
- **`/spec run <name>`**: `tasks.md` のタスクを実行します。**v2.20.0+** では、専用の全画面タスク実行ビューが開き、リアルタイム進捗を追跡できます。実行開始前にタスクスコープを選択でき、途中で中断できます（公式 Specs「Task Execution」）。詳細: [39. v2.20 新機能](../01_features/39_v220NewFeatures.md)。
- **`/spec view <name> [requirements|design|tasks]`**: spec の文書を 1 つ開きます（公式 Slash commands）。
- **`/spec analyze_requirements [name]`**: spec の要件のあいまいさ・矛盾・受入基準の漏れを分析します。名前を省くと、`requirements.md` を持つ spec を検索できる一覧から選びます（公式 Slash commands。公式 Specs の Capability 表では Analyze Requirements は IDE と CLI が ✓）。
- **フェーズのチェックポイントでのレビュー**: 各フェーズのチェックポイントで `Ctrl+X` を押すと、そのフェーズの文書を読んで行ごとのコメントを付けられ、チェックポイントの質問に答えるとコメントが 1 つの修正依頼としてエージェントに送られます（公式 Specs の CLI の Getting Started。ショートカットは公式 [Terminal UI の Spec review](https://kiro.dev/docs/cli/terminal-ui/#spec-review)）。

> 🆕 **v3.9.0 の Spec mode の変更**: Spec mode は spec 文書ごとに別のサブエージェントを起動しなくなり、タスクのツールはワークスペースの中の `tasks.md` だけを扱います（公式 [Changelog v3.9](https://kiro.dev/changelog/cli/3-9/) の Improvements「Spec mode uses fewer subagents」）。CLI 内蔵 changelog 3.9.0 は、後半を security の項目「Spec task tools refuse a `tasks.md` outside the workspace instead of reading or writing it」としています。あわせて v3.9.0 以降の V3 のセッションでは多くのサブエージェントがバックグラウンドで始まりますが、spec の作業は会話の中に残ります（公式 [Terminal UI の Background jobs](https://kiro.dev/docs/cli/terminal-ui/#background-jobs)、Page updated: December 8, 2026。→ [58. v3.8.1〜v3.10 新機能](../01_features/58_v310NewFeatures.md)）。

> 🆕 **v3.14.0 の Spec のタスクの表示**: Spec のタスクの ID と名前が、アクティビティトレイ・タスク画面・アラートで、端末のエスケープシーケンスを通さず、プレーンテキストで表示されるようになりました（公式 [Changelog v3.14](https://kiro.dev/changelog/cli/3-14/) の Fixes）。

> 🆕 **v3.12.0 の `/spec` の修正**: `/spec` の親タスクが、必須のサブタスクが残っている間は完了しなくなりました（公式 [Changelog v3.12](https://kiro.dev/changelog/cli/3-12/) の Fixes）。

> 💡 **タスク実行は並列 wave 方式（IDE/CLI/Web 共通）**: 公式 [Specs](https://kiro.dev/docs/specs/) の「Running tasks in parallel」節は、Kiro が `tasks.md` の依存関係グラフを構築し、依存のないタスクを **wave（波）** としてまとめて並列実行すると説明しています（"Waves execute sequentially; tasks within a wave execute concurrently"）。この記述は IDE/CLI/Web の区別なく提示されており、Capability 比較表でも「Parallel task execution」は IDE/CLI/Web/Mobile すべてに ✓ が付いています。CLI 固有の実行順序（サーフェス限定の逐次実行）を裏付ける公式記述は見当たりません。

> 📝 **旧記述の訂正（2026-08-16）**: 本ページは以前「公式 CLI specs は `/spec run` を『tasks run sequentially with verification between steps』と記載」「IDE 版の並列 wave 実行との違いがある」としていましたが、現行の公式 [Specs](https://kiro.dev/docs/specs/) ページには当該引用文は存在せず、並列 wave 実行は IDE/CLI/Web 共通の記述に変わっています。CLI 固有のタスク実行順序に関する詳細ページ（例: 2.x reference 等）は別途確認できていないため、断定的な「CLIは逐次」という記述を削除し、確認できた事実のみを記載しています。

---

## 2 つのタイプ（＋ Quick Spec という軽量変種）

spec を始めるとき、目的に応じて選びます。公式 [Specs](https://kiro.dev/docs/specs/) は「Kiro supports **two types** of specs」と明記しており、タイプは以下の 2 つです。

| タイプ | 用途 |
|--------|------|
| **Feature Specs** | 新機能の開発（要件 → 設計 → タスクをしっかり固める）。**Requirements-First**（要件から開始）と **Design-First**（設計から開始）の 2 ワークフローを選べる |
| **Bugfix Specs** | バグ修正向け。バグの現在の挙動・期待される挙動・変更してはいけない挙動を分析してから設計・タスクへ進む。生成ファイルは `requirements.md` ではなく **`bugfix.md`** |

**Quick Spec** は、承認ゲート（フェーズごとの確認）を省略し、要件・設計・タスクの 3 ファイルを一度に生成するセッションのモードです（公式 [Quick Spec](https://kiro.dev/docs/specs/quick-spec/)「Quick Spec is a session mode」）。公式 Specs は Feature Specs の節で「For well-understood features, you can also use Quick Spec」と案内し、公式 [Feature Specs](https://kiro.dev/docs/specs/feature-specs/) は「For well-understood features where you trust Kiro's output, Quick Spec runs all three phases automatically without approval gates between them」と説明しています。CLI の `/spec new` では、Feature・Bug と並んで Quick Spec を選びます（公式 Specs の CLI の Getting Started）。生成物は標準の Feature Spec と同じ形式です（公式 Quick Spec の FAQ）。

> 📝 **旧記述の訂正（2026-08-16）**: 本ページは以前「3 つのタイプ（Build a Feature／Fix a Bug／Quick Spec）」としていましたが、公式は「2 タイプ（Feature Specs／Bugfix Specs）＋ Quick Spec という軽量変種」という構造で説明しています。上記は現行公式に基づき修正しています。
>
> 📝 **旧記述の訂正（2026-12-10）**: 本ページは以前、Quick Spec を「上記 2 タイプのいずれかを選んだ後に使える軽量オプション」としていましたが、現行の公式は Quick Spec をセッションのモードとし、Feature Specs の節で案内しています。Bugfix Specs で Quick Spec を使えるとする記載はないため、上記のとおり修正しました。

---

## ポータビリティ（CLI と IDE で共有）

spec の文書は、プロジェクトの `.kiro/specs/` に保存されます（公式 Specs の CLI の Getting Started）。現行の公式のサーフェス間の扱いの記述は次のとおりです。

- 公式 [Kiro CLI v3 概要](https://kiro.dev/docs/cli/v3/) は、CLI V3 が Kiro IDE・Kiro Web と同じ統一のエージェントハーネスを使い、対応する `.kiro` の構成をサーフェス間で持ち運べると説明しています（「lets supported `.kiro` configuration travel between surfaces」）
- 公式 [Cloud sessions](https://kiro.dev/docs/cloud-sessions/) は、リポジトリの `.kiro/` にコミットした steering・specs・カスタムエージェント・hooks・MCP サーバーが、クラウドセッションに自動で適用されると説明しています
- 公式 Specs は、Kiro Web で作った文書を Kiro IDE で続けるには、ブラウザで **Download** を選んで `.md` を保存すると案内しています
- 公式 Quick Spec は、Quick Spec の生成物が標準の Feature Spec と同じ形式で、どの Spec のワークフローでも続けられると説明しています

> 📝 **旧記述の訂正（2026-12-10）**: 本ページは以前「`.kiro/specs/` はすべての Kiro サーフェス（IDE / CLI / Web）で共有され、同一フォーマット」と書いていましたが、現行の公式 Specs にはこの記述がありません。上記は、現行の公式で確かめられた記述だけにしています。CLI で作った spec を IDE で開いて続けられることを示す手順は、現行の公式 Specs に記載がなく、実機でも**未確認**です。

```
プロジェクト/
└── .kiro/
    └── specs/
        └── add-user-auth/
            ├── requirements.md
            ├── design.md
            └── tasks.md
```

---

## Spec agent と権限・Hooks・MCP

Hooks には spec のタスクの実行の前後で発火するトリガーがあります。公式 [Hook types](https://kiro.dev/docs/hooks/types/)（Page updated: December 8, 2026）は **Pre Task Execution**（spec のタスクの実行が始まる前）と **Post Task Execution**（spec のタスクの実行が終わった後）を、CLI では V3 で使えるトリガーとして載せ、公式 [Migration guide](https://kiro.dev/docs/cli/v3/migration-guide/) はその名前を `PreTaskExec`・`PostTaskExec` としています。タスクの実行の前の準備や検証、実行の後のテストや lint に使えます（→ [09. v3 概要](README.md) の Hooks 節、[公式 Hooks](https://kiro.dev/docs/hooks/)）。

> 📝 **旧記述の訂正（2026-12-10）**: 本ページは以前「Spec agent は標準のエージェントなので、v3 の権限（`permissions.yaml`）・Hooks・MCP 設定が同様に適用される」と書いていましたが、現行の公式 Specs・Kiro CLI v3 概要・Hooks にこの記述はありません。権限と MCP の設定が Spec agent にどう適用されるかは、公式に記載がなく**未確認**です。

---

## AI-DLC（`07_aidlc`）との違い

本サイトには既に [07_aidlc/](../07_aidlc/README.md) として **AI-DLC（AWS Labs の OSS 方法論）** の解説があります。v3 の **Kiro 純正 Spec agent** とは**別物**なので、混同しないよう違いを整理します。

| 観点 | Kiro Spec（v3・本セクション） | AI-DLC（[07_aidlc](../07_aidlc/README.md)） |
|------|------------------------------|---------------------------------------------|
| 提供元 | **Kiro 純正**（組み込みエージェント） | **AWS Labs OSS**（MIT-0） |
| 実体 | エンジン内蔵の Spec agent ＋ `/spec` コマンド | Markdown の指示書群（Steering Files） |
| 配置 | `.kiro/specs/` | `.kiro/steering/` |
| 位置付け | v3 のコア機能 | Kiro CLI で使える「選択肢」の 1 つ。Spec agent 上でも併用可能 |

> どちらも「AI にすぐコードを書かせず、要件・設計を経てから実装する」という思想は共通します。AI-DLC は**ツール非依存の方法論**、Kiro Spec は**v3 エンジンに統合された純正機能**、という違いがあります。

---

## 関連リンク

### 本セクション内
- [09. Kiro CLI v3 概要](README.md)
- [02. Kiro IDE 版との比較](02_kiro-ide-vs-cli.md)
- [39. v2.20 新機能](../01_features/39_v220NewFeatures.md) — 全画面 Spec タスク実行・Preserve scrollback・V3 `/powers`

### 本サイトの関連文書
- [07_aidlc/](../07_aidlc/README.md) — AI-DLC（AWS Labs OSS 方法論）
- [01_features/03. Plan Agent](../01_features/03_PlanAgent.md) — v2 系の計画立案エージェント（参考）
- [02_update/01_changelog.md](../02_update/01_changelog.md) — v2.8.0 / v2.8.1

### 公式情報源
- [Spec-driven development（機能自体）](https://kiro.dev/docs/specs/)
- [Feature Specs](https://kiro.dev/docs/specs/feature-specs/)
- [Kiro CLI v3 概要](https://kiro.dev/docs/cli/v3/)

---

**最終更新**: 2026-12-30（v3.14.0 の Spec のタスクのプレーンテキスト表示を追記）／ 2026-12-22（v3.12.0 の `/spec` の親タスクの修正を追記）／ 2026-12-10（本文全体を引用している公式ページの現行の内容と照合し、`/spec` のサブコマンド・Spec mode の種類の選択・チェックポイントのレビュー・v3.9.0 の Spec mode の変更を追記。Quick Spec・ポータビリティ・Spec agent の権限の記述を現行の公式に合わせて訂正）／ 2026-12-01（`/spec` のクラウドセッションでの扱いを公式の現行ページと照合して追記）／ 2026-11-17（V3 が既定になったことに合わせて冒頭の注記を更新）／ 2026-08-29（v2.20.0 の `/spec run` 全画面タスク実行、リアルタイム進捗、実行前スコープ選択を反映）
**対象バージョン**: Kiro CLI v3.14.0（v3.0.0 で V3 が対話型の既定）
