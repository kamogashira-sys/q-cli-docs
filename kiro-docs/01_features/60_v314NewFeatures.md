[ホーム](../README.md) > [機能詳細ガイド](README.md) > v3.14 新機能

---

# 60. v3.14 新機能 — kmux のレイアウトを Kiro に頼む・セッション間のメッセージの承認・Windows の kmux の条件・クリスマステーマ

## 概要

Kiro CLI の **v3.14.0**（2026-12-22）をまとめた文書です。V3 が既定のハーネスになった後の版です。公式の記述が V2 を対象にしている項目は、本文で「V2」と示します。

- **kmux のレイアウトを Kiro に頼む**: macOS と Linux で、レイアウトを言葉で頼める。同じ変更を `kiro-cli kmux` の `layout`・`show`・`tab new` などのコマンドでも行える
- **セッション間のメッセージの承認**: あるセッションが別のローカルセッションへメッセージを送る前に、Kiro が確認する
- **Windows の kmux の条件**: Kiro のホームが自分専用でないとき、kmux はオフになる（`KMUX off:`）
- **kmux の操作**: キーボードでのサイドバーへの移動、中クリック、別のエージェントでのタブ、セッション検索、背景のタブ
- **端末 UI**: 起動が速くなった（まれな言語の構文の色は出なくなった）。12 月は `christmas` テーマを選べる
- **ヘッドレス**: V3 の `--no-interactive` が各ターンのクレジットと経過時間を stderr に出す

