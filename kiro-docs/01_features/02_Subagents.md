[ホーム](../README.md) > [機能詳細ガイド](README.md) > サブエージェント（Subagents）

---

# Kiro CLI サブエージェント機能（Subagents）

**出典**: [【Kiro CLI v1.23.0】サブエージェント機能のご紹介](https://zenn.dev/aws_japan/articles/a2a33ed9a1e712) - Zenn記事 by konippi、[公式Changelog v2.0.0](https://kiro.dev/changelog/cli/2-0/)、[Terminal UI](https://kiro.dev/docs/cli/terminal-ui/)

## 概要

Kiro CLI v1.23.0（2025年12月18日リリース）で追加されたサブエージェント機能について詳細に解説します。この機能により、複雑なタスクを専門化されたエージェントに委譲し、並列実行可能になりました。メインエージェントのコンテキストを保ちながら、独立したサブエージェントが自律的にタスクを処理します。

## サブエージェント機能詳細

### 基本概念

サブエージェント機能は、複雑なタスクを専門化されたエージェントに委譲し、並列実行可能にするツールです。メインエージェントのコンテキストを保ちながら、独立したサブエージェントが自律的にタスクを処理します。

> **重要**: 既存のエージェント設定でツールを制限している場合は、`subagent`ツールを許可リストに追加する必要があります。

### 主な機能

#### 1. 自律実行
- 独自のコンテキストで独立して実行される
- メインエージェントから独立したランタイム環境

#### 2. リアルタイム進捗追跡
- タスク実行中の状態をリアルタイムで確認可能
- 複数のサブエージェント並列実行時の状況把握

#### 3. コアツールへのアクセス
- ファイル読み書き（read/write）
- コマンド実行（shell）
- MCPツールの使用

#### 4. 並列実行
- 複数のサブエージェントを同時実行して効率的にタスクを処理
- フロントエンド・バックエンドの同時開発など

#### 5. 結果の自動集約
- 完了時に結果がメインエージェントに自動的に返される
- 統合された成果物の提供

### サブエージェントの種類

#### デフォルトサブエージェント
- Kiroに含まれる汎用タスク処理用の標準エージェント
- カスタムエージェントを指定しない場合に使用される
- 一般的な開発タスクに対応

#### カスタムサブエージェント
- 独自のエージェント設定を使用してサブエージェントを生成
- 特定のユースケースに特化させたエージェント作成が可能
- エージェント設定からツールアクセス権限や設定を引き継ぎ

**使用例**:
```
> 商品アイテムの一覧を返すAPIエンドポイントをbackendエージェント、商品アイテム一覧ページのUIコンポーネントをfrontendエージェントで実装して。
```

この例では、backendとfrontendの2つのサブエージェントが並列で実行されます。

### 並列実行のイメージ

```mermaid
flowchart TB
    U[ユーザーのプロンプト] --> M[メインエージェント<br/>会話コンテキストを保持]
    M -->|タスク委譲| A[サブエージェント: backend<br/>独立したコンテキストで<br/>API エンドポイント実装]
    M -->|タスク委譲| B[サブエージェント: frontend<br/>独立したコンテキストで<br/>UI コンポーネント実装]
    A -->|結果を自動集約| M
    B -->|結果を自動集約| M
    M --> R[統合された成果物を回答]
```

- 各サブエージェントは**独立したコンテキスト**で動くため、メインの会話履歴を消費しません。
- 完了した結果だけがメインエージェントに戻り、統合されます。

### 動作の仕組み

サブエージェントは以下の5段階で動作します：

1. **タスクの割り当て**
   - タスクを説明すると、Kiroがサブエージェントの使用が適切かどうかを判断

2. **サブエージェントの初期化**
   - エージェント設定に基づいて、独自のコンテキストとツールアクセスを持つサブエージェントが作成

3. **自律実行**
   - サブエージェントが独立してタスクを処理
   - 特定のツール権限についてユーザー承認を求めることがある

4. **進捗更新**
   - 現在の作業状況をリアルタイムで確認可能

5. **結果の返却**
   - 完了時に結果がメインエージェントに返却

### 利用可能なツール

サブエージェントは独立したランタイム環境で動作するため、利用可能なツールが制限されています。

#### 利用可能なツール
- **read**: ファイルとディレクトリの読み取り
- **write**: ファイルの作成と編集
- **shell**: bashコマンドの実行
- **MCPツール**: Model Context Protocolツール

#### 利用不可能なツール
- **web_search / web_fetch**: Web検索・取得
- **introspect**: 自分自身（Kiro CLI）の情報
- **thinking**: 論理的な思考
- **todo**: タスク管理
- **use_aws**: AWSコマンドの呼び出し
- **grep / glob**: ファイル検索

> **注意**: カスタムエージェント設定にサブエージェントで利用できないツールが含まれている場合、そのツールはサブエージェント実行時に利用できなくなりますが、利用可能なツールによって動作は継続されます。

### 効果的な使い方

#### 1. 複雑なタスクに使用する
- 分離が有益なマルチステップ操作で最も価値を発揮
- 単純なタスクではなく、独立して処理できる複雑なタスクに使用
- メインエージェントのコンテキストを保ちながら効率的に作業を進行

#### 2. 明確な指示を提供する
- 具体的なタスク説明がより良い結果につながる
- **悪い例**: 「バックエンドを修正して」
- **良い例**: 「商品一覧を返すGET /api/productsエンドポイントを追加して」

#### 3. 進捗を監視する
- サブエージェントはリアルタイムで進捗が表示される
- 複数のサブエージェント並列実行時や長時間タスクでの状況確認が重要

#### 4. 結果をレビューする
- サブエージェントの出力は必ずレビューする
- 生成されたコードや変更内容が要件を満たしているか確認
- 推奨事項に基づいて行動する前の検証が重要

## 実用的なユースケース

### フロントエンド・バックエンド同時開発
```
> 商品管理機能を実装して。backendエージェントでREST APIを、frontendエージェントでReactコンポーネントを並行して作成して。
```

### データ処理とUI更新の並列実行
```
> データベースの移行スクリプトをdbエージェントで、管理画面の更新をadminエージェントで同時に進めて。
```

### テストとドキュメント作成の並行処理
```
> 新機能のユニットテストをtestエージェントで、APIドキュメントをdocsエージェントで並行して作成して。
```

---

## Subagent Access Control（v1.25.0）

Kiro CLI v1.25.0（2026年2月4日リリース）で追加されたサブエージェントの細粒度アクセス制御機能について解説します。

**出典**: [Subagents - Configuring sub-agent access](https://kiro.dev/docs/custom-agents/subagents/#configuring-sub-agent-access)

### 概要

Subagent Access Controlは、**サブエージェントとして起動可能なエージェントを制限**し、**承認プロンプトなしで実行可能なエージェントを指定**する機能です。

### 主な機能

- **availableAgents**: 起動可能なエージェントを制限
- **trustedAgents**: 承認プロンプトなしで実行可能なエージェントを指定
- **Globパターン**: `test-*`等のパターンマッチングをサポート

### availableAgents設定

**目的**: サブエージェントとして起動可能なエージェントを制限します。

**設定例**:
```json
{
  "toolsSettings": {
    "subagent": {
      "availableAgents": ["reviewer", "tester", "docs-*"]
    }
  }
}
```

**動作**: 
- `reviewer`、`tester`、`docs-*`パターンに一致するエージェントのみ起動可能
- それ以外のエージェントは起動できない

### trustedAgents設定

**目的**: 承認プロンプトなしで実行可能なエージェントを指定します。

**設定例**:
```json
{
  "toolsSettings": {
    "subagent": {
      "trustedAgents": ["reviewer", "tester"]
    }
  }
}
```

**動作**: 
- `reviewer`、`tester`は承認プロンプトなしで即座に起動
- それ以外のエージェントは承認プロンプトを表示

### 両設定の組み合わせ

**設定例**:
```json
{
  "toolsSettings": {
    "subagent": {
      "availableAgents": ["reviewer", "tester", "analyzer", "docs-*"],
      "trustedAgents": ["reviewer", "tester"]
    }
  }
}
```

**動作**: 
- 4種類のエージェント（`reviewer`、`tester`、`analyzer`、`docs-*`）が起動可能
- `reviewer`、`tester`は承認プロンプトなしで即座に起動
- `analyzer`、`docs-*`パターンのエージェントは承認プロンプトを表示

### Globパターンサポート

**対応パターン**:
- `test-*`: `test-`で始まる全エージェント
- `*-agent`: `-agent`で終わる全エージェント
- `dev-*-test`: `dev-`で始まり`-test`で終わる全エージェント

**例**:
```json
{
  "toolsSettings": {
    "subagent": {
      "availableAgents": ["test-*", "*-agent", "dev-*-test"]
    }
  }
}
```

### ユースケース

#### オーケストレーターエージェント

複数の専門エージェントを統括するエージェント設定例。

**設定ファイル**: `.kiro/agents/orchestrator.yaml`

```yaml
name: orchestrator
description: Orchestrates multiple specialized agents
toolsSettings:
  subagent:
    availableAgents:
      - frontend-*
      - backend-*
      - test-*
      - docs-*
    trustedAgents:
      - frontend-dev
      - backend-dev
```

**使用例**:
```
> フロントエンドとバックエンドを並行開発して。
```

**動作**:
- `frontend-dev`、`backend-dev`は承認なしで即座に起動
- `frontend-*`、`backend-*`パターンの他のエージェントは承認プロンプト表示

#### チーム開発

承認済みエージェントのみを使用する制限環境。

**設定ファイル**: `.kiro/agents/team-lead.yaml`

```yaml
name: team-lead
description: Team lead agent with restricted subagent access
toolsSettings:
  subagent:
    availableAgents:
      - code-reviewer
      - test-runner
      - docs-generator
    trustedAgents:
      - code-reviewer
      - test-runner
```

**使用例**:
```
> コードレビューとテスト実行を並行して。
```

**動作**:
- `code-reviewer`、`test-runner`は承認なしで即座に起動
- `docs-generator`は承認プロンプト表示

### ベストプラクティス

#### 1. 最小権限の原則

必要なエージェントのみを`availableAgents`に追加します。

**良い例**:
```json
{
  "toolsSettings": {
    "subagent": {
      "availableAgents": ["reviewer", "tester"]
    }
  }
}
```

**悪い例**:
```json
{
  "toolsSettings": {
    "subagent": {
      "availableAgents": ["*"]  // 全エージェントを許可
    }
  }
}
```

#### 2. 信頼エージェントの慎重な選択

`trustedAgents`は自動実行されるため、慎重に選択します。

**良い例**:
```json
{
  "toolsSettings": {
    "subagent": {
      "trustedAgents": ["reviewer"]  // レビューのみ自動実行
    }
  }
}
```

**悪い例**:
```json
{
  "toolsSettings": {
    "subagent": {
      "trustedAgents": ["*"]  // 全エージェントを自動実行
    }
  }
}
```

#### 3. Globパターンの活用

命名規則を統一してパターンで管理します。

**例**:
```json
{
  "toolsSettings": {
    "subagent": {
      "availableAgents": ["test-*", "dev-*"],
      "trustedAgents": ["test-unit", "test-integration"]
    }
  }
}
```

**命名規則**:
- `test-*`: テスト関連エージェント
- `dev-*`: 開発関連エージェント
- `docs-*`: ドキュメント関連エージェント

---

## 設定とカスタマイズ

### カスタムエージェントの作成
カスタムエージェントの作成方法については、[公式ドキュメント](https://kiro.dev/docs/custom-agents/creating/)を参照してください。

### ツール権限の設定
既存のエージェント設定でツールを制限している場合：
1. エージェント設定ファイルを開く
2. `allowedTools`リストに`subagent`を追加
3. 設定を保存してセッションを再起動

## トラブルシューティング

### よくある問題と解決方法

#### サブエージェントが起動しない
- `subagent`ツールが許可リストに含まれているか確認
- エージェント設定ファイルの構文エラーをチェック

#### 期待した結果が得られない
- タスクの指示をより具体的に記述
- 必要なツールがサブエージェントで利用可能か確認

#### 進捗が表示されない
- ネットワーク接続を確認
- Kiro CLIを最新バージョンに更新

## v2.0.0での進化（2026年4月13日リリース）

**出典**: [公式Changelog v2.0.0](https://kiro.dev/changelog/cli/2-0/)、[Terminal UI](https://kiro.dev/docs/cli/terminal-ui/)

v2.0.0では、サブエージェントの実行制御とモニタリングが大幅に強化されました。

### タスク依存関係サポート

サブエージェントがタスク間の依存関係をサポートするようになりました。例えば「コードベースを分析 → モジュールをリファクタリング → テストを実行」のように、前のステップの完了を待ってから次のステップを実行し、独立したステップは並列で実行されます。

**公式Changelog原文**:
> Subagents now support task dependencies — for example, analyze a codebase first, then refactor modules, then run tests, with each step waiting for the previous one to finish while independent steps run in parallel.

**動作イメージ**:

```
タスク依存関係の実行フロー:

  [分析タスク] ──→ [リファクタリングA] ──→ [テスト実行]
                  [リファクタリングB] ──↗
                  （独立タスクは並列実行）
```

### Crew Monitor

Terminal UI（v2.0.0でデフォルト化）に、サブエージェントの活動をリアルタイムで監視する**Crew Monitor**が追加されました。

**操作方法**（公式doc terminal-ui記載）:

| 操作 | キーバインド | 説明 |
|------|-------------|------|
| Crew Monitor起動 | `Ctrl+G` | サブエージェント監視パネルを開く（v3.9.0 以降の V3 のセッションで、シェルのジョブだけが動いているときは Jobs monitor を開く） |
| サブエージェント切替 | `Ctrl+D` / `Ctrl+U` | 表示するサブエージェントを切り替え |
| 閉じる | `q` | Crew Monitorを閉じる |

Crew Monitorの詳細については、[Terminal UI機能](18_TerminalUI.md)を参照してください。

### v1.23.0からの進化

| 項目 | v1.23.0 | v1.25.0 | v2.0.0 |
|------|---------|---------|--------|
| タスク実行 | 並列実行 | 並列実行 | 依存関係付き並列実行 |
| アクセス制御 | なし | availableAgents/trustedAgents | 継続 |
| モニタリング | テキスト表示 | テキスト表示 | Crew Monitor（GUI） |

## v2.5.0での進化（2026年5月29日リリース）

**出典**: [公式Changelog v2.5](https://kiro.dev/changelog/cli/2-5/)、[Subagents 公式ドキュメント](https://kiro.dev/docs/custom-agents/subagents/)

### Review Loops（レビューループ）

v2.5.0では、サブエージェントパイプラインが**自己修正**できるようになりました。reviewer（レビュー担当）ステージが implementer（実装担当）ステージへ作業を差し戻し、基準を満たすまで自動的に改訂を繰り返します。すべての修正はパイプラインの結果が呼び出し元に返る前に完了します。

**公式Changelog原文**:
> Subagent pipelines now support review loops — a reviewer stage can send work back to an implementer for revisions automatically

**動作イメージ**:

```
レビューループの実行フロー:

  [implementer] ──→ [reviewer] ──→ 基準を満たす？ ──→ 完了（呼び出し元へ返却）
        ↑                              │ No
        └──────── 差し戻し（修正指示）←──┘
```

これにより、コードレビューやリファクタリングのような「生成 → レビュー → 修正」サイクルを、人間の介在なしにマルチエージェントパイプライン内で完結できます。

## v2.19.0での進化（2026年8月19日リリース）

**出典**: `kiro-cli version --changelog=2.19.0`、[公式Changelog v2.19](https://kiro.dev/changelog/cli/2-19/)

v2.19.0では、**停止したサブエージェントが親ターンをハングさせなくなりました**。サブエージェントは並列実行される子タスクですが、内部で無応答になった場合、従来は親ターン全体が応答を待ち続けてしまう問題がありました。

### サブエージェントのアイドルタイムアウト（`api.subagentTimeout`）

各サブエージェントに**アイドル期限**が設定され、この期限を超えて無応答が続くと、サブエージェントが自動的にタイムアウトし、親ターンの実行は継続されます。期限は設定 `api.subagentTimeout` で調整可能です（既定 `3600` 秒）。

```bash
# サブエージェントのアイドルタイムアウトを1800秒（30分）に短縮
kiro-cli settings api.subagentTimeout 1800
```

設定の詳細は[04_reference/01_settings.md](../04_reference/01_settings.md)を参照してください。

## v2.29.0・v2.32.0での進化

### V2 のサブエージェントが親セッションのモデルフォールバック設定に従う（v2.32.0）

⚠ V2 のセッションから起動したサブエージェントは、そのセッションのモデルフォールバック設定に従うようになりました（公式 [Changelog v2.32](https://kiro.dev/changelog/cli/2-32/)）。公式 [Slash commands の `/model`](https://kiro.dev/docs/reference/slash-commands/#model)（公式更新日 2026-10-20）と公式 [Terminal UI の Model fallback notices](https://kiro.dev/docs/cli/terminal-ui/#model-fallback-notices)（公式更新日 2026-10-20）も、V2 のセッションから起動したサブエージェントは、そのセッションのフォールバック設定に従うと説明しています。`/model fallback` は V1・V2 に適用されます（→ [51. v2.32 新機能](51_v232NewFeatures.md)）。

### V3 のカスタムエージェントをサブエージェントとして起動したときの `mcpServers`（v2.29.0）

V3 のカスタムエージェントがサブエージェントとして起動されたとき、そのエージェント自身の `mcpServers` を読み込むよう修正されました（公式 [Changelog v2.29](https://kiro.dev/changelog/cli/2-29/) のバグ修正）。公式 [Sub-agents](https://kiro.dev/docs/custom-agents/subagents/)（公式更新日 2026-10-02）にこの修正に関する記述は確認できず、**未確認**です（→ [48. v2.29 新機能](48_v229NewFeatures.md)）。

## v3.9.0での進化（2026-12-07リリース）

### サブエージェントのバックグラウンド実行

V3 のセッションで、多くのサブエージェントがバックグラウンドジョブとして動き、その間も会話を続けられるようになりました（公式 [Changelog v3.9](https://kiro.dev/changelog/cli/3-9/) の主要節、公式 [Terminal UI の Background jobs](https://kiro.dev/docs/cli/terminal-ui/#background-jobs)、Page updated: December 8, 2026）。

- Kiro は多くのサブエージェントをバックグラウンドで始める。spec の作業とコンテキストの収集は会話の中に残る
- `Ctrl+B` は実行中のシェルコマンドをバックグラウンドへ移すが、サブエージェントは移さない
- シェルのジョブが動いていて、サブエージェントもワークフローも動いていないとき、`Ctrl+G` は Jobs monitor を開く。それ以外のときは、エージェントまたはワークフローのモニターを開く

バックグラウンドジョブの全体は [58. v3.8.1〜v3.10 新機能](58_v310NewFeatures.md#バックグラウンドジョブv390) を参照してください。

## まとめ

Kiro CLI v1.23.0のサブエージェント機能は、複雑なタスクの並列実行を可能にする革新的な機能です。この機能により：

- **開発効率の大幅向上**: 複数のタスクを同時並行で処理
- **専門化されたワークフロー**: カスタムエージェントによる特化型処理
- **リアルタイム監視**: 進捗状況の即座把握
- **自動統合**: 結果の自動集約による一貫した成果物

特にカスタムエージェントと組み合わせることで、フロントエンドとバックエンドの同時開発など、より高度なワークフローを実現できます。

この機能は、AI駆動開発における新しい標準を確立し、開発者の生産性を飛躍的に向上させる重要なアップデートです。

---

## 関連リンク

### 関連機能
- [22. Smart Hooks](22_Hooks.md) 🆕 — Subagent はメインエージェントの hooks を継承
- [23. Agent Steering](23_Steering.md) 🆕 — Subagent と Steering の併用パターン
- [03. Plan Agent](03_PlanAgent.md) — 計画→実装 ワークフロー
- [17. Granular Tool Trust](17_GranularToolTrust.md) — Subagent ごとのツール信頼スコープ

### リファレンス（辞書）
- [04_reference/02_slash-commands.md](../04_reference/02_slash-commands.md) — `/spawn` `/agent` の正規仕様
- [04_reference/04_built-in-tools.md](../04_reference/04_built-in-tools.md) — `subagent` `delegate` ツールの詳細

---

**最終更新**: 2026-12-10
**対象バージョン**: Kiro CLI v1.23.0+（v1.25.0 Access Control・v2.0.0 タスク依存関係/Crew Monitor・v2.5.0 Review Loops・v2.19.0 アイドルタイムアウト・v2.32.0 V2 サブエージェントのモデルフォールバック・v3.9.0 バックグラウンド実行を含む）
