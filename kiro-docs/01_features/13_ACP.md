[ホーム](../README.md) > [機能詳細ガイド](README.md) > Agent Client Protocol (ACP)

---

# Kiro CLI Agent Client Protocol (ACP) 統合

**出典**: [Agent Client Protocol (ACP) - Kiro CLI Documentation](https://kiro.dev/docs/cli/acp/)、`kiro-cli version --changelog=all`（v1.26.0情報）

## 概要

Kiro CLI v1.25.0（2026年2月4日リリース）で追加されたAgent Client Protocol (ACP) 統合機能について詳細に解説します。v1.26.0（2026年2月12日リリース）では、**`--agent`フラグ**と**ACP/subagent用`code`ツール**が追加されました。

### Agent Client Protocol (ACP) とは

Agent Client Protocol (ACP) は、**エディタとAIエージェント間の標準通信プロトコル**です。JSON-RPC 2.0（JSON 形式でリクエスト/レスポンスをやり取りする軽量な通信規約）を使用して stdin/stdout（プログラムの標準入力・標準出力）で通信し、エディタからAIエージェントを統合的に利用できます。

### 主な特徴

- **標準プロトコル**: JSON-RPC 2.0 over stdin/stdout
- **エディタ統合**: JetBrains IDEs、Zed等のACP対応エディタで使用可能
- **Kiro拡張**: スラッシュコマンド、MCPツール、セッション管理をサポート
- **セッション保存**: `~/.kiro/sessions/cli/`に自動保存
- **`--agent`フラグ（v1.26.0）**: `kiro-cli acp --agent <agent-name>`でエージェント指定
- **`code`ツール対応（v1.26.0）**: ACP・subagentで`code`ツール（Code Intelligence）が利用可能

### なぜACPが必要なのか

従来、Kiro CLIはターミナルでのみ使用可能でした。ACP統合により、以下が実現します：

1. **エディタ内統合**: IDEやエディタから直接Kiroを使用
2. **標準化**: 複数のエディタで統一されたインターフェース
3. **拡張性**: Kiro独自の機能もエディタから利用可能

## 📋 目次

- [サポートされるACPメソッド](#サポートされるacpメソッド)
- [Kiro拡張機能](#kiro拡張機能)
- [セットアップ方法](#セットアップ方法)
- [セッション保存](#セッション保存)
- [ログ](#ログ)
- [ユースケース](#ユースケース)
- [トラブルシューティング](#トラブルシューティング)
- [v2.29.0での変更点（V3 ACP のサインイン）](#v2290での変更点v3-acp-のサインイン)
- [関連リンク](#関連リンク)

---

## サポートされるACPメソッド

Kiro CLIは、標準ACPメソッドとKiro拡張メソッドをサポートしています。

### コアプロトコル

| メソッド | 説明 | 対応 |
|---------|------|------|
| `initialize` | エージェント初期化 | ✅ |
| `initialized` | 初期化完了通知 | ✅ |
| `shutdown` | エージェント終了 | ✅ |
| `exit` | プロセス終了 | ✅ |

### エージェント機能

| メソッド | 説明 | 対応 |
|---------|------|------|
| `agent/sendMessage` | メッセージ送信 | ✅ |
| `agent/cancelMessage` | メッセージキャンセル | ✅ |
| `agent/getCapabilities` | エージェント機能取得 | ✅ |

### セッション更新

| メソッド | 説明 | 対応 |
|---------|------|------|
| `session/didUpdate` | セッション更新通知 | ✅ |

---

## Kiro拡張機能

Kiro CLIは、標準ACPに加えて以下の拡張機能を提供します。

### スラッシュコマンド

エディタからKiro CLIのスラッシュコマンドを実行できます。

**対応コマンド例**:
- `/help` - Help Agentに切り替え
- `/agent` - エージェント管理
- `/context` - コンテキスト管理
- `/tools` - ツール一覧表示

### MCPサーバーイベント

MCPサーバーの起動・停止イベントをエディタに通知します。

**イベント種類**:
- `mcp/serverStarted` - MCPサーバー起動
- `mcp/serverStopped` - MCPサーバー停止
- `mcp/serverError` - MCPサーバーエラー

### セッション管理

エディタからKiro CLIのセッションを管理できます。

**機能**:
- セッション保存: `~/.kiro/sessions/cli/`
- セッション復元: 過去のセッションを読み込み
- セッション一覧: 保存済みセッションの確認

---

## セットアップ方法

### JetBrains IDEs

#### 1. Kiro CLIのインストール

```bash
# Kiro CLIがインストールされていることを確認
kiro-cli --version
```

#### 2. JetBrains IDEの設定

1. **Settings** → **Tools** → **AI Assistant** を開く
2. **Custom Agent** を選択
3. **Command** に以下を入力:

```bash
/usr/local/bin/kiro-cli acp
```

**特定のエージェントを指定する場合（v1.26.0以降）**:

```bash
/usr/local/bin/kiro-cli acp --agent my-agent
```

**重要**: 完全なパスを指定してください。`which kiro-cli`で確認できます。

#### 3. 動作確認

1. IDEでAI Assistantを開く
2. Kiroに質問を送信
3. 応答が返ってくることを確認

### Zed

#### 1. Kiro CLIのインストール

```bash
# Kiro CLIがインストールされていることを確認
kiro-cli --version
```

#### 2. Zedの設定

1. **Settings** → **AI** を開く
2. **Custom Agent** を追加
3. **Command** に以下を入力:

```bash
/usr/local/bin/kiro-cli acp
```

**重要**: 完全なパスを指定してください。`which kiro-cli`で確認できます。

#### 3. 動作確認

1. ZedでAI Assistantを開く
2. Kiroに質問を送信
3. 応答が返ってくることを確認

### その他のエディタ

ACP対応エディタであれば、同様の手順で設定できます。

**設定のポイント**:
1. `kiro-cli acp`コマンドを実行
2. 完全なパスを指定
3. stdin/stdout通信を使用

---

## セッション保存

Kiro CLIは、ACPセッションを自動的に保存します。

### 保存場所

```
~/.kiro/sessions/cli/
```

### セッションファイル形式

```
~/.kiro/sessions/cli/session-<timestamp>.json
```

**例**:
```
~/.kiro/sessions/cli/session-20260204-143022.json
```

### セッション内容

セッションファイルには以下が保存されます：

- **メッセージ履歴**: ユーザーとエージェントの会話
- **コンテキスト**: 使用したファイルやコード
- **設定**: エージェント設定やツール設定
- **メタデータ**: タイムスタンプ、エージェント名等

### セッション復元

保存されたセッションは、`/chat load`コマンドで復元できます。

```bash
/chat load ~/.kiro/sessions/cli/session-20260204-143022.json
```

---

## ログ

Kiro CLIは、ACPセッションのログを出力します。

### ログ場所

#### macOS

```
$TMPDIR/kiro-log/kiro-chat.log
```

**例**:
```
/var/folders/xy/abc123/T/kiro-log/kiro-chat.log
```

#### Linux

```
$XDG_RUNTIME_DIR/kiro-log/kiro-chat.log
```

**例**:
```
/run/user/1000/kiro-log/kiro-chat.log
```

### ログ内容

ログには以下が記録されます：

- **JSON-RPC通信**: リクエスト/レスポンス
- **エラー**: 通信エラー、処理エラー
- **デバッグ情報**: 内部処理の詳細

### ログの確認

```bash
# macOS
tail -f $TMPDIR/kiro-log/kiro-chat.log

# Linux
tail -f $XDG_RUNTIME_DIR/kiro-log/kiro-chat.log
```

---

## ユースケース

### ユースケース1: IDEでのコード生成

**シナリオ**: JetBrains IDEでコードを生成

1. IDEでファイルを開く
2. AI Assistantを起動
3. Kiroに「この関数をリファクタリングして」と依頼
4. Kiroがコードを生成
5. IDEで直接適用

**メリット**:
- ターミナルとIDEを切り替える必要がない
- コンテキストが自動的に共有される
- 生成されたコードを即座に適用

### ユースケース2: Zedでのドキュメント作成

**シナリオ**: Zedでドキュメントを作成

1. Zedでマークダウンファイルを開く
2. AI Assistantを起動
3. Kiroに「このコードのドキュメントを作成して」と依頼
4. Kiroがドキュメントを生成
5. Zedで編集・保存

**メリット**:
- エディタ内で完結
- リアルタイムプレビュー
- 即座に編集可能

### ユースケース3: チーム開発での統一

**シナリオ**: チーム全体でKiroを使用

1. チームメンバーが各自のエディタでKiroを設定
2. 同じエージェント設定を共有
3. 統一されたコーディング規約を適用

**メリット**:
- エディタの違いを吸収
- 統一された開発体験
- チーム全体の生産性向上

---

## トラブルシューティング

### 問題1: エディタでKiroが起動しない

**症状**: エディタでKiroを設定したが、応答がない

**原因**:
- `kiro-cli`のパスが正しくない
- Kiro CLIがインストールされていない
- 権限の問題

**解決方法**:

1. **パスの確認**:
```bash
which kiro-cli
# 出力例: /usr/local/bin/kiro-cli
```

2. **完全なパスを使用**:
```bash
/usr/local/bin/kiro-cli acp
```

3. **権限の確認**:
```bash
ls -l $(which kiro-cli)
# 実行権限があることを確認
```

### 問題2: セッションが保存されない

**症状**: セッションが`~/.kiro/sessions/cli/`に保存されない

**原因**:
- ディレクトリが存在しない
- 書き込み権限がない

**解決方法**:

1. **ディレクトリの作成**:
```bash
mkdir -p ~/.kiro/sessions/cli/
```

2. **権限の確認**:
```bash
ls -ld ~/.kiro/sessions/cli/
# 書き込み権限があることを確認
```

### 問題3: ログが出力されない

**症状**: ログファイルが作成されない

**原因**:
- ログディレクトリが存在しない
- 環境変数が設定されていない

**解決方法**:

1. **macOS**:
```bash
echo $TMPDIR
# 出力があることを確認
mkdir -p $TMPDIR/kiro-log/
```

2. **Linux**:
```bash
echo $XDG_RUNTIME_DIR
# 出力があることを確認
mkdir -p $XDG_RUNTIME_DIR/kiro-log/
```

---

## v1.26.0での変更点

### `--agent`フラグの追加

v1.26.0で`kiro-cli acp`サブコマンドに`--agent`フラグが追加されました。これにより、ACP起動時に使用するエージェントを指定できます。

```bash
# デフォルトエージェントで起動
kiro-cli acp

# 特定のエージェントを指定して起動（v1.26.0以降）
kiro-cli acp --agent my-custom-agent
```

### ACP/subagent用`code`ツール

v1.26.0で、ACPおよびsubagentから`code`ツール（Code Intelligence）が利用可能になりました。これにより、エディタ統合時にもLSPベースのコード理解機能（シンボル検索、定義ジャンプ、参照検索等）を活用できます。

### デフォルトエージェント読み込みの修正

v1.26.0で、ACPのデフォルトエージェント読み込みに関するバグが修正されました。

---

## v2.29.0での変更点（V3 ACP のサインイン）

> ⚠️ **本ページの本文は CLI v2 の ACP サーバー（公式 [ACP](https://kiro.dev/docs/cli/acp/)、公式更新日 2026-10-02）の説明です。** 公式 ACP ページ自身が、CLI v2 のレガシーな ACP サーバーを扱うページであり、CLI V3 へ移行する ACP クライアントは [Migrate an ACP client to CLI V3](https://kiro.dev/docs/cli/v3/acp-migration/) に従うよう案内しています。公式 ACP ページに `--auth-method` の記載はありません。

v2.29.0（2026-10-09）で、**V3 の ACP は既定で Kiro CLI のログインを使う**ようになりました。接続するクライアントがサインインを扱う場合は、`--auth-method=client` を渡します（公式 [Changelog v2.29](https://kiro.dev/changelog/cli/2-29/)）。

公式 [Migrate an ACP client to CLI V3](https://kiro.dev/docs/cli/v3/acp-migration/)（公式更新日 2026-10-09）の説明です。

- CLI V3 のサーバーは、V3 エンジンを明示して起動する（`/full/path/to/kiro-cli acp --agent-engine=v3`）
- 既定では、アクセストークンの要求を Kiro CLI のログインで処理する
- クライアントが、エージェントからクライアントへの `_kiro/auth/getAccessToken` 要求に応答する必要がある場合は `--auth-method=client` を渡す。`--auth-method=client` でサーバーを起動したときは、この要求への応答が必須になる
- クライアントがサインインを担う場合は、トークンの値をログや診断に出さないよう保護する
- CLI v2 専用の起動フラグ（`--agent`、`--model` など）は V3 の起動から外す

```bash
# V3 エンジン（既定は Kiro CLI のログインでアクセストークンを解決）
/full/path/to/kiro-cli acp --agent-engine=v3

# クライアントがアクセストークンの要求に応答する場合
/full/path/to/kiro-cli acp --agent-engine=v3 --auth-method=client
```

> 公式 ACP ページの `--agent`（v1.26.0 で追加）、セッション保存（`~/.kiro/sessions/cli/`）、`_kiro.dev/*` 拡張メソッドの説明は CLI v2 サーバーに対するものです。V3 での置き換え（`session/list`・`session/load`、交渉型の拡張メソッドなど）は公式 Migrate ガイドを参照してください。

V3 エンジンで `--auth-method` が効くことと、既定で Kiro CLI のログインを使うことは、公式 [Migrate an ACP client to CLI V3](https://kiro.dev/docs/cli/v3/acp-migration/)（公式更新日 2026-10-09）に記載があります（クライアントがトークン要求に答える場合は `--auth-method=client`。V3 の起動例は `kiro-cli acp --agent-engine=v3 --auth-method=cli`）。実機 2.33.0 の `kiro-cli acp --help` でも確認できます。V2 エンジン（既定）での `--auth-method` の扱いは公式に記載がなく**未確認**です。詳細は [48. v2.29 新機能](48_v229NewFeatures.md) を参照してください。

---

## v2.36.0・v2.37.0 での変更点（エンジン選択とターミナルでのサインイン）

### `acp.agentEngine`（v2.36.0）

`kiro-cli acp` は、v2.36.0〜v2.37.x では既定で V2 エンジンで動きました（**3.0.0 以降は V3 を動かせる環境で既定が V3**。→ 下記「v3.0.0 での変更点」）。v2.36.0 で、エンジンを一度だけ設定する `acp.agentEngine` が加わりました（値は `v1`・`v2`・`v3`）。エディタのコマンド引数に `--agent-engine` を渡す方法もあり、フラグが設定より優先されます。`chat.agentEngine` は `kiro-cli chat` に適用され、`kiro-cli acp` は変えません。

```bash
kiro-cli settings acp.agentEngine v3
```

出典は公式 [ACP の Choose the engine](https://kiro.dev/docs/cli/acp/#choose-the-engine)（公式更新日 2026-11-02）と [Settings リファレンス](https://kiro.dev/docs/reference/settings/)（公式更新日 2026-11-02）です。

### ターミナルでのサインイン（v2.37.0）

サインアウト中に `kiro-cli acp` が起動したとき、`initialize` でターミナル認証を宣言するクライアントには **Log in to Kiro** の方法が提示され、クライアントが開くターミナルで Kiro のサインインが走ります。宣言しないクライアントには、`kiro-cli login` を自分で実行するよう求める方法が提示されます。サインインの後は、クライアントから再接続します。サインインするまで、ほかのリクエストは認証が必要というエラーを返します。出典は公式 [ACP の Sign in from an ACP client](https://kiro.dev/docs/cli/acp/#sign-in-from-an-acp-client)（公式更新日 2026-11-02）です。

詳細は [54. v2.35〜v2.37 新機能](54_v237NewFeatures.md) を参照してください。

---


## v3.0.0 での変更点（既定のエンジン）

Kiro CLI 3.0.0 以降、`kiro-cli acp` は、`--agent-engine` フラグも `acp.agentEngine` 設定もエンジンを指定しないとき、V3 を動かせる環境で **V3 で始まります**（公式 [Choose an agent harness](https://kiro.dev/docs/cli/agent-harness/#acp-clients)、Page updated: 2026-11-03）。例外は次の 3 つで、いずれも V2 のままです。

- 起動行に V2 専用のフラグ（`--agent`・`--model`・`--effort`・`--trust-all-tools`・`--trust-tools`）がある
- Kiro が、V2 が必要なクライアントと認識した
- V3 を動かせない環境（古い glibc の Linux など）

エンジンを明示すると、それが常に優先されます。`--agent-engine v3` と V2 専用フラグは同時に使えません。V3 の ACP への移行は公式 [Migrate an ACP client to CLI V3](https://kiro.dev/docs/cli/v3/acp-migration/) を参照してください（→ [55. v3.0 新機能](55_v30NewFeatures.md)）。v3.2.0 では、`kiro-cli acp` を通して動かすエディタとツールが、Kiro CLI のセッションと同じ OS と作業ディレクトリのコンテキストをエージェントに渡すようになり、認識しない `acp.agentEngine` の値を無視するときは stderr に警告します。

## v3.5.0・v3.6.0 での変更点（既定のエージェントとモデル・自動アップグレード）

- **V3 の `session/new` の既定（v3.5.0、2026-11-17）**: 上の `--agent`・`--model` は **V2 のエンジンだけ**に効きます。V3 のセッションをクライアントが `session/new` で作ると、`chat.defaultAgent` と `chat.defaultModel` の設定で始まります。クライアントが `session/new` で選んだモード・モデル（`_meta.kiro.modeId`・`_meta.kiro.modelId`）はそのまま保たれ、`session/load` は影響を受けません。セッションが提供しない既定は読み飛ばされ、セッションは続きます。標準エラーに `warning: chat.defaultModel "<id>" is not available, so the session keeps its default model` などの警告が出ます（公式 [ACP](https://kiro.dev/docs/cli/acp/)、Page updated: 2026-11-24）。上の「v1.26.0での変更点」の `--agent`・`--model` の説明は、V2 のエンジンの場合です
- **V2 エージェント設定の自動アップグレード（v3.6.0、2026-11-23）**: V3 のエージェントで動く `kiro-cli acp` は、起動前に、対象の V2 エージェント設定をアップグレードします。`chat.enableAutoAgentUpgrade` を `false` にすると、自動のアップグレードを行いません（同公式ページ、公式 [Changelog v3.6](https://kiro.dev/changelog/cli/3-6/)）
- **`kiro-cli acp --login`**: 実機 3.10.0 の `kiro-cli acp --help` に、`--login`（「Log in interactively and exit, for ACP clients that run terminal authentication」）があります。ターミナル認証を行う ACP クライアント向けのオプションです。公式 [CLI commands](https://kiro.dev/docs/reference/cli-commands/)（Page updated: December 8, 2026）の `kiro-cli acp` の表にも `--login`（端末で Kiro のサインインを行い、サーバーを起動せずに終了する。サインインの後に ACP クライアントを接続し直す）があります。上の「ターミナルでのサインイン（v2.37.0）」は `--login` に触れておらず、両者の関係は未確認です。導入版は、公式 Changelog（系列ページ 1-20〜3-10、専用ページ 3-2-1・3-8-1、名前付きページ Memory Across Devices）に記載がなく、**公式に記載がありません**。`--effort`・`--trust-all-tools`・`--trust-tools` も V2 のエンジンだけに効きます（実機の `--help`）

## v3.8.1・v3.9.0 での変更点（保存済みの設定・ワークスペースの信頼）

- **保存済みの compaction と Tool Search の設定（v3.8.1、2026-12-01）**: `kiro-cli acp` で始めた V3 のセッションが、保存済みの compaction と Tool Search の設定を使うようになりました（公式 [Changelog v3.8.1](https://kiro.dev/changelog/cli/3-8-1/) の Fixes）
- **ワークスペースの信頼（v3.9.0、2026-12-07）**: ACP クライアントが、ワークスペースを信頼するかを Kiro に伝えられるようになりました。`kiro-cli acp --agent-engine=v3` の起動に `--workspace-trust=trusted` または `--workspace-trust=untrusted` を付けます。フラグがなければ信頼する扱いになり、このフラグは `--agent-engine=v3` のときだけ働きます。信頼しないワークスペースでは、グローバルのものを含めて Hook を実行せず、ワークスペースのエージェントと MCP サーバーを読み込まず、Hook を含む Agent Plugin も読み込みません（公式 [ACP の Choose workspace trust](https://kiro.dev/docs/cli/acp/#choose-workspace-trust)、Page updated: December 8, 2026）。実機 3.10.0 の `kiro-cli acp --help` には `--workspace-trust <TRUST>`（`trusted`・`untrusted`、v3 engine only）があります

```bash
kiro-cli acp --agent-engine=v3 --workspace-trust=untrusted
```

`kiro-cli chat` の `--trust-workspace` とは別のフラグです（→ [52. v2.33 新機能](52_v233NewFeatures.md)、[58. v3.8.1〜v3.10 新機能](58_v310NewFeatures.md#acp-のワークスペースの信頼v390)）。

## v3.11.0〜v3.13.0 での変更点（サンドボックス・信頼しないワークスペース）

- **サンドボックス（v3.11.0、2026-12-15）**: `sandbox.json` でサンドボックスをオンにしているとき、JetBrains の IDE や Zed などの ACP クライアントが、V3 の `kiro-cli acp` 経由で動かすシェルコマンドが、サンドボックスの中で動くようになりました（公式 Changelog [v3.11](https://kiro.dev/changelog/cli/3-11/)。公式 [Sandbox](https://kiro.dev/docs/sandbox/)）
- **信頼しない ACP のワークスペース（v3.12.0、2026-12-17）**: 信頼しない ACP のワークスペースが、設定・Power・ユーザーのエージェントの MCP サーバーを起動しなくなりました（公式 Changelog [v3.12](https://kiro.dev/changelog/cli/3-12/) の Fixes）
- **クラウドセッション（v3.13.0、2026-12-18）**: `kiro-cli acp --workspace-trust=untrusted` が、自分で開いていないクラウドセッションへのリクエストを拒否します。V2 の ACP セッションでは、自動承認したファイルの作成と挿入の diff が、書き込む前のファイルを示すようになりました（公式 Changelog [v3.13](https://kiro.dev/changelog/cli/3-13/) の Fixes）

`--workspace-trust` の基本は上の「v3.8.1・v3.9.0 での変更点」にあります。詳細は [59. v3.11〜v3.13 新機能](59_v313NewFeatures.md#信頼しないヘッドレス実行と-acp-のワークスペースの信頼v3110v3120v3130) を参照してください。

## v3.14.0 での変更点（`kiro-cli acp` の終了判定）

- **Linux（v3.14.0、2026-12-22）**: `kiro-cli acp` のセッションを終えるとき、終了したプロセスをまだ動いていると報告しなくなりました（公式 Changelog [v3.14](https://kiro.dev/changelog/cli/3-14/) の Fixes）

詳細は [60. v3.14 新機能](60_v314NewFeatures.md#修正プラットフォーム安定性v2) にあります。

## 関連リンク

### 公式ドキュメント
- [Agent Client Protocol (ACP) - Kiro CLI Documentation](https://kiro.dev/docs/cli/acp/)
- [Kiro CLI v1.25.0 Changelog](https://kiro.dev/changelog/cli/1-25/)
- [Migrate an ACP client to CLI V3](https://kiro.dev/docs/cli/v3/acp-migration/)（公式更新日 2026-10-09。V3 の起動・サインイン・移行の説明）
- [Kiro CLI v2.29 Changelog](https://kiro.dev/changelog/cli/2-29/)

### 関連機能
- [Help Agent](14_HelpAgent.md) - Kiro CLIドキュメントベースのヘルプ
- [マルチセッション機能](04_MultiSession.md) - セッション管理
- [サブエージェント機能](02_Subagents.md) - エージェント委譲

### リファレンス（辞書）
- [04_reference/01_settings.md](../04_reference/01_settings.md) — `KIRO_ACP_RECORD_PATH` 環境変数の仕様
- [04_reference/04_built-in-tools.md](../04_reference/04_built-in-tools.md) — ACP 用 `code` ツール（v1.26.0+）

### 公式 MCP サーバー（外部統合）
- [26. Agent Toolkit for AWS](26_AgentToolkitForAWS.md) 🌟 — AWS 公式 MCP Server（ACP と並列利用可能、エージェントへの AWS 機能付与）

### 関連ワークフロー方法論（OSS）
- [07. AI-DLC（Kiro CLI で実践する選択肢）](../07_aidlc/README.md) 🚀 — **AWS Labs 公式 OSS（MIT-0）の AI 駆動開発方法論**。**IDE 非依存** で設計されており、ACP 経由で接続するエディタ（Zed / JetBrains 等）からも、ACP 非対応のエディタ（Kiro IDE / Cursor / VS Code 等）からも、同一の Steering Files 配置で利用可能。`Kiro / Kiro CLI / Amazon Q Developer CLI / Claude Code / GitHub Copilot / Cursor / Cline / Codex` を公式サポート（GitHub README より）。

### エディタドキュメント
- [JetBrains AI Assistant](https://www.jetbrains.com/help/idea/ai-assistant.html)
- [Zed AI](https://zed.dev/docs/ai)

### 参考記事
- [Kiro CLI が ACP 対応！好きなエディタで Kiro CLI を使おう](https://zenn.dev/aws_japan/articles/64ea04fd0567be) - Zenn記事 by konippi（ACP概要・セットアップ解説）
- [Kiro CLI によるコードレビューを ACP で実現する](https://zenn.dev/aws_japan/articles/91dcdf769e9b10) - Zenn記事 by konippi（ACP活用によるCI/CDコードレビュー）

---

**最終更新**: 2026-12-30（v3.14.0 の Linux の `kiro-cli acp` の修正を追記）／ 前回 2026-12-22（v3.11.0〜v3.13.0 のサンドボックス・信頼しないワークスペースの変更を追記）／ 前回 2026-12-10（v3.8.1 の保存済みの設定と v3.9.0 の `--workspace-trust` を追記）
**対象バージョン**: Kiro CLI v1.25.0+（v3.14.0 の Linux の終了判定、v3.11.0〜v3.13.0 のサンドボックス・信頼しないワークスペース・v3.9.0 `--workspace-trust`・v3.8.1 保存済みの設定の使用・v3.5.0 V3 の `session/new` の既定・v3.6.0 自動アップグレード、v1.26.0 `--agent` フラグ・`code` ツール対応、v2.29.0 V3 ACP のサインイン既定、v3.0.0 既定のエンジンが V3、v2.36.0 `acp.agentEngine`、v2.37.0 ターミナルでのサインインを含む）
