[ホーム](../README.md) > [機能詳細ガイド](README.md) > v3.4〜v3.8 新機能

# 57. v3.4〜v3.8 新機能 — Hook の拡張・MCP の組織サインイン・VPC のクラウドセッション・MCP のスキル・`/recap`

## 概要

Kiro CLI の **v3.4.0**（2026-11-16）から **v3.8.0**（2026-11-30）までの 5 つの系列と、その間のパッチ版 v3.6.1・v3.6.2・v3.7.1 をまとめた文書です。いずれも V3 が既定になった v3.0.0（→ [55. v3.0 新機能](55_v30NewFeatures.md)）の後の版で、公式の記述は V3 を対象としています（V2 にも関係する項目は、本文で示します）。

- **v3.4.0**: `PreToolUse` Hook の `updatedInput` と `PermissionRequest` Hook、`/memories` の 4 つの選択、クラウドセッションの拡充
- **v3.5.0**: クラウドセッションの VPC 接続、MCP の組織サインイン（`kiro-cli mcp idp`）、サインインのポータル（`auth.portalUrl`）
- **v3.6.0〜v3.6.2**: `SubagentStop` Hook、`/compact` への指示、`/recap`、通知の設定、V2 を止める管理者の設定、Approve for me の有効化
- **v3.7.0・v3.7.1**: `UserPromptSubmit` Hook によるプロンプトの拒否、MCP サーバーのスキル、`/sandbox` のファイルモード、`.agents/skills`
- **v3.8.0**: `/memories` の端末間の同期・取り込み・書き出し・3 つの選択肢・一覧の同期の状態（公式の名前付きページ Memory Across Devices）

