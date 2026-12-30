[ホーム](../README.md) > [機能詳細ガイド](README.md) > v3.11〜v3.13 新機能

---

# 59. v3.11〜v3.13 新機能 — kmux・テーマ・組織サインイン・信頼しないヘッドレス実行・Approve for me の制限・fullscreen の SSH 対応

## 概要

Kiro CLI の **v3.11.0**（2026-12-15）から **v3.13.0**（2026-12-18）までの 3 つの系列（3.11・3.12・3.13）と、パッチ版 v3.11.1・v3.12.1 をまとめた文書です。いずれも V3 が既定のハーネスになった後の版です。公式の記述が V2 を対象にしている項目は、本文で「V2」と示します。

- **v3.11.0**: `kiro-cli login --use-device-flow` の組織の ID プロバイダー対応、ヘッドレスの `kiro-cli chat --workspace-trust=untrusted`、ACP クライアントへのサンドボックスの適用
- **v3.11.1**: MCP App のビュー（`Alt+O`）、Post Tool Use Hook の `systemMessage` のチャット表示、`kiro-cli diagnostic`・`kiro-cli issue` の認証情報の伏せ字化
- **v3.12.0**: kmux（`kiro-cli kmux`）、`/theme` とテーマファイル、MCP の呼び出しの時間切れ・サインイン・スキル・Power の入力、Hook のセッションの種類の選択、ワークフローの `include`
- **v3.12.1**: kmux のメッセージ・`/kmux` の説明・サイドバー・`/settings` の文言のパッチ
- **v3.13.0**: Approve for me の確認までのブロック回数、fullscreen の SSH・tmux 向けの差分の再描画、`oauth.resource`、`welcome.tips`、macOS と Windows のサンドボックスの強化

