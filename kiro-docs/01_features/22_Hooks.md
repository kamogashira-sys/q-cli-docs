[ホーム](../README.md) > [機能詳細ガイド](README.md) > Hooks（フック）

# Kiro CLI Smart Hooks機能

**出典**: [CLI 2.x reference - Hooks](https://kiro.dev/docs/cli/2x-reference/#hooks)、[公式Changelog v1.29.0](https://kiro.dev/changelog/cli/1-29/)、CLI changelog v1.29.6

> **⚠️ 本ページはCLI 2.x仕様を解説しています**。公式サイトはCLI 3.0（`.kiro/hooks/*.json`の独立ファイル形式、PascalCaseトリガー名）へ移行済みで、本ページの2.x仕様は[CLI 2.x reference](https://kiro.dev/docs/cli/2x-reference/#hooks)に要約が残るのみです。3.0 の Hook のうち、`PreCompact`・`PostCompact`（v3.1.0）、`updatedInput`・`permissionDecision`・`PermissionRequest`（v3.4.0）、`SubagentStop`（v3.6.0）、`UserPromptSubmit` によるプロンプトの拒否（v3.7.0）は、末尾の節と [56](56_v33NewFeatures.md)・[57](57_v34NewFeatures.md) で扱います。ほかの 3.0 の仕様は本サイトでは未対応です（今後の調査課題）。CLI 2.x系（v1.20.0〜v2.x、v3未移行環境）を使用中の方は本ページの内容がそのまま有効です。

## 概要

### Smart Hooksとは

Smart Hooks は、エージェントのライフサイクルおよびツール実行の特定のタイミングでカスタムコマンドを実行する仕組みです。セキュリティ検証、ロギング、フォーマット、コンテキスト収集などの独自処理を組み込めます。

Hooks の概念は **Amazon Q Developer CLI 時代から存在し**（本サイト [Q CLI時代の hooks 比較](../../docs/01_for-users/04_best-practices/05_agent-hooks-comparison.md) 参照）、Kiro CLI v1.20.0 時点で継承されました。その後、v1.29.0 で `hooks.showStatus` 設定、v1.29.6 で `/hooks` スラッシュコマンドが追加され、運用面が強化されています。

### 主な特徴

1. **5種類のフックポイント** — `agentSpawn` / `userPromptSubmit` / `preToolUse` / `postToolUse` / `stop`
2. **JSON ベースの入出力** — STDIN（標準入力）で hook event を JSON 受信、STDOUT/STDERR（標準出力/標準エラー出力）で結果返却
3. **Exit Code による制御** — `0` 成功 / `2` ブロック（CLI 2.x では PreToolUse のみ。V3 は末尾の節を参照）/ その他 警告
4. **Tool Matching** — canonical 名（`fs_write`）と alias 名（`write`）の両対応
5. **タイムアウトとキャッシュ** — `timeout_ms`（既定 30,000ms）、`cache_ttl_seconds`

### なぜ Smart Hooks が必要なのか

エージェントの自動化には次のような課題があります：

- 危険なコマンド実行を未然に防ぎたい（セキュリティ検証）
- ファイル変更後に自動でフォーマッタを走らせたい（後処理）
- 起動時に作業ディレクトリの状態（git status 等）を文脈に取り込みたい（コンテキスト収集）
- ツール使用ログを残し、監査証跡として活用したい（ロギング）

Smart Hooks は、これらの要求を **エージェント設定ファイルに宣言的に記述** することで実現します。

**公式ドキュメント原文**:

> Hooks allow you to execute custom commands at specific points during agent lifecycle and tool execution. This enables security validation, logging, formatting, context gathering, and other custom behaviors.

---

## 📋 目次

- [Hookの定義方法](#hookの定義方法)
- [Hook Event（STDIN）](#hook-eventstdin)
- [Hook Output（Exit Code）](#hook-outputexit-code)
- [Tool Matching](#tool-matching)
- [Hook Types（CLI 2.x の 5 種類）](#hook-typescli-2x-の-5-種類)
- [MCP ツールでの例](#mcp-ツールでの例)
- [タイムアウト](#タイムアウト)
- [キャッシュ](#キャッシュ)
- [ユースケース](#ユースケース)
- [トラブルシューティング](#トラブルシューティング)
- [v2.28.0・v2.29.0での進化](#v2280v2290での進化)
- [v3.1.0 での進化](#v310-での進化precompactpostcompact)
- [v3.4.0〜v3.8.0での進化](#v340v380での進化2026-11-162026-11-30リリース)
- [v3.9.0・v3.10.0での進化](#v390v3100での進化2026-12-072026-12-08リリース)
- [関連リンク](#関連リンク)

---

## Hookの定義方法

**出典**: [CLI 2.x reference - Hooks Format](https://kiro.dev/docs/cli/2x-reference/#format)（配列形式`[{command, matcher?}]`はCLI 3.0の`Agent Configuration Reference`と共通）

Hook はエージェント設定ファイル（`agent.json`）の `hooks` フィールドに記述します。エージェント設定ファイルは以下のいずれかに配置します：

| 配置場所 | スコープ | 優先度 |
|---------|---------|-------|
| `<workspace>/.kiro/agents/<name>.json` | プロジェクト固有 | 高 |
| `~/.kiro/agents/<name>.json` | ユーザー全体（グローバル） | 低 |

### `hooks` フィールドの基本書式

5種すべてのフックポイントを `[{command, matcher?}]` の配列形式で記述します：

```json
{
  "name": "secure-agent",
  "description": "セキュリティ検証付きの開発エージェント",
  "prompt": "...",
  "hooks": {
    "agentSpawn": [
      {"command": "git status --porcelain"}
    ],
    "userPromptSubmit": [
      {"command": "date '+%Y-%m-%d %H:%M:%S'"}
    ],
    "preToolUse": [
      {"matcher": "execute_bash", "command": "/usr/local/bin/validate-shell.sh"}
    ],
    "postToolUse": [
      {"matcher": "fs_write", "command": "cargo fmt --all"}
    ],
    "stop": [
      {"command": "npm test --silent"}
    ]
  }
}
```

> **重要**: `matcher` は `preToolUse` と `postToolUse` のみで有効です。`agentSpawn` / `userPromptSubmit` / `stop` は特定ツールに紐づかないため、`matcher` は記述しません。

### フィールド詳細

| フィールド | 必須 | 適用フック | 説明 |
|----------|------|----------|------|
| `command` | ✅ | 全種 | 実行するコマンド（シェル経由） |
| `matcher` | — | `preToolUse` / `postToolUse` のみ | 対象ツール名（[Tool Matching](#tool-matching) 参照） |
| `timeout_ms` | — | 全種 | タイムアウト（ミリ秒、既定 30,000） |
| `cache_ttl_seconds` | — | 全種（agentSpawn を除く） | キャッシュ有効期間（秒） |

完全な書式は [Agent Configuration Reference - hooks field](https://kiro.dev/docs/custom-agents/configuration-reference#hooks-field)（CLI 3.0 / IDE 1.0向けの現行仕様。`hooks`フィールド自体はCLI 2.x/3.0共通だが、埋め込み先の`toolsSettings`等は3.0で`permissions`に置き換わっている点に注意）を参照してください。

---

## Hook Event（STDIN）

**出典**: [CLI 2.x reference - Hook communication](https://kiro.dev/docs/cli/2x-reference/#hook-communication)

Hook 実行時、Kiro CLI は **JSON 形式の Hook Event を STDIN 経由で渡します**。コマンドはこの JSON を読み取り、必要に応じて処理を分岐します。

### 共通フィールド

すべての Hook Event に含まれる：

| フィールド | 説明 |
|----------|------|
| `hook_event_name` | フック種別（`agentSpawn` / `userPromptSubmit` / `preToolUse` / `postToolUse` / `stop`） |
| `cwd` | 現在の作業ディレクトリ |
| `session_id` | セッション UUID |

### ツール関連フックの追加フィールド

`preToolUse` / `postToolUse` では追加で以下が含まれる：

| フィールド | 適用フック | 説明 |
|----------|----------|------|
| `tool_name` | preToolUse / postToolUse | 実行されるツール名（canonical 形式） |
| `tool_input` | preToolUse / postToolUse | ツール固有のパラメータ |
| `tool_response` | postToolUse のみ | ツール実行結果 |

### 例：PreToolUse の Hook Event

```json
{
  "hook_event_name": "preToolUse",
  "cwd": "/current/working/directory",
  "session_id": "abc123-def456-789",
  "tool_name": "read",
  "tool_input": {
    "operations": [
      {
        "mode": "Line",
        "path": "/current/working/directory/docs/hooks.md"
      }
    ]
  }
}
```

---

## Hook Output（Exit Code）

**出典**: [CLI 2.x reference - Hook communication](https://kiro.dev/docs/cli/2x-reference/#hook-communication)

> 本節の 2 つの表は **V2（CLI 2.x）** の終了コードの扱いです。V3 の `Stop`・`SubagentStop`・`UserPromptSubmit`・`PermissionRequest` の終了コードは異なります。末尾の「v3.4.0〜v3.8.0での進化」と公式 [Hook types](https://kiro.dev/docs/hooks/types/) を参照してください。

Kiro CLI は Hook の **Exit Code** で動作を分岐します。

| Exit Code | 適用フック | 動作 |
|---------|----------|------|
| `0` | 全種 | 成功。STDOUT は文脈追加または非表示（フック種別による） |
| `2` | **PreToolUse のみ** | **ツール実行をブロック**。STDERR が LLM に返される |
| その他 | 全種 | フック失敗。STDERR が警告としてユーザーに表示される |

### Exit Code の意味（フック種別ごと、V2）

| フック | Exit 0 | Exit 2 | その他 |
|------|-------|-------|------|
| AgentSpawn | STDOUT を文脈に追加 | — | STDERR 警告表示 |
| UserPromptSubmit | STDOUT を文脈に追加 | — | STDERR 警告表示 |
| **PreToolUse** | ツール実行を許可 | **ツール実行をブロック**（STDERR を LLM へ） | 警告表示後、実行は許可 |
| PostToolUse | 成功 | — | 警告表示（ツールは既に実行済み） |
| Stop | 成功 | — | STDERR 警告表示 |

> **PreToolUse の Exit Code 2** は、危険コマンドの自動ブロックなどセキュリティ用途の中核機能です。例えば `rm -rf /` のような破壊的コマンドを検出して `exit 2` を返せば、ツール実行を確実に防げます。

---

## Tool Matching

**出典**: [CLI 2.x reference - Available triggers](https://kiro.dev/docs/cli/2x-reference/#available-triggers)

`matcher` フィールドで、フックを適用する対象ツールを指定します。**canonical 名**（`fs_read`、`fs_write`、`execute_bash`、`use_aws`）と **alias 名**（`read`、`write`、`shell`、`aws`）の両方が利用可能です。

### Matcher の書式と例

| 書式 | 意味 |
|------|------|
| `"fs_write"` または `"write"` | write ツールにマッチ |
| `"fs_read"` または `"read"` | read ツールにマッチ |
| `"execute_bash"` または `"shell"` | shell コマンド実行にマッチ |
| `"use_aws"` または `"aws"` | AWS CLI ツールにマッチ |
| `"@git"` | git MCP サーバーの全ツール |
| `"@git/status"` | git MCP サーバーの特定ツール |
| `"*"` | 全ツール（ビルトイン + MCP） |
| `"@builtin"` | ビルトインツールのみ全部 |
| matcher 省略 | 全ツールに適用 |

> **💡ワンポイント**: matcher は **内部ツール名（canonical）** を使うのが推奨です。alias 名（`read`/`write`/`shell`/`aws`）は人間に読みやすい一方、内部実装変更時に挙動が変わる可能性があります。

完全なツール名一覧は [Agent Configuration Reference - tools field](https://kiro.dev/docs/custom-agents/configuration-reference#tools-field)（CLI 3.0 / IDE 1.0向けの現行仕様。ツール名自体はCLI 2.x/3.0共通）を参照してください。

---

## Hook Types（CLI 2.x の 5 種類）

**出典**: [CLI 2.x reference - Available triggers](https://kiro.dev/docs/cli/2x-reference/#available-triggers)

> 以下の 5 種類は CLI 2.x のトリガーです。V3（`.kiro/hooks/*.json` の独立ファイル形式）のトリガーは、末尾の「v3.4.0〜v3.8.0での進化」の一覧を参照してください。

### ライフサイクル全体像（どのタイミングでどの hook が動くか）

```mermaid
sequenceDiagram
    participant U as ユーザー
    participant K as Kiro CLI
    participant T as ツール実行

    Note over K: セッション開始
    K->>K: ① AgentSpawn（起動時に1回）
    U->>K: プロンプト送信
    K->>K: ② UserPromptSubmit（出力は文脈に追加）
    loop エージェントのターン内（ツール使用ごと）
        K->>K: ③ PreToolUse（exit 2 でツール実行をブロック）
        K->>T: ツール実行（write / shell 等）
        T-->>K: 実行結果
        K->>K: ④ PostToolUse（結果への後処理・検証）
    end
    K-->>U: 応答完了
    K->>K: ⑤ Stop（ターン終了時）
```

- ①は**セッション中1回だけ**、②〜⑤は**ターンのたび**に繰り返されます。
- CLI 2.x でツール実行を止められるのは **③ PreToolUse（exit code 2）だけ**です。V3 では、`PermissionRequest`（終了コード 2 で拒否）や `UserPromptSubmit`（3.7 以降。プロンプトを拒否）なども判断できます（末尾の節）。詳細は各節を参照してください。

### 1. AgentSpawn

エージェントが起動された時点で1回だけ実行されます。ツール文脈なし。

**典型ユースケース**: 起動時のプロジェクト状態取得（`git status`、`pwd`、環境情報）

**Hook Event**:

```json
{
  "hook_event_name": "agentSpawn",
  "cwd": "/current/working/directory",
  "session_id": "abc123-def456-789"
}
```

**Exit Code 動作**:
- `0`: 成功。STDOUT がエージェントの文脈に追加される
- その他: STDERR を警告として表示

> **注**: AgentSpawn は **キャッシュ対象外** です（必ず最新の状態を取得するため）。

### 2. UserPromptSubmit

ユーザーがプロンプトを送信した時点で実行されます。出力は会話文脈に追加されます。

**典型ユースケース**: タイムスタンプ付与、ユーザー入力のロギング、文脈強化

**Hook Event**:

```json
{
  "hook_event_name": "userPromptSubmit",
  "cwd": "/current/working/directory",
  "session_id": "abc123-def456-789",
  "prompt": "user's input prompt"
}
```

**Exit Code 動作**:
- `0`: 成功。STDOUT が文脈に追加される
- その他: STDERR を警告として表示

### 3. PreToolUse

ツール実行の **直前** に実行されます。ツール使用を検証し、必要に応じてブロックできます。

**典型ユースケース**: 危険コマンドのブロック、許可リスト方式の権限制御、外部監査システム連携

**Hook Event**:

```json
{
  "hook_event_name": "preToolUse",
  "cwd": "/current/working/directory",
  "session_id": "abc123-def456-789",
  "tool_name": "read",
  "tool_input": {
    "operations": [
      {"mode": "Line", "path": "/path/to/file"}
    ]
  }
}
```

**Exit Code 動作**:
- `0`: ツール実行を許可
- `2`: **ツール実行をブロック**。STDERR が LLM に返される
- その他: 警告表示後、ツール実行は許可

### 4. PostToolUse

ツール実行の **直後** に、ツール結果へのアクセス権を持って実行されます。

**典型ユースケース**: ファイル書き込み後のフォーマッタ実行、変更ファイルの再ビルド、結果ロギング

**Hook Event**:

```json
{
  "hook_event_name": "postToolUse",
  "cwd": "/current/working/directory",
  "session_id": "abc123-def456-789",
  "tool_name": "read",
  "tool_input": {
    "operations": [{"mode": "Line", "path": "/path/to/file"}]
  },
  "tool_response": {
    "success": true,
    "result": ["# Hooks\n\nHooks allow you to execute..."]
  }
}
```

**Exit Code 動作**:
- `0`: 成功
- その他: STDERR 警告表示（ツールは既に実行済み）

### 5. Stop

アシスタントがユーザーへの応答を完了した時点（各ターンの最後）に実行されます。応答後の後処理に最適です。

**典型ユースケース**: コードのコンパイル、テスト、フォーマッタ、クリーンアップ

**Hook Event**:

```json
{
  "hook_event_name": "stop",
  "cwd": "/current/working/directory",
  "session_id": "abc123-def456-789"
}
```

**Exit Code 動作**:
- `0`: 成功
- その他: STDERR 警告表示

> **注**: Stop フックは特定ツールに紐づかないため、`matcher` は使用しません。

---

## MCP ツールでの例

**出典**: 本サイト独自の記録（2026年8月16日時点、公式サイトからこの実例に相当する記述は削除されており、現行の公式ドキュメントには対応ページが存在しません。[CLI 2.x reference](https://kiro.dev/docs/cli/2x-reference/#hooks)にも記載なし）

MCP ツールの場合、`tool_name` には MCP サーバー名を含む完全な名前空間付きの形式が使われます。

**例：postgres MCP サーバーの query ツール実行前のフック**:

```json
{
  "hook_event_name": "preToolUse",
  "cwd": "/current/working/directory",
  "session_id": "abc123-def456-789",
  "tool_name": "@postgres/query",
  "tool_input": {
    "sql": "SELECT * FROM orders LIMIT 10;"
  }
}
```

`agent.json` 側では：

```json
{
  "hooks": {
    "preToolUse": [
      {"matcher": "@postgres/query", "command": "/usr/local/bin/audit-sql.sh"},
      {"matcher": "@postgres", "command": "/usr/local/bin/audit-postgres-all.sh"}
    ]
  }
}
```

---

## タイムアウト

**出典**: 本サイト独自の記録（2026年8月16日時点、`timeout_ms`の既定値・挙動に相当する記述は現行の公式ドキュメントおよび[CLI 2.x reference](https://kiro.dev/docs/cli/2x-reference/#hooks)から削除されています）

既定のタイムアウトは **30秒（30,000ms）** です。`timeout_ms` フィールドで変更できます。

```json
{
  "hooks": {
    "preToolUse": [
      {
        "matcher": "execute_bash",
        "command": "/usr/local/bin/slow-validator.sh",
        "timeout_ms": 60000
      }
    ]
  }
}
```

タイムアウト超過時、フックは強制終了され、警告がユーザーに表示されます（PreToolUse の場合、ツールは実行されない）。

---

## キャッシュ

**出典**: 本サイト独自の記録（2026年8月16日時点、`cache_ttl_seconds`の挙動に相当する記述は現行の公式ドキュメントおよび[CLI 2.x reference](https://kiro.dev/docs/cli/2x-reference/#hooks)から削除されています）

成功したフック結果は `cache_ttl_seconds` の値に応じてキャッシュされます：

| 設定値 | 動作 |
|------|------|
| `0`（既定） | キャッシュなし（毎回実行） |
| `> 0` | 指定秒数キャッシュ |
| AgentSpawn | **常にキャッシュなし**（設定に関係なく毎回実行） |

```json
{
  "hooks": {
    "userPromptSubmit": [
      {
        "command": "/usr/local/bin/lookup-context.sh",
        "cache_ttl_seconds": 300
      }
    ]
  }
}
```

キャッシュは同一セッション内で同一の入力（prompt、cwd 等）に対して有効です。

---

## ユースケース

### ユースケース1：セキュリティ検証（PreToolUse + Exit 2）

危険なシェルコマンドをブロックします。

**`agent.json`**:

```json
{
  "hooks": {
    "preToolUse": [
      {
        "matcher": "execute_bash",
        "command": "/usr/local/bin/block-dangerous.sh"
      }
    ]
  }
}
```

**`/usr/local/bin/block-dangerous.sh`**:

```bash
#!/bin/bash
INPUT=$(cat)
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty')

if echo "$COMMAND" | grep -qE 'rm -rf /|:\(\)\{:\|:&\};:|sudo dd'; then
  echo "BLOCKED: 破壊的コマンドが検出されました: $COMMAND" >&2
  exit 2
fi
exit 0
```

→ 危険コマンドを検出すると `exit 2` でブロックし、STDERR が LLM に返されます。

### ユースケース2：自動フォーマット（PostToolUse）

ファイル書き込み後に自動的にフォーマッタを走らせます。

```json
{
  "hooks": {
    "postToolUse": [
      {"matcher": "fs_write", "command": "cargo fmt --all 2>&1"}
    ]
  }
}
```

### ユースケース3：起動時コンテキスト収集（AgentSpawn）

```json
{
  "hooks": {
    "agentSpawn": [
      {"command": "echo '## Git Status'; git status --short"},
      {"command": "echo '## TODO'; grep -rn 'TODO' src/ | head -10"}
    ]
  }
}
```

→ エージェント起動時に git の状態と TODO 一覧が文脈に追加されます。

### ユースケース4：ターン終了時の自動テスト（Stop）

```json
{
  "hooks": {
    "stop": [
      {"command": "cargo test --quiet 2>&1 | tail -20"}
    ]
  }
}
```

→ アシスタントの各応答後にテストが自動実行されます。

### ユースケース5：MCP ツール監査ログ

```json
{
  "hooks": {
    "preToolUse": [
      {"matcher": "@postgres", "command": "/usr/local/bin/log-sql.sh"}
    ],
    "postToolUse": [
      {"matcher": "@postgres", "command": "/usr/local/bin/log-sql-result.sh"}
    ]
  }
}
```

→ postgres MCP の全ツール呼び出しを監査ログに記録します。

---

## トラブルシューティング

### Hook が実行されない

1. **`agent.json` の構文確認**: JSON が valid か（`jq . agent.json`）
2. **エージェント有効化確認**: `kiro-cli agent show <name>` で確認
3. **`/hooks` コマンド**（v1.29.6+）: 現在の hook 状態を確認
4. **`hooks.showStatus` 設定**（v1.29.0+）: フック実行状況を表示するには `kiro-cli settings hooks.showStatus true`
5. **コマンドの実行権限確認**: `chmod +x` を確認

### PreToolUse でブロックが効かない

- Exit Code が **`2`** であることを確認（`1` や `255` ではブロックされない）
- STDERR にメッセージを書き込んでいるか確認（LLM への通知）
- `matcher` がツール名と一致しているか確認（canonical / alias どちらでも可）

### タイムアウトが頻発

- `timeout_ms` を増やす（既定 30,000ms）
- 重い処理は別プロセスで非同期実行し、フックは結果のみ返す
- `cache_ttl_seconds` で繰り返し実行を抑制

### Hook Event の JSON が読めない

```bash
#!/bin/bash
INPUT=$(cat)        # STDIN を全文読み取り
echo "$INPUT" | jq .  # デバッグ用：構造を確認
TOOL_NAME=$(echo "$INPUT" | jq -r '.tool_name // empty')
```

`jq` を活用すると JSON フィールド抽出が簡潔になります。

---

## v2.28.0・v2.29.0での進化

### v2.29.0（2026-10-09）: V2 TUI の Hook のツールグループ一致と `tool_tags`

V2 TUI の Hook で、`read` などのマッチャーが、そのグループのすべてのツールを対象にするようになりました。ブロックする `preToolUse` Hook は、グループ内のどのツールも止められます。ツールの Hook は `tool_tags` を受け取り、スクリプトがツールのグループを確認できます（公式 [Changelog v2.29](https://kiro.dev/changelog/cli/2-29/)）。

公式 [Hooks migration](https://kiro.dev/docs/cli/v3/hooks-migration/#migrate-tool-matchers)（公式更新日 2026-10-10）は、V2 の端末 UI では V2 エンジンも V3 エンジンも、正確なツール名または共有のツールグループで一致できると説明し、V2 の名前で次のグループを挙げています。

| マッチャー | V2 のグループに含まれるツール |
|-----------|-------------------------|
| `read` | `fs_read`・`grep`・`glob`・`code`・`introspect`・`tool_search` |
| `write` | `fs_write`・`code` |
| `shell` | `execute_bash` |
| `web` | `web_fetch`・`web_search` |
| `subagent` | `use_subagent` |

V2 エンジンで動くツールの Hook は、`tool_name`・`tool_input` に加えて `tool_tags` を受け取ります。Classic エンジンと V3 エンジンは `tool_tags` を送りません。

```json
{
  "tool_name": "fs_read",
  "tool_tags": ["read", "@builtin"],
  "tool_input": {}
}
```

> ⚠️ 上の「[Tool Matching](#tool-matching)」の表は alias 名（`read` など）を 1 つのツールに対応づけて書いています。公式 Hooks migration によると、Classic エンジンは `read`・`write`・`shell`・`subagent` を 1 つのツールの別名として扱い、`@mcp` マッチャーとタグのグロブに対応しません。V2 TUI（v2.29.0 以降）では、`read` は上の表のグループ全体に一致します。たとえば `fs_read` を意図して `read` と書いた Hook は、`grep`・`glob`・`code`・`introspect`・`tool_search` にも一致します。

### v2.28.0（2026-10-05）: V3 の Hook のツールカテゴリ一致

V3 では、Hook がツールのカテゴリ（shell、read、write、特定の MCP サーバー・ツール）で一致するようになりました（公式 [Changelog v2.28](https://kiro.dev/changelog/cli/2-28/)）。V3 の Hook の仕様は本ページの対象外です。V3 のマッチャーは V3 のツール ID またはタグで書きます。詳細は [47. v2.28 新機能](47_v228NewFeatures.md) と [09_v3/](../09_v3/README.md) を参照してください。

---


## v3.1.0 での進化（`PreCompact`・`PostCompact`）

CLI V3 のセッションで、会話の compaction の前後に動く 2 つのトリガーが加わりました（公式 [Hook types](https://kiro.dev/docs/hooks/types/)、Page updated: 2026-11-30。V3 の Hook 形式で、本ページが解説する CLI 2.x の Hook とは別系統です）。

- **`PreCompact`**: 手動（`/compact`）、自動、コンテキストの溢れからの回復、別のモデルへの引き継ぎの compaction の前に動く。終了コード 0 は compaction を続け、標準出力（3,000 文字まで）をエージェントのコンテキストに加える。終了コード 2 は compaction を取り消し、会話はそのまま残る
- **`PostCompact`**: 要約が古い履歴に置き換わったあとに動く。標準入力の JSON に `summary`（3,000 文字まで）と `summary_path`（要約全体のファイル）が入る。compaction を取り消せず、要約も変えられず、マッチャーを取らない
- ※v3.9.0 以降は、`PreCompact`・`PostCompact` の両方で `matcher` が compaction の理由を選ぶ（→ [v3.9.0・v3.10.0での進化](#v390v3100での進化2026-12-072026-12-08リリース)）

詳細は [56. v3.1〜v3.3 新機能](56_v33NewFeatures.md) を参照してください。

## v3.4.0〜v3.8.0での進化（2026-11-16〜2026-11-30リリース）

CLI V3 のセッションで、Hook でできることが次のとおり増えました（公式 [Hook types](https://kiro.dev/docs/hooks/types/)、Page updated: 2026-11-30。公式 Changelog [v3.4](https://kiro.dev/changelog/cli/3-4/)・[v3.6](https://kiro.dev/changelog/cli/3-6/)・[v3.7](https://kiro.dev/changelog/cli/3-7/)）。上の「Exit Code による制御」は CLI 2.x の説明で、V3 の終了コードの扱いはトリガーごとに次のとおりです。v3.8.0 には Hook の変更はありません（公式 [Memory Across Devices](https://kiro.dev/changelog/cli/memory-sync-in-kiro-cli/) の 5 項目に該当なし）。

### V3 で使えるトリガーの一覧

公式 Hook types の表のうち CLI の列に記載があるものです。File・Task 系の導入版は、公式 Changelog 3-1〜3-7 に追加の記載がなく、未確認です。

| トリガー | CLI での対応 | 備考 |
|---------|-------------|------|
| Prompt Submit（`UserPromptSubmit`） | ✓ | 3.7 以降、プロンプトを拒否できる |
| Agent Stop（`Stop`） | ✓ | 終了コード 1 などで次のターンを始められる |
| Subagent Stop（`SubagentStop`） | V3 | v3.6.0 |
| Session Start | V3 | |
| Agent Spawn（`agentSpawn`） | 2.x / V3 の別名 | |
| Session End（`SessionEnd`） | V3 | 出力はエージェントに渡らず、保存もされない |
| Pre Compaction（`PreCompact`） | V3（3.1.0 以降） | 上の「v3.1.0 での進化」 |
| Post Compaction（`PostCompact`） | V3（3.1.0 以降） | 同上 |
| Pre Tool Use（`PreToolUse`） | ✓ | 3.4.0 から構造化された判断と `updatedInput` |
| Permission Request（`PermissionRequest`） | V3（3.4.0 以降） | v3.4.0 |
| Post Tool Use（`PostToolUse`） | ✓ | |
| File Create・File Save・File Delete | V3 | 導入版は未確認 |
| Pre Task Execution・Post Task Execution | V3 | 導入版は未確認 |
| Manual | V3 で一覧に表示 | |

各トリガーの詳細は公式 Hook types の該当節を参照してください。

### `PreToolUse` の構造化された判断（`permissionDecision`・`updatedInput`、v3.4.0）

3.4.0 以降、終了コード 0 の V3 の Hook は、標準出力に JSON の判断を書けます。3.4.0 より前は、終了コードだけが CLI の Hook の判断でした。

```json
{
  "hookSpecificOutput": {
    "permissionDecision": "allow",
    "permissionDecisionReason": "Reads stay inside docs/",
    "updatedInput": {
      "path": "/current/working/directory/docs/README.md"
    }
  }
}
```

- `permissionDecision` は `allow`・`ask`・`deny`。`allow` は、その 1 回の呼び出しが出すはずの権限プロンプトを省き、`ask` はプロンプトを保ち、`deny` は呼び出しを止めて `permissionDecisionReason` をエージェントに返す
- `updatedInput` は `tool_input` オブジェクト全体を置き換える。マージされず、あとの `PreToolUse` Hook は置き換え後の入力を受け取る
- 複数の Hook が動くとき、どの Hook の `deny`（または終了コード 2）も `allow` に優先し、`ask` も `allow` に優先する。書き換えは、先行する Hook の `allow` を取り消す（その Hook か後続の Hook が新しい入力を許可した場合を除く）
- `allow` が対象にするのは、本来プロンプトが出る権限だけで、その 1 回の呼び出しだけに効く。ポリシーの `deny`、保護されたパスや組織のプロンプトは越えられず、ルールとしても保存されない
- オブジェクトでない `updatedInput` や形が合わない置き換えは、呼び出しを拒否する。プレーンテキスト、空の標準出力、不正な JSON、`hookSpecificOutput` が null かオブジェクトでないもの、未知の `permissionDecision` の値は、判断とみなされず、終了コードだけが適用される
- 確認方法は、マッチャー `^read_file$` の `PreToolUse` Hook に上の JSON を出力させ、V3 のセッションで別のファイルの読み取りを頼む。ツール呼び出しに置き換え後のパスが表示される（公式の手順。実機では未確認）

### `PermissionRequest`（v3.4.0）

Kiro が権限のポリシーを評価したあと、ツール呼び出しが利用者に尋ねる直前に動きます。コマンドのアクションだけが動き、`matcher` は `PreToolUse` と同じです。ポリシーがすでに許可・拒否した呼び出しや、`PreToolUse` Hook が許可した呼び出しでは動きません。標準入力は次の形です。`tool_input` は、`PreToolUse` の書き換え後の実効の入力です。

```json
{
  "hook_event_name": "PermissionRequest",
  "cwd": "/current/working/directory",
  "session_id": "abc123-def456-789",
  "tool_name": "read_file",
  "tool_input": {
    "path": "/home/user/notes/todo.md"
  },
  "permission": {
    "capability": "fs_read",
    "paths": ["/home/user/notes/todo.md"]
  }
}
```

標準出力に次のどちらかを書いて答えます。

```json
{"hookSpecificOutput": {"decision": {"behavior": "allow"}}}
```

```json
{"hookSpecificOutput": {"decision": {"behavior": "deny", "message": "Reads outside the workspace need a person."}}}
```

- 終了コード 0 と `allow`: プロンプトなしで実行する。0 と `deny`: 呼び出しを止め、`message` をエージェントに返す。2: 拒否。0 で有効な判断がないとき、またはそれ以外の終了コード: Kiro がプロンプトをそのまま出す
- `decision.behavior` は `allow` と `deny` だけを受け付ける。`PreToolUse` の `permissionDecision` は判断とみなされず、プロンプトが保たれる
- どの Hook の `deny`（または終了コード 2）も `allow` に優先する。答えはその 1 回の呼び出しにだけ適用され、ルールとして保存されない
- ポリシーの `deny` は越えられない。入力も変えられない。保護されたパス、組織、管理のプロンプトや、人が答える必要のあるプロンプトにも答えられない

### `Stop` の継続の判断（V3）

`Stop` Hook は、エージェントがターンを終えて応答し終えたときに動きます。標準入力は `hook_event_name`・`cwd`・`session_id` です。

- 終了コード 0 で継続の判断がない: 応答は終わったまま
- 終了コード 0 で `decision: "block"`: 渡された理由で、Kiro が次のエージェントのターンを始める
- 終了コード 1: Kiro が次のターンを始める。理由は標準エラー、空なら標準出力
- 終了コード 2 とそのほか: 応答は終わったまま（このトリガーでは参考情報だけ）

```json
{"decision": "block", "reason": "You haven't run the tests yet."}
```

```json
{"hookSpecificOutput": {"decision": "block", "reason": "You haven't run the tests yet."}}
```

`reason` は省略できます。両方の形に判断があるときは `hookSpecificOutput.decision` が優先されます。`"block"` という名前は互換性のために残っており、`Stop` では「作業を続ける」ことを求めます。`Stop` はマッチャーを取りません。継続の判断が入った版は公式 Changelog 3-1〜3-7 に記載がなく、**導入版は公式に記載がありません**（v3.7.0 は、`hookSpecificOutput` と一緒にブロックの判断を出す `Stop`・`SubagentStop` Hook が作業を続けさせるように修正したとだけ書いています）。

### `SubagentStop`（v3.6.0）

派遣したサブエージェントが 1 ターンを終えたあと、結果が親に戻る前に動きます（タイムアウト・失敗・キャンセルのときは動きません）。`matcher` はエージェント名に一致する正規表現です。標準入力は次の形です。

```json
{
  "hook_event_name": "SubagentStop",
  "cwd": "/current/working/directory",
  "session_id": "abc123-def456-789",
  "agent_id": "subagent-run-id",
  "agent_name": "code-reviewer",
  "last_assistant_message": "The subagent's final reply."
}
```

終了コード 1 で指示を標準エラーに書くか、終了コード 0 で `{"decision": "block", "reason": "Check the test failure before returning."}`（または `hookSpecificOutput` 内の同じ形）を標準出力に書くと、サブエージェントにもう 1 ターン、その指示だけで作業させます。終了コード 2 とそのほかの終了コードは、このトリガーでは参考情報だけです。

### 長い出力の保存（v3.6.0）

V3 では、Hook の出力が 3,000 文字を超えると、Kiro が全文をファイルに保存し、エージェントには先頭部分とそのパスを渡します。v3.7.0 で、失敗した Hook・`Stop` Hook・`SubagentStop` Hook の長い出力も全文保存されるようになりました。

### `UserPromptSubmit` によるプロンプトの拒否（v3.7.0）

標準入力は `hook_event_name`・`cwd`・`session_id`・`prompt` です。

- 終了コード 0 で判断がない: 標準出力がエージェントのコンテキストに加わる
- 終了コード 0 で `block` の判断: プロンプトはモデルに届く前に拒否される。次のどちらの形でもよい
- 終了コード 2: 拒否され、標準エラーが Hook の出力に出る
- ほかの終了コード: プロンプトは送られ、Hook の出力はエージェントのコンテキストに加わらない

```json
{"decision": "block", "reason": "Ask for the deployment target first."}
```

```json
{"hookSpecificOutput": {"decision": "block", "reason": "Ask for the deployment target first."}}
```

詳細は [57. v3.4〜v3.8 新機能](57_v34NewFeatures.md) を参照してください。

## v3.9.0・v3.10.0での進化（2026-12-07・2026-12-08リリース）

CLI V3 のセッションの Hook に、次の変更がありました（公式 [Hook types](https://kiro.dev/docs/hooks/types/#pre-compaction)、Page updated: December 8, 2026。公式 Changelog [v3.9](https://kiro.dev/changelog/cli/3-9/)・[v3.10](https://kiro.dev/changelog/cli/3-10/)）。

### compaction の理由を選ぶ `matcher`（v3.9.0）

- `PreCompact`・`PostCompact` の `matcher` に、compaction の理由を選ぶ正規表現を書く。理由は `manual`・`auto`・`overflow`・`model_handoff` で、手動の compaction だけを選ぶには `^manual$` を使う
- `matcher` がないか `*` なら、すべての理由で動く
- ⚠ 3.9.0 より前は、Kiro がこの `matcher` を無視していた。以前に設定した値は、3.9.0 以降は compaction を絞り込む。すべての compaction で動かし続けるには、`matcher` を削除するか `*` にする
- 手動の `/compact` で始まった `PreCompact`・`PostCompact` のコマンドの Hook は、設定した `timeout` を使う（v3.9.0 の修正）

### Power の Hook（v3.9.0）

Agent Plugins 1.1 で作った Power が、ルートの `hooks.json` で独自の Hook を持てるようになりました（公式 [Powers create](https://kiro.dev/docs/powers/create/)、Page updated: December 8, 2026）。

- Power のハンドラーは、本ページの Hook（native Hooks）の終了コードの規則を使わない。イベントを 1 つの JSON オブジェクトとして標準入力で受け取り、イベントの出力スキーマに合う JSON オブジェクトを 1 つ出すか、何も出さない。それ以外の結果（0 以外の終了コードを含む）は失敗として扱われ、Kiro はハンドラーが何も言わなかったものとして続ける
- `plugin.json` の `$schema` は 1.1.0 にする。古い manifest の隣にある `hooks.json` と、版が `plugin.json` と違う構成要素のファイルを、Kiro は拒否する
- 不正な `hooks.json` があると、その Agent Plugin は Hook・スキル・MCP サーバーを含めて読み込まれない
- Hook は手元のマシンでコマンドを実行するため、インストールする前に Power の Hook を確認する
- ACP の `--workspace-trust=untrusted` で開いたワークスペースでは、Hook を含む Agent Plugin を読み込まない（公式 [ACP](https://kiro.dev/docs/cli/acp/#choose-workspace-trust)、Page updated: December 8, 2026）

### `UserPromptSubmit` が拒否した入力（v3.10.0）

ターンの実行中に入力したメッセージを `UserPromptSubmit` Hook が拒否したとき、そのメッセージがモデルに届かなくなりました（公式 [v3.10](https://kiro.dev/changelog/cli/3-10/) の Fixes）。

詳細は [58. v3.8.1〜v3.10 新機能](58_v310NewFeatures.md) を参照してください。

## v3.11.0〜v3.12.0での進化（2026-12-15〜2026-12-17リリース）

出典: 公式 Changelog [v3.11](https://kiro.dev/changelog/cli/3-11/)・[v3.11.1](https://kiro.dev/changelog/cli/3-11-1/)・[v3.12](https://kiro.dev/changelog/cli/3-12/)、公式 [Hook types](https://kiro.dev/docs/hooks/types/)（Changelog の「Learn more」が示すリンク）

- **信頼しないヘッドレス実行（v3.11.0）**: ヘッドレスの `kiro-cli chat` に `--workspace-trust=untrusted` を付けると、そのフォルダ自身の Hook は読み込まれず、自分の Hook を含め、Hook は実行されません。このフラグは実行をサンドボックスで囲みません
- **Hook のメッセージのチャット表示（v3.11.1）**: 対話型の V3 セッションで、Post Tool Use Hook の `systemMessage` がチャットに表示されます（[Hook types](https://kiro.dev/docs/hooks/types/#post-tool-use)）
- **セッションの種類の選択（v3.12.0）**: `SessionStart` と `SessionEnd` の Hook を、メインのセッション・サブエージェントのセッション・ワークフローのステップだけで動かせます（[Hook types](https://kiro.dev/docs/hooks/types/#select-sessions-for-session-start-and-session-end-hooks)）。選択の書き方は公式 Changelog に書かれておらず、本サイトでは未確認です

詳細は [59. v3.11〜v3.13 新機能](59_v313NewFeatures.md#hookv3110v3111v3120) にあります。

## v3.14.0での進化（2026-12-22リリース）

出典: 公式 Changelog [v3.14](https://kiro.dev/changelog/cli/3-14/)、公式 [Subagents](https://kiro.dev/docs/custom-agents/subagents/#what-sub-agents-inherit)（Changelog の「Learn more」が示すリンク）

- **サブエージェントの Hook**: 自分で書いたサブエージェントが、ツール呼び出しで、呼び出し元のエージェントの Hook ではなく、自分の Hook を実行します。サブエージェントに Hook を持たせる書き方は公式 Changelog に書かれておらず、本サイトでは未確認です

詳細は [60. v3.14 新機能](60_v314NewFeatures.md#mcphookスキルサブエージェントv3140) にあります。

## 関連リンク

### 関連機能（本サイト）

- [02. Subagents](02_Subagents.md) — Subagent でも Hooks が継承されます
- [03. PlanAgent](03_PlanAgent.md) — Plan Agent と Hooks の組み合わせ
- [13. ACP](13_ACP.md) — ACP セッションでの hooks 動作
- [17. Granular Tool Trust](17_GranularToolTrust.md) — PreToolUse Hook と権限制御の併用
- [19. Tool Search](19_ToolSearch.md) — matcher の指定方法と Tool Search の関係
- [47. v2.28 新機能](47_v228NewFeatures.md)・[48. v2.29 新機能](48_v229NewFeatures.md) — V3 のカテゴリ一致、V2 TUI のグループ一致と `tool_tags`

### リファレンス（辞書）

- [04_reference/02_slash-commands.md](../04_reference/02_slash-commands.md) — `/hooks` コマンド（v1.29.6+ TUI 専用）
- [04_reference/04_built-in-tools.md](../04_reference/04_built-in-tools.md) — Hook の `matcher` で対象指定可能な全 18 ビルトインツール一覧

### 関連 MCP サーバー

- [26. Agent Toolkit for AWS](26_AgentToolkitForAWS.md) 🌟 — `preToolUse`/`postToolUse` Hook で AWS MCP Server の `call_aws`/`run_script` を監査可能

### 関連ワークフロー方法論（OSS）

- [07. AI-DLC（Kiro CLI で実践する選択肢）](../07_aidlc/README.md) 🚀 — **AWS Labs 公式 OSS（MIT-0）の AI 駆動開発方法論**。AI-DLC の **承認ゲート** と Hooks の連携が可能：
  - **AIDLC Design Reviewer の Hook 形態**: AI-DLC 公式の `scripts/aidlc-designreview` は CLI と Hook の 2 形態を提供。`post-stage-approval` Hook で 3 つのエージェント（Critique / Alternatives / Gap Analysis）が自動レビュー
  - **承認ゲート × PreToolUse**: `Wait for Explicit Approval` の前後に PreToolUse Hook を仕込み、追加検証や監査を実施可能
  - **audit.md との併用**: AI-DLC の audit.md（ISO 8601 タイムスタンプ）と Hook の Exit Code/STDERR の両方で完全な追跡が可能

### Q CLI 時代との比較

- [Q CLI Agent Hooks 比較ガイド](../../docs/01_for-users/04_best-practices/05_agent-hooks-comparison.md) — Amazon Q Developer CLI 時代の Hooks 機能との差分

### 公式情報源

- [Hook types](https://kiro.dev/docs/hooks/types/)（V3 の Hook の現行仕様。末尾の「v3.1.0 での進化」「v3.4.0〜v3.8.0での進化」の出典は Page updated: 2026-11-30 の版、「v3.9.0・v3.10.0での進化」の出典は December 8, 2026 の版）
- [Powers create](https://kiro.dev/docs/powers/create/)（Page updated: December 8, 2026。「v3.9.0・v3.10.0での進化」の Power の Hook の出典）
- [CLI 2.x reference - Hooks](https://kiro.dev/docs/cli/2x-reference/#hooks)（公式ページ最終更新: 2026-08-04。本ページが解説するCLI 2.x仕様の要約が残る唯一の公式ページ）
- [Agent Configuration Reference - hooks field](https://kiro.dev/docs/custom-agents/configuration-reference#hooks-field)（CLI 3.0 / IDE 1.0向けの現行仕様。参考として掲載）
- [Agent Configuration Reference - tools field](https://kiro.dev/docs/custom-agents/configuration-reference#tools-field)（同上）
- [Hooks migration guide（CLI 2.x → 3.0）](https://kiro.dev/docs/cli/v3/hooks-migration/) — 3.0への移行を検討する場合の公式ガイド（公式ページ最終更新: 2026-10-10。V2 TUI のツールグループと `tool_tags` を掲載）

---

**Page updated**: 2026-12-30（v3.14.0 のサブエージェントの Hook を追加）／ 前回 2026-12-22（v3.11.0〜v3.12.0 の進化（信頼しないヘッドレス実行・`systemMessage`・`SessionStart`／`SessionEnd` のセッションの種類）を追加。前回 2026-12-10: v3.9.0・v3.10.0 の進化（compaction の `matcher`、Power の Hook、`UserPromptSubmit`）を追加。前回 2026-12-01: v3.4.0〜v3.8.0 の進化を追加。V3 のトリガー一覧・`permissionDecision`・`Stop` の継続の判断を追記し、CLI 2.x の表を版で限定。前回 2026-10-21: v2.28.0・v2.29.0 の進化を追加。2026-07-04 にライフサイクル全体像の図解と STDIN/STDOUT の補足を追加。本サイト初版 2026-05-24）  
**公式ページ最終更新**: 2026-04-13（本ページが解説する CLI 2.x の出典の日付。末尾の V3 の節の出典 Hook types は v3.4.0〜v3.8.0 の節が 2026-11-30、v3.9.0・v3.10.0 の節が 2026-12-08、CLI 2.x reference は 2026-08-04）