> **出典**: 公式 Changelog [v3.4](https://kiro.dev/changelog/cli/3-4/)・[v3.5](https://kiro.dev/changelog/cli/3-5/)・[v3.6](https://kiro.dev/changelog/cli/3-6/)・[v3.7](https://kiro.dev/changelog/cli/3-7/)（表示日は各節のとおり）と、公式の [Hook types](https://kiro.dev/docs/hooks/types/)・[Settings](https://kiro.dev/docs/reference/settings/)・[CLI commands](https://kiro.dev/docs/reference/cli-commands/)・[Slash commands](https://kiro.dev/docs/reference/slash-commands/)・[In-session settings](https://kiro.dev/docs/cli/chat/settings/)・[Terminal UI](https://kiro.dev/docs/cli/terminal-ui/)・[MCP configuration](https://kiro.dev/docs/mcp/configuration/)・[Skills](https://kiro.dev/docs/skills/)・[Sandbox](https://kiro.dev/docs/sandbox/)・[Memory](https://kiro.dev/docs/memory/)・[Cloud sessions の VPC](https://kiro.dev/docs/cloud-sessions/vpc/)・[Agent harness](https://kiro.dev/docs/cli/agent-harness/) です。v3.7.1 と v3.8.0 は、CLI 内蔵 changelog（実機 3.8.0）とも突き合わせました。v3.8.0 は、番号でない名前の公式ページ [Memory Across Devices](https://kiro.dev/changelog/cli/memory-sync-in-kiro-cli/)（表示日 2026-11-30。系列ページ `3-8/` は 404）に掲載されています。2026-12-01 の作成時は公式未掲載として内蔵 changelog だけを出典にしていましたが、2026-12-10 にこのページへ差し替えました。v3.8.1 以降は [58. v3.8.1〜v3.10 新機能](58_v310NewFeatures.md) にあります。

- **v3.8.0**: 5 項目（公式の主要節 1／Improvements 3／Fixes 1。CLI 内蔵は Added 2／Fixed 1 の 3 項目）
- **v3.7.1**: 7 項目（公式の Patches 節の Improvements 1／Fixes 6）
- **v3.7.0**: 41 項目（公式の主要節 2／Improvements 8／Fixes 31）
- **v3.6.2**: 13 項目（公式の Patches 節の Improvements 5／Fixes 8）
- **v3.6.1**: 1 項目（公式の Patches 節）
- **v3.6.0**: 21 項目（公式の主要節 2／Improvements 8／Fixes 11）
- **v3.5.0**: 35 項目（公式の主要節 3／Improvements 5／Fixes 27）
- **v3.4.0**: 35 項目（公式の主要節 1／Improvements 8／Fixes 26）

各項目の一覧は [変更履歴](../02_update/01_changelog.md) にあります。以下は、機能として説明が要るものです。

## ツール呼び出しを書き換える・権限のプロンプトに答える Hook（v3.4.0）

V3 のセッションで、2 つの Hook の使い方が加わりました（公式 [Hook types](https://kiro.dev/docs/hooks/types/)、Page updated: 2026-11-30）。

| Hook | 追加された動作 |
|------|---------------|
| `PreToolUse` | **Run Command** の Hook が `hookSpecificOutput.updatedInput` を返すと、ツールの入力オブジェクト全体を置き換える。引数をすべてコピーして必要な値だけ変え、完全なオブジェクトを返す。マージはされず、あとの `PreToolUse` Hook は置き換え後の入力を受け取る。Kiro は置き換えを検証し、権限のチェックは保たれる。形が合わない置き換えや、オブジェクトでない `updatedInput` は、呼び出しを拒否する。同じ JSON に `permissionDecision`（`allow`・`ask`・`deny`）と `permissionDecisionReason` も置ける（下の箇条書き） |
| `PermissionRequest`（新規） | Kiro が権限のポリシーを評価したあと、ツール呼び出しが利用者に尋ねる直前に動く。コマンドのアクションだけが動き、`matcher` は `PreToolUse` と同じ。`hookSpecificOutput.decision.behavior` に `allow` か `deny` を返すと、プロンプトなしで許可・拒否できる。終了コード 2 は拒否。ポリシーがすでに許可・拒否している呼び出しや、`PreToolUse` Hook が許可した呼び出しでは動かない。Kiro CLI 2.x に相当するものはない |

```json
{"hookSpecificOutput": {"decision": {"behavior": "allow"}}}
```

- `PreToolUse` の `permissionDecision`（v3.4.0）: `allow` はその 1 回の呼び出しの権限プロンプトを省き、`ask` はプロンプトを保ち、`deny` は呼び出しを止めて理由をエージェントに返す。`ask` も `allow` に優先し、書き換えは先行する Hook の `allow` を取り消す。`allow` はポリシーの `deny`・保護されたパス・組織のプロンプトを越えられない。JSON の例と全体は [22. Hooks](22_Hooks.md) の「v3.4.0〜v3.8.0での進化」を参照
- どの Hook の `deny`（または終了コード 2）も `allow` に優先する。答えはその 1 回のツール呼び出しにだけ適用され、ルールとしては保存されない
- ポリシーの `deny`、保護されたパス、組織・管理のプロンプト、人が答える必要のあるプロンプトは、Hook では答えられない
- 公式は、確認方法として、`^read_file$` に一致する `PermissionRequest` Hook を保存し、`read_file` の許可ルールがない V3 セッションで、ワークスペース外のファイルの読み取りを頼む手順を挙げている

## サブエージェントの終了時に動く Hook・長い出力の保存（v3.6.0）

`SubagentStop` Hook は、`invoke_sub_agent` で派遣したサブエージェントが 1 ターンを終えたあと、結果が親に戻る前に動きます（タイムアウト・失敗・キャンセルのときは動かない）。`matcher` はエージェント名に一致する正規表現です。

- 標準入力の JSON に `agent_id`・`agent_name`・`last_assistant_message` が入る
- 終了コード 1 で指示を標準エラーに書くか、終了コード 0 で `{"decision": "block", "reason": "..."}`（または `hookSpecificOutput` 内の同じ形）を標準出力に書くと、サブエージェントにもう 1 ターン、その指示だけで作業させる（キャンセル済みやターンの上限に達したときは、結果がそのまま親に戻る）
- 終了コード 2 とそのほかの終了コードは、このトリガーでは参考情報だけ

どの Hook でも、V3 では出力が 3,000 文字を超えると、全文をファイルに保存し、エージェントには先頭部分と保存先のパスを渡します（Session End Hook の出力は対象外）。v3.7.0 で、失敗した Hook・`Stop` Hook・`SubagentStop` Hook の長い出力も全文保存されるようになりました。

## プロンプトを送る前に止める Hook（v3.7.0）

`UserPromptSubmit` Hook は、V3 のセッションでプロンプトをモデルへ送る前に拒否できます（公式 [Hook types](https://kiro.dev/docs/hooks/types/) の Prompt Submit）。

- 終了コード 0 で、標準出力に `{"decision":"block"}`（任意の `reason` 付き）または `{"hookSpecificOutput":{"decision":"block"}}` を書く。両方の形に判断があるときは `hookSpecificOutput.decision` が優先される
- 終了コード 2 でも拒否され、標準エラーが Hook の出力に出る
- ほかの終了コードでは、プロンプトは送られ、Hook の出力はエージェントのコンテキストに加わらない
- 拒否されると、チャットに `A UserPromptSubmit hook blocked this prompt. See the hook output for details.` と出る

`Stop`・`SubagentStop` Hook が `hookSpecificOutput` と一緒にブロックの判断を出したときも、エージェントが作業を続けるようになりました（v3.7.0 の修正）。Hook の全体は [22. Hooks](22_Hooks.md) を参照してください。

## `/compact` への指示と `/recap`（v3.6.0）

- **`/compact <指示>`**: V3 のセッションで `/compact Keep the migration decisions and remaining validation steps` のように書くと、その 1 回の手動 compaction の要約に使われる。指示は最大 4,000 文字。自動の compaction と、指示なしの次の `/compact` は標準の要約になる。V2 のセッションは指示を無視して標準の compaction を行う（公式 [Compaction](https://kiro.dev/docs/compaction/)、Page updated: 2026-11-24）
- **`/recap`**: V3 のセッションで、これまでの会話の短い recap を示す（公式 [Slash commands](https://kiro.dev/docs/reference/slash-commands/#recap)）。`/settings` の **Features** で **Session recap**（`chat.enableSessionRecap`）をオンにすると、ターンの終了後に端末から 3 分離れたあと、戻ったときにプロンプトの上へ自動で recap を示す。自動の recap には、3 ターン以上の完了と、フォーカスの変化を報告する端末が要り、recap ごとに（手動も）モデル呼び出しが 1 回課金される。Lite モードでは自動の recap を作らない。3.6 以降、設定を変えても再起動は要らない（公式 [In-session settings](https://kiro.dev/docs/cli/chat/settings/)）。実機 3.8.0 の `settings list --all` の説明には「requires the KAS engine」とある（KAS は [09_v3/](../09_v3/README.md) を参照）

## 通知の設定・fullscreen・ツール呼び出しの台帳（v3.6.0・v3.6.2）

- **通知**: `/settings` の **Notifications** で、アラートのオン・オフ（`chat.enableNotifications`）、方法（`/settings` の Method 欄の表示名は `auto`・`bell`・`OSC 9`。設定値 `chat.notificationMethod` は `auto`・`bel`・`osc9`）、音（`chat.notificationSound`。既定はオン。グローバルのみ）を選ぶ。端末自身のアラート音は残る（公式 [In-session settings](https://kiro.dev/docs/cli/chat/settings/)、設定値は公式 [Settings](https://kiro.dev/docs/reference/settings/) と実機 3.8.0 の `settings list --all`）
- **fullscreen**: `/fullscreen` の選択が保存され、新しいセッションは最後に使ったモードで始まる
- **ツール呼び出しの台帳**: ツール呼び出しが返答の下に短い台帳として並び、エージェントが次へ進むと 1 行にたたまれる。失敗した呼び出しは個別の行を保つ。v3.6.2 では、`lean` プリセット（`/settings output-details`）が各呼び出しの理由を示し、`Ctrl+O` がツール出力の展開・折りたたみになった（`Esc` は折りたたまない）

## 権限のプロンプトから Approve for me を有効にする（v3.6.2）

Approve for me が使えるローカルの V3 セッションで、「1 回だけ許可」を出す権限のプロンプトが「Allow once and enable Approve for me」も出します。ワークスペースを確認すると、その操作を許可し、そのワークスペースで Approve for me をオンにします（公式 [Permissions](https://kiro.dev/docs/permissions/#approve-for-me)）。Approve for me の仕様は [54. v2.35〜v2.37 新機能](54_v237NewFeatures.md) を参照してください。

## V3 のヘッドレス実行の改善（v3.4.0〜v3.6.2）

- `--cloud --resume` が `--no-interactive` でも最新のクラウドセッションを続け、ないときは終了コード 1 で終わる（v3.4.0）
- コンテキストウィンドウに収まらないプロンプトの新しい `--no-interactive` セッションは、要約や切り詰めたコピーで答えず、終了コード 1 で失敗する（v3.4.0）
- `2>&1` でエラーを標準出力に合流させても、V3 のヘッドレス実行が途中で終わらない（v3.4.0）
- `stream-json` のエラーレコードが、バックエンドのエラーの種類を `errorType` と `retryErrorType` に示す（v3.5.0）
- `--mode` が、エージェントを指定しない V3 の `--no-interactive` に適用され、提供されないモードは終了コード 4 で止まる（v3.5.0）。v3.6.2 以降、どのエージェントのファイルも提供しない `chat.defaultAgent` は警告を出して既定のエージェントで続ける（`--mode` を併用すると終了コード 4 のまま）。V3 にはガイドのエージェントがないため、エージェントのファイルが `kiro_guide` を定義していなければ `--agent kiro_guide` は終了コード 4 になる（公式 [Exit codes](https://kiro.dev/docs/reference/exit-codes/)、Page updated: 2026-11-26。→ [15. ExitCodes](15_ExitCodes.md)）
- `--agent kiro_default` と `--agent kiro_planner` が V3 の既定のエージェントとプランのエージェントを起動し、`--trust-tools=web_search` が Web 検索を信頼する（v3.6.2）

ヘッドレスの全体は [公式 Headless mode](https://kiro.dev/docs/cli/headless/) を参照してください。

## クラウドセッション（v3.4.0・v3.5.0）

- **VPC への接続（v3.5.0）**: 組織が Kiro のクラウドセッションを、Amazon VPC のプライベートなリソースに接続できる。管理者が Kiro コンソールで接続を作り、Controls でプロファイルの既定にする。Enterprise プランの IAM Identity Center プロファイル、US East（N. Virginia）（`us-east-1`）が対象で、プロファイルは Controls を使っている必要がある（公式 [Cloud sessions の VPC](https://kiro.dev/docs/cloud-sessions/vpc/)、Page updated: 2026-11-20）。「プレビュー」は公式 [Changelog v3.5](https://kiro.dev/changelog/cli/3-5/) の本文の表現で、VPC ページには preview の表記がない。Controls の変更は publish するまで適用されない。既定の接続はプロファイル全体に適用され、グループや利用者単位には割り当てられず、既存のセッションは開始時の接続を保つ。接続したクラウドセッションは、`kiro-cli --cloud` で開始すると、入力欄の下の行と `/session-id` に接続名・VPC ID・リージョンを示し、プレーンテキストの `--no-interactive --cloud` は stderr に `[cloud] vpc <name> · <vpc-id> · <region>` を出し、`--output-format stream-json` は `vpcConnection` を持つ `cloudSession` レコードを出す。Amazon VPC は、利用者が定義した論理的に分離された仮想ネットワークに AWS のリソースを起動できるサービスで、VPC は従来のネットワークに近い仮想ネットワークである（[AWS ドキュメント What is Amazon VPC?](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html)）
- **ヨーロッパ（フランクフルト）（v3.4.0）**: そのリージョンの Kiro プロファイルが、クラウドセッションを作成し接続できる
- **実行できないものを隠す（v3.4.0）**: クラウドセッションが実行できないコマンド（例: `/permissions`・`/chat save`）を `/` メニュー・Tab 補完・`/help` から外し、打つと動かない理由を示す
- **そのほか（v3.4.0）**: `--no-interactive --cloud` がローカルの `mcp.json` の使われないサーバーの数を伝える。クラウドの `/knowledge add`・`/knowledge update` が、索引するパスがサンドボックスの中だと伝える。`Ctrl+C` を 2 回で、エージェントが作業を続けるかを尋ねる

## MCP の組織サインイン（v3.5.0）

V3 のセッションで、組織のサインインを使うよう設定した MCP サーバーは、サーバーごとのブラウザのフローではなく、組織の ID プロバイダーでの 1 回のサインインを共有します（公式 [MCP configuration](https://kiro.dev/docs/mcp/configuration/#organization-sign-in)）。

```bash
kiro-cli mcp idp setup --issuer <URL> --client-id <ID> [--name <NAME>] [--authorization-endpoint <URL>] [--token-endpoint <URL>] [--force]
kiro-cli mcp idp show
kiro-cli mcp idp remove
```

1. `kiro-cli mcp idp setup` で ID プロバイダーの issuer とクライアント ID を登録する。`identityProvider` は、ユーザーレベルの `~/.kiro/settings/mcp.json` からだけ読まれ、ワークスペースの `mcp.json` にある写しは無視される（公式 [MCP configuration](https://kiro.dev/docs/mcp/configuration/)）。`mcp idp setup` がこのファイルに書き込むかは、`--help` に記載がなく未確認
2. `/mcp` を開き、`Enter` で 1 回サインインする。それまで、組織のサインインを使うサーバーは未接続のまま
3. HTTP サーバーの追加では、`kiro-cli mcp add --url ... --oauth-mode <browser|enterprise|auto>`（`enterprise` は組織のサインインだけを使い、ブラウザを開かない。`auto` は、サーバーが対応するときは組織のサインイン、対応しないときはそのサーバーのブラウザのサインインを使う。既定は `browser`。`oauth.mode` として保存され、V2 は無視する）と、所有者が Kiro にクライアント ID を発行した HTTP サーバー向けの `--oauth-client-id <ID>`（`oauth.clientId` として保存）が使える。どちらも `--url` が必須で、組織のレジストリがそのサーバーの OAuth を管理しているときは拒否される

v3.4.0 では、エージェント設定の `oauth` 設定が保たれ、`oauth.oauthScopes`・`oauth.scopes` の入れ子のスコープと `timeoutMs` の接続タイムアウトが守られるようになりました。v3.5.0 では、コンテナ型の MCP サーバーの接続、トークン更新の 307・308 リダイレクト、コールバックのパスの検証が修正され、v3.6.0 では、リクエストの途中の追加の OAuth スコープの要求への再認可と、複数の端末からの同時のサインインの保持が加わりました。v3.6.1 は、リダイレクトのパスとして `/oauth/callback` だけを許可する ID プロバイダーのサインインを直しました（一部のサーバーは、もう一度のサインインが必要）。MCP の OAuth は [32. MCP OAuth Management](32_MCPOAuthManagement.md) も参照してください。

## `kiro-cli login` のサインインポータル（v3.5.0）

`auth.portalUrl` を設定すると、`kiro-cli login` が既定の `https://app.kiro.dev` ではなくそのポータルをブラウザで開きます（公式 [Settings](https://kiro.dev/docs/reference/settings/)）。

- 値は `https` の URL で、認証情報・クエリ・フラグメントを含まず、2,048 バイト以下、制御文字なし。ほかの値は警告とともに無視され、次の取得元が適用される
- **グローバルのみ**。ワークスペースの `.kiro/settings/cli.json` では設定できない
- `managed-settings.json` が存在するのに読み取りや解析ができないときは、ポリシーまたは既定のポータルが使われ、`KIRO_AUTH_PORTAL_URL` と `auth.portalUrl` の両方が無視される
- 優先順位は、管理者の `AuthPortalUrl` ポリシー、`managed-settings.json` の `auth_portal_url`、環境変数 `KIRO_AUTH_PORTAL_URL`、`auth.portalUrl`、既定の順。`KIRO_AUTH_PORTAL_URL` は検証されず、ローカルや本番前のポータル向けに `http` の URL も使える
- ブラウザでのサインインだけに適用される。デバイスコードのフロー（`--use-device-flow`、リモートの端末）は、リンクをサインインサービスから得る

```bash
kiro-cli settings auth.portalUrl https://portal.example.com
kiro-cli settings auth.portalUrl   # 値を確認
```

## MCP サーバーのスキルと `.agents/skills`（v3.7.0・v3.7.1）

次の 2 項目のうち、MCP サーバーのスキルは公式 [Skills](https://kiro.dev/docs/skills/) の説明、`.agents/skills` は Skills ページと Changelog の説明です。

- **MCP サーバーのスキル（v3.7.0）**: MCP の Skills 拡張でスキルを配信するサーバーのスキルが、ローカルのスキルと並んでカタログに加わる。`mcp/docs::pdf-forms`（`docs` は MCP 設定のサーバー名）のような名前空間付きのハンドルで読み込む。ローカルの名前だけ（`pdf-forms`）では MCP のスキルは読み込まれない。Kiro は読み込む前に確認する。確認なしで読み込むには、`mcp/docs::*` のようなハンドルに一致する `skill` ルールを加える。同じハンドルのローカルのスキルが優先される。サーバーのハンドルへの拒否ルールは、そのスキルをカタログから隠す
- **`.agents/skills`（v3.7.1）**: ホームディレクトリ（`~/.agents/skills/`）と各ワークスペースの `.agents/skills/` からも、`.kiro/skills/` と並べてスキルを読み込む。同じスコープで同名のスキルがあるときは `.kiro/skills/` が優先される。
  - 次の 3 点は、公式 [Changelog v3.7](https://kiro.dev/changelog/cli/3-7/) の Patches 節（v3.7.1）の記述で、Skills ページには記載がない: 信頼していないワークスペースでは、`.kiro/skills/` と同様に、書き込みの前に確認する。フロントマターの値が不正な YAML（例: `argument-hint: [pr] [base]`）のスキルも読み込まれる。Power の中のリンクが Power のフォルダの外を指すスキル・MCP サーバー・steering ファイルは、読み飛ばされる

スキルの全体は [公式 Skills](https://kiro.dev/docs/skills/) を参照してください。

## サンドボックス（v3.7.0）

ローカルの V3 セッションの `/sandbox`（→ [50. v2.31 新機能](50_v231NewFeatures.md)）に、次が加わりました（公式 [Sandbox](https://kiro.dev/docs/sandbox/)）。

- `sandbox.json` の `fsMode`（`allow`・`block`。既定 `allow`）が、どの権限ルールにも当たらないパスへのサンドボックスのコマンドの扱いを決める。※v3.10.0 以降の macOS と Linux では、`fsMode` が `block` のとき、サンドボックス化した MCP サーバーは、ワイルドカードの read deny が対象とするファイルを、パスの一部がシンボリックリンクでも読めず、そのようなルールが隠すフォルダにコードがある MCP サーバーは起動しない（公式 [v3.10](https://kiro.dev/changelog/cli/3-10/) の Improvements。→ [50. v2.31 新機能](50_v231NewFeatures.md)、[58. v3.8.1〜v3.10 新機能](58_v310NewFeatures.md)）
- 組織の、必須の使用・ファイルモード・ネットワークモードの設定が適用され、組織がロックした値は変えられない
- サンドボックスのコマンドは、ファイルの権限ルールに従い、Kiro が保存した鍵を読み書きできない。ラップした MCP サーバーは Kiro の保護されたファイルを変更できない。Linux では、デスクトップのセッションのサービスに触れない
- Linux で、ネットワークを絞るモードが `socat` を要求しなくなった
- 実行中のセッションで `/sandbox` をオンにしても、サンドボックスのルールが許すネットワークアクセスや Windows のすべてのコマンドがブロックされない（修正）。macOS のサンドボックスのコマンドと MCP サーバーは、POSIX セマフォを使える（v3.4.0 の修正）

## セッション・端末の変更（v3.7.0）

- **端末の再起動後に会話を開き直す**: Program Resume Protocol（OSC 7577）のトークンを渡す端末では、対話型の V2・V3 の起動が、表示中のローカルのセッションを再開するコマンドを報告できる。Kiro は、既定でない Kiro のホーム、手動で設定したエージェントのエンドポイント、未対応の場所には報告しない。起動前に `KIRO_NO_PROGRAM_STATUS=1` を設定すると、この更新を無効にできる（公式 [Terminal UI](https://kiro.dev/docs/cli/terminal-ui/)、Page updated: 2026-11-30。→ [18. TerminalUI](18_TerminalUI.md)）
- **セッションを離れると作業が止まる**: ローカルの V3 セッションを離れると、ワークフローを一時停止し、実行中の compaction を終える。戻ると、そのセッションだけに許可していたツールの権限を改めて尋ねる。クラウドセッションは動き続ける
- **最初の画面を先に表示**: テーマ・tmux・Git の確認の前に、最初の画面を描画する
- **大きな会話・大きな差分**: モデルに収まらない会話は、次のリクエストの前に compaction する。非常に大きな書き込みは、行ごとの簡易な比較を示すことがあり、数千行の差分でも固まらない

## 管理者向けの変更（v3.6.0）

- **V2 を止める**: 管理者が `managed-settings.json` の `settings` オブジェクトで `"cli_v2.enabled": false` にすると、V2 が既定になる対話型の起動は、通知とともに V3 で始まる。`kiro-cli --v2` のような V2 の明示的な起動、非対話型の起動、V3 が動かない端末での起動は、メッセージとともに終了する（公式 [Agent harness](https://kiro.dev/docs/cli/agent-harness/)）
- **保存されたログインが `KIRO_API_KEY` に優先**: サインインしているときは、そのログインを使い、起動時にそう伝える。キーを使うには `kiro-cli logout` を実行する
- **全ユーザー向けの Windows インストーラー**: stable リリースに加わり、端末ごとに 1 回インストールできる。v3.5.0 では、全ユーザー向けにインストールした Kiro CLI の上に、非表示のユーザーごとのコピーを入れず、`kiro-cli update` が管理者向けの案内を出して 0 以外で終了する

## `/memories`（v3.4.0・v3.5.0・v3.8.0）

- **v3.4.0**: V3 のセッションの `/memories` の設定が、「Use and create automatically」「Use and create when asked」「Use but don't create」「Off」の 4 つの選択を示した
- **v3.5.0**: アクセスレベル（`read & write`・`read only`・`off`）と、別の **Automatic memory updates** のチェックボックスに戻った（公式 [Memory](https://kiro.dev/docs/memory/)、Page updated: 2026-11-18）
- **v3.8.0**: 公式 [Memory Across Devices](https://kiro.dev/changelog/cli/memory-sync-in-kiro-cli/) と公式 [Memory](https://kiro.dev/docs/memory/)（Page updated: December 9, 2026）によれば、次のとおり
  - **3 つの選択肢**: ローカルの V3 セッションで `/memories` → `config` を選ぶと、**Use and create new memories**（記録を使い、新しい記録を自動で作る）・**Use but don't create**（既存の記録を使うが、新しく作らない）・**Off**（記録を使わず、作らず、更新しない）の 3 つが示される。3.5.0 のアクセスレベルと **Automatic memory updates** のチェックボックスを置き換えたもので、変更は新しいセッションに適用される。同じマシンの Kiro IDE と Kiro CLI はこの設定を共有する
  - **端末間の同期**: `config` で **Sync memories across your account** を選んで `Space` を押す。記録は Kiro のアカウントに保たれ、サインインするすべての端末と Kiro Web で使える。設定はアカウント全体で 1 つで、Memory がオンの端末だけが同期する。同期はセッションの開始時と、実行中は約 5 分ごとに行われる。API キーでのサインインでは使えない。Enterprise Management の適用を受けるプロファイルでは、管理者が先に許可する（`cloud_memory.enabled`）
  - **取り込み・書き出し**: `/memories` の import が、別のアシスタントまたは `.jsonl` ファイルから記録を取り込み、export が記録をクリップボードにコピーするか `kiro-memories.jsonl` として保存する。v3.9.0 で、取り込みと書き出しがすべての利用者に開かれた（公式 [v3.9](https://kiro.dev/changelog/cli/3-9/) の Fixes。CLI 内蔵 changelog 3.9.0 は「`/memories` import and export work for every user instead of saying they are coming soon」）。同じく v3.9.0 で、同じマシンの Kiro IDE で選んだ同期の設定が、再起動なしで Kiro CLI に届くようになった（公式 [v3.9](https://kiro.dev/changelog/cli/3-9/) の Fixes）
  - **一覧の同期の状態**: `/memories` の list が、各記録のスコープの後に `synced`・`not synced yet`・`kept on this machine` などの状態を示す
  - CLI 内蔵 changelog（実機 3.8.0）の「Kiro が各記録をどのくらいの頻度で使ったかの表示」は、公式の 3.8.0 のページにも公式 Memory にも記載がなく、内蔵 changelog のみの記述

Memory の全体は [48. v2.29 新機能](48_v229NewFeatures.md) を参照してください。

## 実機での確認（kiro-cli 3.8.0・Linux）

- `kiro-cli settings list --all` に `auth.portalUrl`（「Browser sign-in portal URL, https only…」）・`chat.notificationSound`・`chat.enableSessionRecap`・`compaction.autoCompactionThreshold`・`chat.memories.scope`（説明「Scopes the /memories list shows: 'global', 'repo', 'other'」）・`chat.memories.sortBy`（「/memories list sort key」）・`chat.memories.sortDirection`（「/memories list sort direction: 'desc' or 'asc'」）が表示される（実機の説明文のみ。動作は未確認。→ [設定リファレンス](../04_reference/01_settings.md)）
- `kiro-cli mcp --help` に `idp` サブコマンドがあり、`kiro-cli mcp idp --help` に `setup`・`show`・`remove` が表示される。`kiro-cli mcp add --help` に `--oauth-mode` と `--oauth-client-id` がある
- `kiro-cli --help` のオプションに `--v2`・`--v3`・`--resume-picker`（別名 `--list`）・`--cloud`・`--repo` がある
- 次は実機で動作を確かめていないため**実機では未確認**: `updatedInput`・`PermissionRequest`・`SubagentStop`・`UserPromptSubmit` の各 Hook の動作、VPC への接続、`kiro-cli mcp idp` による組織サインイン、MCP サーバーのスキル、`.agents/skills`、`/sandbox` の `fsMode`、`/recap`、通知の設定、`cli_v2.enabled`、`/memories` の同期・取り込み・書き出し

## 関連リンク

### 本サイト

- [58. v3.8.1〜v3.10 新機能](58_v310NewFeatures.md)
- [56. v3.1〜v3.3 新機能](56_v33NewFeatures.md)
- [55. v3.0 新機能](55_v30NewFeatures.md)
- [54. v2.35〜v2.37 新機能（Approve for me）](54_v237NewFeatures.md)
- [50. v2.31 新機能（`/sandbox`）](50_v231NewFeatures.md)
- [48. v2.29 新機能（Memory）](48_v229NewFeatures.md)
- [32. MCP OAuth Management](32_MCPOAuthManagement.md)
- [22. Hooks](22_Hooks.md)
- [09_v3/（Kiro CLI v3）](../09_v3/README.md)
- [設定リファレンス](../04_reference/01_settings.md)
- [CLI コマンドリファレンス](../04_reference/03_cli-commands.md)
- [スラッシュコマンドリファレンス](../04_reference/02_slash-commands.md)
- [変更履歴](../02_update/01_changelog.md)

### 公式情報源

- [Kiro CLI Changelog: Memory Across Devices（v3.8.0）](https://kiro.dev/changelog/cli/memory-sync-in-kiro-cli/)
- [Kiro CLI Changelog v3.7](https://kiro.dev/changelog/cli/3-7/)
- [Kiro CLI Changelog v3.6](https://kiro.dev/changelog/cli/3-6/)
- [Kiro CLI Changelog v3.5](https://kiro.dev/changelog/cli/3-5/)
- [Kiro CLI Changelog v3.4](https://kiro.dev/changelog/cli/3-4/)
- [Hook types](https://kiro.dev/docs/hooks/types/)
- [Settings リファレンス](https://kiro.dev/docs/reference/settings/)
- [CLI commands](https://kiro.dev/docs/reference/cli-commands/)
- [Slash commands](https://kiro.dev/docs/reference/slash-commands/)
- [In-session settings](https://kiro.dev/docs/cli/chat/settings/)
- [Terminal UI](https://kiro.dev/docs/cli/terminal-ui/)
- [MCP configuration](https://kiro.dev/docs/mcp/configuration/)
- [Skills](https://kiro.dev/docs/skills/)
- [Sandbox](https://kiro.dev/docs/sandbox/)
- [Memory](https://kiro.dev/docs/memory/)
- [Cloud sessions の VPC](https://kiro.dev/docs/cloud-sessions/vpc/)
- [Agent harness](https://kiro.dev/docs/cli/agent-harness/)
- `kiro-cli version --changelog=all` / `kiro-cli settings list --all` / `kiro-cli mcp idp --help`（実機 3.8.0）

**最終更新**: 2026-12-10
**対象バージョン**: Kiro CLI v3.8.0（v3.4.0〜v3.8.0 とパッチ版 v3.6.1・v3.6.2・v3.7.1。V3 が既定のハーネス。v3.8.1 以降は 58）