> **出典**: 公式 Changelog [v3.11](https://kiro.dev/changelog/cli/3-11/)・[v3.11.1](https://kiro.dev/changelog/cli/3-11-1/)・[v3.12](https://kiro.dev/changelog/cli/3-12/)（v3.12.1 は同じページの Patches 節）・[v3.13](https://kiro.dev/changelog/cli/3-13/) と、各節に示す公式ドキュメントへのリンクです。**公式ドキュメントのページ本文は、今回の反映では読んでいません**（リンク先は、公式 Changelog の「Learn more」が示すもの）。そのため、各節は公式 Changelog の記述に基づき、公式ドキュメントにしかない細部は書いていません。CLI 内蔵 changelog は利用できない前提で参照していません。実機 3.13.0（macOS）の `--help` と `kiro-cli settings list --all` は、名前の確認だけに使いました（最後の節）。

- **v3.13.0**: 20 項目（公式の主要節 2／Improvements 3／Fixes 15）
- **v3.12.1**: 1 項目（公式の Patches 節）
- **v3.12.0**: 28 項目（公式の主要節 2／Improvements 8／Fixes 18）
- **v3.11.1**: 8 項目（公式の主要節 1／Improvements 2／Fixes 5）
- **v3.11.0**: 13 項目（公式の主要節 2／Improvements 2／Fixes 9）

各項目の一覧は [変更履歴](../02_update/01_changelog.md) にあります。以下は、機能として説明が要るものです。v3.8.1〜v3.10.0 は [58. v3.8.1〜v3.10 新機能](58_v310NewFeatures.md) にあります。なお、公式には v3.10.1〜v3.10.3 のパッチ版もありますが、本サイトには未反映です（→ 変更履歴の冒頭の注記）。

## kmux — 複数のセッションを並べて動かす（v3.12.0・v3.12.1・v3.13.0）

`kiro-cli kmux` は、ローカルの Kiro CLI のセッションを、1 つの保存したプロジェクトの中のタブと分割ペインに整理します（公式 [kmux](https://kiro.dev/docs/cli/kmux/)。公式 Changelog [v3.12](https://kiro.dev/changelog/cli/3-12/) の主要節）。

- **サイドバー**: 各セッションが注意を要する場所を示す
- **セッション間のやり取り**: プロジェクトの中のセッションは、既定で互いに読み、メッセージを送れる
- **v3.14.0**: メッセージを送る前に、権限ルールが許可していない限り、Kiro が確認するようになった（→ [60. v3.14 新機能](60_v314NewFeatures.md#セッション間のメッセージの承認と-windows-の-kmuxv3140)）
- **レイアウトの保存**: プロジェクトがレイアウトを保存するため、`kiro-cli kmux --resume` で最近の作業を開き直せる
- **チャットから開く**: チャットで `Ctrl+Q` を 2 回押すと kmux を開く
- **v3.12.1**: kmux のメッセージ、`/kmux` の説明、セッションのサイドバー、`/settings` の文言を分かりやすくした（公式 Changelog v3.12 の Patches 節）
- **v3.13.0**: タブを動かした後、kmux のサイドバーがタブの順序に従うようになった（公式 Changelog [v3.13](https://kiro.dev/changelog/cli/3-13/) の Fixes）

```bash
kiro-cli kmux            # 新しいプロジェクトを開く
kiro-cli kmux --resume   # 最近の作業を開き直す
```

公式 Changelog は、kmux の設定名と `/kmux` の使い方を説明していません。実機 3.13.0 の `kiro-cli kmux --help` は、説明を「Open a KMUX Project. Requires the KMUX feature to be enabled」とし、`--resume`（「Resume the most recently used Project across all directories」）・`--resume-id <PROJECT_ID>`・`--resume-picker`（別名 `--list`）・`--agent <AGENT>`・`-a, --trust-all-tools` を示します。kmux の有効化の方法は公式に記載がなく**未確認**です。複数セッションの基本は [04. MultiSession](04_MultiSession.md) を参照してください。

## テーマと見た目（v3.12.0・v3.13.0）

- **`/theme`（v3.12.0）**: フルターミナル UI の Default または Classic の見た目を選び、カラーパレットと組み合わせる。自分の色と見た目の選択のためのテーマファイルを作ること、有効なテーマや外観の設定を Kiro に頼んで変えることもできる（公式 [Terminal UI テーマ](https://kiro.dev/docs/cli/terminal-ui/themes/)）。v3.7.1 で加わった `/theme auto`・`/theme dark`・`/theme light` は [スラッシュコマンドリファレンスの `/theme`](../04_reference/02_slash-commands.md#theme) にあります
- **端末のタイトル（v3.12.0）**: 端末のウィンドウとタブのタイトルが、既定でセッション名を示す。端末自身のタイトルを保つには、`/settings` の Appearance の Terminal title をオフにする。Kiro を終了すると、対応する端末で前のタブのタイトルに戻る。Kiro の中断中や外部エディターの実行中はタイトルを消し、戻るとセッション名を示す（公式 [Chat settings](https://kiro.dev/docs/cli/chat/settings/#appearance)）
- **クリックできるリンク（v3.12.0）**: コードの中で折り返す URL・`!` の出力・ツールの出力を含むリンクがクリックできるまま残り、Rex ターミナルを含むより多くの端末でリンクが有効になる。オフにするには環境変数 `KIRO_NO_HYPERLINKS=1` を設定する（公式 [Terminal UI](https://kiro.dev/docs/cli/terminal-ui/#disabling-individual-features)）
- **ようこそ画面のヒント（v3.13.0）**: `welcome.tips` で、ようこそ画面の「Did you know?」のヒントをオフにする（公式 Changelog の「Learn more」は、[テーマファイルのリファレンス](https://kiro.dev/docs/cli/terminal-ui/themes/#theme-file-reference)を指す）。`welcome.tips` が `settings` のキーか、テーマファイルの項目かは、公式 Changelog に明記がなく**未確認**です。実機 3.13.0 の `kiro-cli settings list --all` に `welcome.tips` はありません

## 組織の ID プロバイダーでのデバイスサインイン（v3.11.0）

`kiro-cli login --use-device-flow` が、Microsoft Entra ID や Okta などの組織の ID プロバイダーで使えるようになりました（公式 [Authentication](https://kiro.dev/docs/getting-started/authentication/#sign-in-through-your-organizations-identity-provider)）。

- 職場のメールアドレスまたは Kiro の開始 URL を入力し、任意のデバイスで ID プロバイダーのページでのサインインを完了する
- SSH のセッション、コンテナ、ブラウザのないマシンで役に立つ
- 先に、ID プロバイダーの管理者が、Kiro アプリのデバイスサインインを許可する必要がある

実機 3.13.0 の `kiro-cli login --help` は、`--identity-provider <IDENTITY_PROVIDER>` の説明に「use your work email or Kiro start URL to find your organization's identity provider」と例（`--identity-provider user@example.com`・`--identity-provider kiro.dev/start/K-AAEXAMPLE`）を示し、`--use-device-flow` を「Always use the OAuth device flow for authentication」としています。→ [12. RemoteAuth](12_RemoteAuth.md)、[CLI コマンドリファレンスの `kiro-cli login`](../04_reference/03_cli-commands.md)

## 信頼しないヘッドレス実行と ACP のワークスペースの信頼（v3.11.0・v3.12.0・v3.13.0）

- **ヘッドレスの chat（v3.11.0）**: CI やレビューしていないリポジトリで動かすヘッドレスの `kiro-cli chat` に `--workspace-trust=untrusted` を付けると、Kiro はそのフォルダ自身の MCP サーバー・エージェント・Hook・そのほかのワークスペースの設定を読み込まない。ユーザーレベルの設定は読み込まれ、自分の Hook を含め、Hook は実行されない。**このフラグは実行をサンドボックスで囲まない**（公式 [Permissions](https://kiro.dev/docs/permissions/#run-headless-in-an-untrusted-folder)）
- **信頼しない ACP のワークスペース（v3.12.0）**: 信頼しない ACP のワークスペースが、設定・Power・ユーザーのエージェントの MCP サーバーを起動しなくなった（公式 Changelog v3.12 の Fixes）
- **クラウドセッション（v3.13.0）**: `kiro-cli acp --workspace-trust=untrusted` が、自分で開いていないクラウドセッションへのリクエストを拒否する（公式 Changelog v3.13 の Fixes）

```bash
kiro-cli chat --no-interactive --workspace-trust=untrusted "このリポジトリの構成を要約して"
```

実機 3.13.0 の `kiro-cli chat --help` は、`--workspace-trust <TRUST>` を「Workspace trust for a non-interactive run: "trusted" loads this folder's MCP servers, hooks, agents and other workspace config, "untrusted" loads none of it and runs only on the V3 engine. Without it the run is trusted, as before」と説明します。`--trust-workspace`（その起動だけフォルダを信頼する）とは別のフラグです。→ [52. v2.33 新機能](52_v233NewFeatures.md)、[13. ACP](13_ACP.md)、[58. v3.8.1〜v3.10 新機能](58_v310NewFeatures.md#acp-のワークスペースの信頼v390)

## Approve for me の確認条件（v3.13.0）

Approve for me は、フラグ付きの操作について、3 回ではなく **1 回続けてブロックした後**に確認を求めるようになりました。危険な実行に早く気づけます。確認を求めるまでに許すブロックの回数を変えること、すべてのブロックで確認を求めることもできます。変更は、次に Kiro CLI を起動したときに適用されます（公式 [Permissions](https://kiro.dev/docs/permissions/)）。多くのツール呼び出しが同時に動くとき、Approve for me がすぐには確認を求めなくなる修正も入っています（公式 Changelog v3.13 の Fixes）。

公式 Changelog は設定名を書いていません。実機 3.13.0 の `kiro-cli settings list --all` には、次の 2 つがあります（説明文の原文の要約。公式 Changelog との対応は、説明文との照合であり、公式に記載がありません）。

| 設定 | 実機 3.13.0 の説明文（要約） |
|------|------|
| `approveForMe.breakerConsecutiveSteps` | 確認を求めるまでの、ブロックされた操作が続くステップの数。範囲 0〜10、既定 1（実験が別の値を設定する場合を除く）。0 は最初のブロックから確認を求める。KAS エンジンのみ、次のエンジンの起動から適用 |
| `approveForMe.breakerTotalBlocks` | 確認を求めるまでの、ブロックされた操作の合計数。範囲 0〜100、既定 20（実験が別の値を設定する場合を除く）。0 は最初のブロックから確認を求める。KAS エンジンのみ、次のエンジンの起動から適用 |

説明文によれば、合計が 0 を超えて、続くステップの数より小さい値を両方に設定すると、両方が既定に戻ります。Approve for me の使い方は [17. Granular Tool Trust](17_GranularToolTrust.md) と [57. v3.4〜v3.8 新機能](57_v34NewFeatures.md) を参照してください。

## fullscreen と端末の動作（v3.11.0・v3.12.0・v3.13.0）

- **SSH と tmux での差分の再描画（v3.13.0）**: fullscreen のターミナル UI が、行全体ではなく、変わった部分だけを再描画することが多くなった。SSH 接続と tmux のセッションに流れる出力が大きく減り、tmux の中では再描画中にカーソルが画面を飛び回らなくなった（公式 [Fullscreen](https://kiro.dev/docs/cli/fullscreen/)）
- **入力と画面（v3.11.0）**: コマンドを入力してすぐに `Enter` を押すと、強調表示されたコマンドではなく入力したコマンドが実行される。`Esc` で閉じたパネルは返答が届いても開き直らない。tmux の中で SSH 越しに入力しても、キーごとにペイン全体を再描画しない。tmux の外で全画面のビューを離れたとき、古い画面が一瞬出ない。20 回の短いやり取りの後にターンがトランスクリプトから消えない
- **クリップボードと終了（v3.11.0）**: `/paste` が、BMP の画像だけを提供する WSL2 などの Linux のクリップボードで画像を認識する。Kiro CLI の終了が、遅いネットワークの検索で固まらない（`--resume` も遅くしていた）。切れた履歴ファイルから、不完全なプロンプト履歴を読まない
- **操作（v3.12.0）**: マウスホイールが `/review` のペインのポインタの下の部分をスクロールする。`/mcp` の後の `Tab` が `list` を提案する。完了したメッセージや `!` の出力の折り返された単語のダブルクリックが、単語全体をコピーする。`!` のシェルコマンドが、現在のフォルダが削除されているときに説明する。Plan モードへの切り替えで、コードを書くと言うようこその行が出ない
- **iTerm2（v3.11.1）**: マウスホイールを速く回したとき、fullscreen のチャットが通常の速さでスクロールする

fullscreen と tmux の全体は [18. Terminal UI](18_TerminalUI.md) を参照してください。

## MCP（v3.11.1・v3.12.0・v3.13.0）

### MCP App のビュー（v3.11.1）

対話型の V3 セッションで、独自のビューを持つ MCP ツールのツールカードに、ビューの行が出ます。**`Alt+O`** で最新のビューをブラウザで開くと、出力をテキストで読む代わりに、ツール自身のインターフェースを使えます。**ビューの内容は MCP サーバーが提供するため、信頼するサーバーのビューだけを開いてください**（公式 [MCP usage](https://kiro.dev/docs/mcp/usage/#open-mcp-app-views)）。

実機 3.13.0 の `kiro-cli settings list --all` には、関連する次のキーがあります（公式 Changelog に設定名の記載はなく、対応は説明文との照合です）。

| 設定 | 実機 3.13.0 の説明文（要約） |
|------|------|
| `chat.enableMcpAppViews` | KAS エンジンのブラウザでの MCP Apps のビュー（導入が届く場合）。未設定は環境に従い、`true` で強制オン、`false` でオフ。次の起動から適用 |
| `chat.mcpAppPreview` | MCP App のツールカードが生の結果の代わりに示すもの。`auto`（既定）・`text`・`off`。次の起動から適用 |
| `chat.keybindings.openMcpAppView` | 最新の MCP App のビューをブラウザで開くキー割り当て |

### 呼び出し・サインイン・スキル・Power（v3.12.0）

- **時間切れ**: 応答しなくなったツールの呼び出しが、固まらずに失敗する。上限は `requestTimeout` で変える（公式 [MCP configuration](https://kiro.dev/docs/mcp/configuration/#tool-call-limits)）
- **サインイン**: マルチテナントの Microsoft Entra ID のサーバーに、毎回同意画面を出さずにサインインする。設定した `oauthScopes` を要求し、更新が拒否されたときにサインインを促し、2 回目のサインインが始まったとき、待機中の同意ページを開き直す（公式 [MCP configuration](https://kiro.dev/docs/mcp/configuration/#oauth-authentication)）
- **スキル**: MCP サーバーから読み込んだスキルが含むファイルを、Kiro が読める（公式 [Skills](https://kiro.dev/docs/skills/)。→ [07. Skills](07_Skills.md)）
- **Power の入力**: Power が、呼び出しを取り消す代わりに、完了するための MCP のフォームまたはリンクを表示できる（公式 [MCP usage](https://kiro.dev/docs/mcp/usage/#mcp-elicitation)。→ [44. v2.25 新機能](44_v225NewFeatures.md)）
- **修正**: 最上位に `anyOf`・`oneOf`・`allOf` を持つ入力スキーマの MCP サーバーが、すべてのツール呼び出しで失敗しなくなった。レジストリの MCP サーバーが、レジストリのエントリが指定するパッケージのバージョンで起動する

### Entra ID と修正（v3.13.0）

- **`oauth.resource`**: Entra ID のサインインが失敗するとき、MCP サーバーに `oauth.resource` を設定する（公式 [MCP configuration](https://kiro.dev/docs/mcp/configuration/#oauth-properties)）
- **修正**: 2 つの MCP サーバーのツールに一致するエージェントの `tools` エントリが、どちらのツールも提供しなくなる。403 のスコープエラーで期限切れのサインインに答える MCP サーバーが、失敗せずにサインインを更新する。無効なイメージ参照を持つ OCI の MCP サーバーが、起動されず未解決として一覧に出る。`kiro-cli mcp add` が、MCP の設定の確認に失敗したとき、サービスのエラーコードを示す

OAuth の全体は [32. MCP OAuth Management](32_MCPOAuthManagement.md) を参照してください。

## Hook（v3.11.0・v3.11.1・v3.12.0）

- **メッセージのチャット表示（v3.11.1）**: 対話型の V3 セッションで、Post Tool Use Hook の `systemMessage` がチャットに表示される（公式 [Hook types](https://kiro.dev/docs/hooks/types/#post-tool-use)）
- **セッションの種類の選択（v3.12.0）**: `SessionStart` と `SessionEnd` の Hook を、メインのセッション・サブエージェントのセッション・ワークフローのステップだけで動かせる（公式 [Hook types](https://kiro.dev/docs/hooks/types/#select-sessions-for-session-start-and-session-end-hooks)）。選択の書き方は公式 Changelog に書かれていません
- **信頼しないヘッドレス実行（v3.11.0）**: `--workspace-trust=untrusted` の実行では、自分の Hook を含め、Hook は実行されない（上の節）

Hook の全体は [22. Hooks](22_Hooks.md) を参照してください。

## サンドボックス（v3.11.0・v3.12.0・v3.13.0）

- **ACP クライアント（v3.11.0）**: `sandbox.json` でサンドボックスをオンにしているとき、JetBrains の IDE や Zed などの ACP クライアントが、V3 の `kiro-cli acp` 経由で動かすシェルコマンドが、サンドボックスの中で動く（公式 [Sandbox](https://kiro.dev/docs/sandbox/)）
- **Windows（v3.12.0・v3.13.0）**: v3.12.0 で、サンドボックスのコマンドが、ホームフォルダの下への書き込みを求めたとき止まらなくなり、Kiro が通知音とバックグラウンドの確認にシステムの PowerShell を使うようになった。v3.13.0 で、ネットワークへのアクセスをブロックまたは制限したサンドボックスのコマンドが、コンピューター上のほかのサービスへ届かなくなった。**管理者として `/sandbox setup` を再実行し、ほかの Kiro クライアントも更新する**必要がある（公式 Changelog v3.13 の Fixes）
- **macOS（v3.13.0）**: ワークスペースがホームフォルダのとき、サンドボックスのコマンドが、ホームフォルダのドットファイルと LaunchAgents に書き込めなくなった
- **ほか（v3.13.0）**: サンドボックスをオフにするとき、サンドボックスの中で動いたことがない MCP サーバーの再起動を待たなくなった

サンドボックスの全体は [50. v2.31 新機能](50_v231NewFeatures.md) を参照してください。

## ファイル・ツール・そのほかの変更（v3.11.0〜v3.13.0）

- **診断の伏せ字化（v3.11.1）**: `kiro-cli diagnostic` と `kiro-cli issue` が、API キーなどの認証情報の値の代わりに `<redacted>` を表示する
- **シンボリックリンク（v3.12.0）**: `@file` の参照とファイルの添付が、シンボリックリンクをたどらなくなった
- **`.kiro` の大文字小文字（v3.12.0）**: 大文字小文字を区別しない Linux のマウントで、`.kiro` フォルダの大文字小文字違いが、同じ承認のルールに従う
- **`$HOME`（v3.12.0）**: `$HOME/` または `${HOME}/` を使うカスタムエージェントのリソースが、ホームフォルダから解決される
- **`web_fetch`（v3.12.0・v3.13.0）**: 切り詰めモードが、報告する 8,192 文字より少なく返さなくなった（v3.12.0）。ページの抽出に失敗したとき、エラーの文面をページとして返さず、エラーとして報告する（v3.13.0）。→ [組み込みツールリファレンス](../04_reference/04_built-in-tools.md)
- **ワークフローの `include`（v3.12.0）**: `include` ノードが、ワークフローの隣のレシピのファイル、または設定したレシピのフォルダにあるファイルを名前で指せる（公式 [Workflows](https://kiro.dev/docs/workflows/authoring/#reuse-a-recipe-with-include)）
- **`/spec`（v3.12.0）**: 親タスクが、必須のサブタスクが残っている間は完了しなくなった
- **メモリ（v3.13.0）**: 長く続くスペースまたはタブを含むメモリを保存しても、Kiro が固まらなくなった
- **Kiro からのお知らせ（v3.13.0）**: アカウントに影響するサービスについての Kiro からのお知らせが、チャットに表示される
- **`--effort`（v3.13.0）**: `--no-interactive` の実行の `--effort` が、無視されずにモデルの一覧を待つ
- **Windows の `!` コマンド（v3.11.0）**: ネットワーク共有のフォルダで cmd が実行する `!` コマンドが、`C:\Windows` ではなくそのフォルダで動く

## V2 のセッション（v3.11.1・v3.13.0）

公式が V2 と明記している修正は次のとおりです。

- **V2 のエージェントハーネス（v3.11.1）**: スロットルされたモデルのリクエストが、ターンを終えずに再試行される
- **V2 のセッション（v3.13.0）**: リクエストが失敗したとき、実際のツールの結果を、取り消し済みにせず保つ。V2 の ACP セッションで、自動承認したファイルの作成と挿入の diff が、書き込む前のファイルを示す

## 実機での確認（kiro-cli 3.13.0・macOS）

- `kiro-cli kmux --help`、`kiro-cli login --help`、`kiro-cli chat --help`（`--workspace-trust <TRUST>`・`--effort <EFFORT>`・`--no-interactive`）、`kiro-cli acp --help`（`--workspace-trust <TRUST>`）で、本文に書いたフラグ名を確認した
- `kiro-cli settings list --all` で、`approveForMe.breakerConsecutiveSteps`・`approveForMe.breakerTotalBlocks`・`chat.enableMcpAppViews`・`chat.mcpAppPreview`・`chat.keybindings.openMcpAppView`・`chat.terminalTitle`（既定 `true`）・`chat.theme` を確認した（→ [設定リファレンス](../04_reference/01_settings.md)）
- 次は実機で動作を確かめていないため**実機では未確認**: kmux、`/theme` の新しい見た目、組織の ID プロバイダーでのデバイスサインイン、`--workspace-trust=untrusted` の効果、Approve for me の回数の効果、fullscreen の差分の再描画、MCP App のビュー、`welcome.tips`、Hook のセッションの種類の選択、サンドボックスの変更、V2 の修正

## 関連リンク

### 本サイト

- [58. v3.8.1〜v3.10 新機能](58_v310NewFeatures.md)
- [57. v3.4〜v3.8 新機能](57_v34NewFeatures.md)
- [52. v2.33 新機能（ワークスペースの信頼確認）](52_v233NewFeatures.md)
- [50. v2.31 新機能（`/sandbox`）](50_v231NewFeatures.md)
- [44. v2.25 新機能（Powers）](44_v225NewFeatures.md)
- [32. MCP OAuth Management](32_MCPOAuthManagement.md)
- [22. Hooks](22_Hooks.md)
- [18. Terminal UI](18_TerminalUI.md)
- [17. Granular Tool Trust](17_GranularToolTrust.md)
- [13. ACP](13_ACP.md)
- [12. RemoteAuth](12_RemoteAuth.md)
- [07. Skills](07_Skills.md)
- [04. MultiSession](04_MultiSession.md)
- [09_v3/（Kiro CLI v3）](../09_v3/README.md)
- [設定リファレンス](../04_reference/01_settings.md)
- [CLI コマンドリファレンス](../04_reference/03_cli-commands.md)
- [スラッシュコマンドリファレンス](../04_reference/02_slash-commands.md)
- [組み込みツールリファレンス](../04_reference/04_built-in-tools.md)
- [変更履歴](../02_update/01_changelog.md)

### 公式情報源

- [Kiro CLI Changelog v3.13](https://kiro.dev/changelog/cli/3-13/)
- [Kiro CLI Changelog v3.12](https://kiro.dev/changelog/cli/3-12/)
- [Kiro CLI Changelog v3.11.1](https://kiro.dev/changelog/cli/3-11-1/)
- [Kiro CLI Changelog v3.11](https://kiro.dev/changelog/cli/3-11/)
- [kmux](https://kiro.dev/docs/cli/kmux/)
- [Terminal UI テーマ](https://kiro.dev/docs/cli/terminal-ui/themes/)
- [Terminal UI](https://kiro.dev/docs/cli/terminal-ui/)
- [Fullscreen](https://kiro.dev/docs/cli/fullscreen/)
- [Chat settings](https://kiro.dev/docs/cli/chat/settings/)
- [Authentication](https://kiro.dev/docs/getting-started/authentication/)
- [Permissions](https://kiro.dev/docs/permissions/)
- [Sandbox](https://kiro.dev/docs/sandbox/)
- [MCP configuration](https://kiro.dev/docs/mcp/configuration/)
- [MCP usage](https://kiro.dev/docs/mcp/usage/)
- [Hook types](https://kiro.dev/docs/hooks/types/)
- [Skills](https://kiro.dev/docs/skills/)
- [Workflows](https://kiro.dev/docs/workflows/authoring/)
- `kiro-cli kmux --help` / `kiro-cli login --help` / `kiro-cli chat --help` / `kiro-cli acp --help` / `kiro-cli settings list --all`（実機 3.13.0）

---

**最終更新**: 2026-12-30（kmux のメッセージの確認への相互参照を追記）／ 前回 2026-12-22  
**対象バージョン**: Kiro CLI v3.13.0（v3.11.0〜v3.13.0 とパッチ版 v3.11.1・v3.12.1。V3 が既定のハーネス）