> **出典**: 公式 Changelog [v3.14](https://kiro.dev/changelog/cli/3-14/) と、各節に示す公式ドキュメントへのリンクです。**公式ドキュメントのページ本文は、今回の反映では読んでいません**（リンク先は、公式 Changelog の「Learn more」が示すもの）。そのため、各節は公式 Changelog の記述に基づき、公式ドキュメントにしかない細部は書いていません。CLI 内蔵 changelog は参照していません。実機でも動作を確かめていません。

- **v3.14.0**: 39 項目（公式の主要節 1／Improvements 10／Fixes 28）

各項目の一覧は [変更履歴](../02_update/01_changelog.md) にあります。以下は、機能として説明が要るものです。v3.11.0〜v3.13.0 は [59. v3.11〜v3.13 新機能](59_v313NewFeatures.md) にあります。なお、公式には v3.10.1〜v3.10.3 のパッチ版もありますが、本サイトには未反映です（→ 変更履歴の冒頭の注記）。

## kmux — レイアウトを Kiro に頼む（v3.14.0）

macOS と Linux で、「API と web のセッションを横に並べて」のような言葉で、kmux のタブとペインの並べ方を Kiro に頼めます。Kiro はセッションを開く・動かす・隠す・入れ替えることと、タブの管理ができ、**頼んだときだけ**レイアウトを変えます。同じ変更をスクリプトで行うには、`layout`・`show`・`tab new` などの `kiro-cli kmux` コマンドを実行します（公式 [kmux](https://kiro.dev/docs/cli/kmux/#ask-kiro-to-arrange-tabs-and-panes)）。

公式 Changelog は、`layout`・`show`・`tab new` の引数と、そのほかのサブコマンドの一覧を書いていません。書き方は**未確認**です。kmux の基本は [59. v3.11〜v3.13 新機能](59_v313NewFeatures.md#kmux--複数のセッションを並べて動かすv3120v3121v3130) と [04. MultiSession](04_MultiSession.md) を参照してください。

### キーボードとマウス

| 操作 | 動作 | 出典 |
|------|------|------|
| `Ctrl+Q` → `e` | kmux のサイドバーへ移る | [キー一覧](https://kiro.dev/docs/cli/kmux/#key-reference) |
| いちばん左のペインで `Ctrl+Q` → `Left` | kmux のサイドバーへ移る | 同上 |
| `Ctrl+Q` → `Right` | サイドバーからペインへ戻る | 同上 |
| `Ctrl+Q` → `s` | 開いているセッションと保存したセッションをまとめて一覧に出す。すでにペインがあるセッションを選ぶと、そのペインへ移る | [セッションを探す](https://kiro.dev/docs/cli/kmux/#find-the-session-that-needs-you) |
| タブを中クリック | タブを閉じる | [タブとペイン](https://kiro.dev/docs/cli/kmux/#arrange-sessions-in-tabs-and-panes) |
| サイドバーのローカルセッションを中クリック | セッションを停止する | 同上 |
| タブの行の `+` を右クリック → New agent session... | 自分のエージェントの 1 つでタブを開始する（接続したフォルダが 1 つの kmux プロジェクト） | 同上 |

- **背景のタブ**: Kiro が開始したローカルセッションが入力を必要とし、ペインがないとき、kmux はそのセッションを背景のタブで開き、今のタブを画面に残す（公式 [kmux](https://kiro.dev/docs/cli/kmux/#find-the-session-that-needs-you)）

## セッション間のメッセージの承認と Windows の kmux（v3.14.0）

- **メッセージの承認**: あるセッションが別のローカルセッションへメッセージを送る前に、**権限ルールが許可していない限り**、Kiro が確認します。1 つのワークフローの実行の中のメッセージは、確認なしで通ります。Always allow を選ぶとルールを保存します（公式 [kmux](https://kiro.dev/docs/cli/kmux/#security-and-trust)）。v3.12.0 の kmux は、プロジェクトの中のセッションが既定で互いに読み、メッセージを送れると説明していました（[59. v3.11〜v3.13 新機能](59_v313NewFeatures.md#kmux--複数のセッションを並べて動かすv3120v3121v3130)）。v3.14.0 では、メッセージを送る前に確認が入ります
- **Windows の kmux**: Kiro のホームがユーザープロファイルの外にある、または他のユーザーが変更できる場合、kmux はオフになり、`KMUX off:` の通知を表示します。`KIRO_HOME` を、ユーザープロファイルの中のフォルダに向けます（公式 [kmux](https://kiro.dev/docs/cli/kmux/#security-and-trust)）

公式 Changelog は、確認を許可するルールの書き方を書いていません。書き方は**未確認**です。権限の全体は [17. Granular Tool Trust](17_GranularToolTrust.md) を参照してください。

## 端末 UI（v3.14.0）

- **起動の高速化**: 端末 UI の起動が速くなった。そのために、Pascal や AsciiDoc など、まれな言語のコードブロックと diff は、構文の色を表示しなくなった（公式 Changelog の Improvements）
- **クリスマステーマ**: 12 月に `/theme` で `christmas` テーマを選ぶと、赤と緑の見た目になる（公式 [Terminal UI テーマ](https://kiro.dev/docs/cli/terminal-ui/themes/#use-the-seasonal-christmas-theme)）。選べる期間は公式 Changelog の「in December」のとおりで、12 月以外の挙動は書かれていません
- **`Ctrl+C`**: テキストを選択した状態の `Ctrl+C` が、プロンプトを消したり返答を止めたりせず、選択したテキストをコピーする（公式 [Terminal UI](https://kiro.dev/docs/cli/terminal-ui/#agent-interaction)）
- **`/model`**: モデルのフォールバックがモデルの一覧にもうないとき、警告する。編集のページまたはフォールバックの選択を開いた直後に押したキーが、捨てられず、そのページに届く
- **`/mcp`**: サインインが、サーバーが接続した後またはサインインが終わった後に、「Starting OAuth」を画面に残さなくなった
- **`/config`**: 説明が折り返されるとき、ページのすべての行を、スクロールして表示できる
- **Spec のタスク**: タスクの ID と名前が、アクティビティトレイ・タスク画面・アラートで、端末のエスケープシーケンスを通さず、プレーンテキストで表示される
- **kmux の表示**: 同じタイトルの開いているセッションに、kmux のサイドバーと保存したセッションの一覧で、短い ID を表示する

端末 UI の全体は [18. Terminal UI](18_TerminalUI.md) を参照してください。

## ヘッドレスの実行とクライアント（v3.14.0）

- **クレジットと経過時間**: テキスト出力の V3 の `--no-interactive` の実行は、各ターンのクレジットと経過時間を stderr に表示する。stdout は変わらない（公式 [Headless](https://kiro.dev/docs/cli/headless/#credits-and-time-on-stderr)）
- **`KIRO_CLI_CLIENT_APPLICATION`**: この環境変数で自分のツールを識別させると、`kiro-cli chat` のリクエストがその名前を運ぶ（公式 Changelog の Fixes）
- **テレメトリとプロキシ**: `HTTP_PROXY` または `HTTPS_PROXY` が設定されているとき、テレメトリはそれを通して送られる（公式 Changelog の Fixes）
- **クラウドセッション**: ソースプロバイダーが接続されていないリポジトリで `kiro-cli chat --cloud --repo` を使うと、そのプロバイダーの名前と、接続する場所を示す（公式 [Cloud sessions](https://kiro.dev/docs/cloud-sessions/)）
- **Amazon Ergo**: Amazon Ergo の reasoning effort を設定できる（公式 [Reasoning effort](https://kiro.dev/docs/models/effort/)。Amazon Ergo の詳細は公式 Changelog に書かれていません）

## MCP・Hook・スキル・サブエージェント（v3.14.0）

- **Microsoft Entra ID の MCP サーバー**: `oauthScopes` だけでサインインできる。サインインが拒否されたときは、直すべき点を表示する（公式 [MCP configuration](https://kiro.dev/docs/mcp/configuration/#scopes)。→ [32. MCP OAuth Management](32_MCPOAuthManagement.md)）
- **再接続**: イベントストリームが閉じ続ける MCP サーバーに、Kiro が再接続を大量に送らなくなった
- **MCP App のビュー**: MCP サーバーがまだ起動中のときに開いたビューが、失敗せず、サーバーを待つ
- **サブエージェントの Hook**: 自分で書いたサブエージェントが、ツール呼び出しで、呼び出し元のエージェントの Hook ではなく、自分の Hook を実行する（公式 [Subagents](https://kiro.dev/docs/custom-agents/subagents/#what-sub-agents-inherit)。→ [22. Hooks](22_Hooks.md)）
- **スキル**: `~/.kiro/agents/` の下に置いたスキルが、`/agent` と `/agent swap` にエージェントとして出なくなった（→ [07. Skills](07_Skills.md)）

## サンドボックスと権限（v3.14.0）

- **Linux のネットワークのホストの規則**: サンドボックスがネットワークのホストの規則を適用できないとき（systemd のない WSL2 など）、「Internal error」と報告する代わりに、直し方を示す（公式 [Sandbox](https://kiro.dev/docs/sandbox/#errors-and-recovery)）
- **`/sandbox off`**: 最初の適用中に 2 回目の `/sandbox off` を入力しても、最初の適用中の状態を早く終えなくなった
- **kmux のサンドボックス**: プロジェクトのピッカーから開いた kmux のセッションが、サンドボックスの設定が一致しているとき、「Sandbox protection paused」で止まらなくなった
- **Approve for me**: すぐには判断できなかった操作について、確認を求める回数が減った（→ [17. Granular Tool Trust](17_GranularToolTrust.md)）
- **`/autonomous on`**: セッションの再開がエージェントの切り替えを中断したとき、通知を出して止まる

サンドボックスの全体は [50. v2.31 新機能](50_v231NewFeatures.md) を参照してください。

## 修正（プラットフォーム・安定性・V2）

- **Windows（`kiro-cli chat`）**: ほかのプログラムが、展開されたばかりのファイルを一時的に持っているとき、`Access is denied (os error 5)` で失敗しなくなった
- **Windows（貼り付け）**: ほかのアプリがクリップボードを使っている間も、`Ctrl+V` での画像の貼り付けが 1 回目で成功する
- **Linux（`kiro-cli acp`）**: セッションを終えるとき、終了したプロセスをまだ動いていると報告しなくなった（→ [13. ACP](13_ACP.md)）
- **Linux（`!` のシェルコマンド）**: チェックの途中でプロセスが終了した `!` のシェルコマンドが、後のシェルコマンドを止めなくなった
- **kmux**: システムが開けるファイルハンドルを使い切っても、kmux は開いたままになる
- **steering のメッセージ**: 通知に見える steering のメッセージが、ターンの終わりにプロンプトとして再送されなくなった
- **V2 のセッション**: 取り消されたまたは失敗した応答の直後に送ったメッセージに、独自の返信が付く（公式が V2 と明記している修正）

## 実機での確認

今回の反映では、実機（`kiro-cli` 3.14.0）を使っていません。本文の内容は、すべて公式 Changelog v3.14 の記述に基づきます。kmux のサブコマンドと引数、`christmas` テーマの表示、メッセージの承認の確認画面、各修正の動作は、**実機では未確認**です。

## 関連リンク

### 本サイト

- [59. v3.11〜v3.13 新機能](59_v313NewFeatures.md)
- [50. v2.31 新機能（`/sandbox`）](50_v231NewFeatures.md)
- [32. MCP OAuth Management](32_MCPOAuthManagement.md)
- [22. Hooks](22_Hooks.md)
- [18. Terminal UI](18_TerminalUI.md)
- [17. Granular Tool Trust](17_GranularToolTrust.md)
- [13. ACP](13_ACP.md)
- [07. Skills](07_Skills.md)
- [04. MultiSession](04_MultiSession.md)
- [09_v3/（Kiro CLI v3）](../09_v3/README.md)
- [設定リファレンス](../04_reference/01_settings.md)
- [CLI コマンドリファレンス](../04_reference/03_cli-commands.md)
- [スラッシュコマンドリファレンス](../04_reference/02_slash-commands.md)
- [変更履歴](../02_update/01_changelog.md)

### 公式情報源

- [Kiro CLI Changelog v3.14](https://kiro.dev/changelog/cli/3-14/)
- [kmux](https://kiro.dev/docs/cli/kmux/)
- [Headless](https://kiro.dev/docs/cli/headless/)
- [Terminal UI](https://kiro.dev/docs/cli/terminal-ui/)
- [Terminal UI テーマ](https://kiro.dev/docs/cli/terminal-ui/themes/)
- [MCP configuration](https://kiro.dev/docs/mcp/configuration/)
- [Subagents](https://kiro.dev/docs/custom-agents/subagents/)
- [Sandbox](https://kiro.dev/docs/sandbox/)
- [Cloud sessions](https://kiro.dev/docs/cloud-sessions/)
- [Reasoning effort](https://kiro.dev/docs/models/effort/)

---

**最終更新**: 2026-12-30  
**対象バージョン**: Kiro CLI v3.14.0（V3 が既定のハーネス）
