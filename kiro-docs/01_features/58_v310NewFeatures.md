[ホーム](../README.md) > [機能詳細ガイド](README.md) > v3.8.1〜v3.10 新機能

---

# 58. v3.8.1〜v3.10 新機能 — Kiro reviewer・バックグラウンドジョブ・Power の Hook・ライブターミナルカード・マウスの扱い

## 概要

Kiro CLI の **v3.8.1**（2026-12-01）から **v3.10.0**（2026-12-08）までの 3 つの系列（3.8.x・3.9・3.10）と、パッチ版 v3.8.2 をまとめた文書です。いずれも V3 が既定のハーネスになった後の版です。公式の記述が V2 を対象にしている項目は、本文で「V2 のエージェントハーネス」と示します。

- **v3.8.1**: Kiro reviewer (Preview) と `/review`、V2 の AWS 呼び出しの承認、tmux でのコピー
- **v3.8.2**: バグ修正と安定性の改善のパッチ
- **v3.9.0**: バックグラウンドジョブ、Power の Hook、`/model` のピッカーの再設計、ACP のワークスペースの信頼、サンドボックスでの Kiro のフォルダの保護
- **v3.10.0**: `!` のライブターミナルカード、マウスの扱い（`chat.mouseCapture`）、シェルの変数と権限ルール、MCP サーバーごとのサインイン、アップグレードしたエージェントのファイルパス規則

> **出典**: 公式 Changelog [v3.8.1](https://kiro.dev/changelog/cli/3-8-1/)（v3.8.2 は同じページの Patches 節）・[v3.9](https://kiro.dev/changelog/cli/3-9/)・[v3.10](https://kiro.dev/changelog/cli/3-10/)、紹介ページ [Introducing Kiro reviewer (Preview) in Kiro CLI](https://kiro.dev/changelog/cli/introducing-kiro-reviewer-preview-cli/)（表示日 2026-12-01）と、各節に示す公式ドキュメントです。v3.9.0 と v3.10.0 は CLI 内蔵 changelog（実機 3.10.0）とも突き合わせました。

- **v3.10.0**: 20 項目（公式の主要節 2／Improvements 8／Fixes 10）
- **v3.9.0**: 31 項目（公式の主要節 2／Improvements 9／Fixes 20）
- **v3.8.2**: 1 項目（公式の Patches 節）
- **v3.8.1**: 9 項目（公式の Improvements 2／Fixes 7）

各項目の一覧は [変更履歴](../02_update/01_changelog.md) にあります。以下は、機能として説明が要るものです。v3.8.0（`/memories` の同期など）は [57. v3.4〜v3.8 新機能](57_v34NewFeatures.md) にあります。

## Kiro reviewer (Preview) と `/review`（v3.8.1・v3.10.0）

pull request を開く前に、ブランチの変更を Kiro にレビューさせる機能です（公式 [Slash commands](https://kiro.dev/docs/reference/slash-commands/#review)、Page updated: December 8, 2026。公式の紹介ページ [Introducing Kiro reviewer (Preview) in Kiro CLI](https://kiro.dev/changelog/cli/introducing-kiro-reviewer-preview-cli/)、表示日 2026-12-01）。

- **使い始める**: `/settings` の Features で **Kiro reviewer (Preview)** をオンにし、Kiro CLI を再起動してから、git リポジトリで `/review` を実行する。この設定の名前は、Kiro CLI 3.9.0 より前は **Kiro Review (Preview)** だった（公式 Slash commands）
- **前提**: Kiro CLI 3.8.1 以降。有料の Kiro プランだけで使え、まだ使えない利用者もいる（公式 Slash commands）
- **流れ**: `/review` は、まず送る内容（リポジトリ、ベースブランチと比べたブランチ、含めるファイル）を示す。`S` で送ると、重大度と対象の行が付いた指摘が一覧になる。`/review` をもう一度実行すると前回のレビューを開き直し、`/review new [base branch]` で新しいレビューを始める
- **使えない場面**: `/review` はローカルのセッションの既定のエージェントで動き、クラウドセッション・プランモード・カスタムエージェントでは使えない
- **制限**: 紹介ページは、プレビューの間の制限（1 回のレビューは 50 ファイル・変更 8,000 行・diff 200 KB・コンテキスト 1 MB まで、1 人 1 日（UTC）10 回の新しいレビュー、1 回のレビューにつき 20 回の繰り返し）、モデルが Claude Sonnet 5.5 だけであること、中国リージョンで使えないこと、管理者が組織で無効にできないことを書いています
- **v3.10.0**: `/review` の間、リポジトリの git の設定が指定するファイル監視のプログラムとコミット署名の確認を Kiro が実行しない（公式 [v3.10](https://kiro.dev/changelog/cli/3-10/) の Improvements）

実機 3.10.0 の `kiro-cli settings list --all` には `chat.enableCodeReview`（説明「Kiro reviewer and /review on the KAS engine where the rollout reaches; off by default, set true to turn it on; takes effect the next time Kiro starts」）があります。このキーと画面の **Kiro reviewer (Preview)** の対応は、公式に記載がなく未確認です（→ [設定リファレンス](../04_reference/01_settings.md)、[スラッシュコマンドリファレンスの `/review`](../04_reference/02_slash-commands.md#review)）。

## バックグラウンドジョブ（v3.9.0）

V3 のセッションで、長いシェルコマンドと多くのサブエージェントがバックグラウンドジョブとして動き、その間も会話を続けられます（公式 [Terminal UI](https://kiro.dev/docs/cli/terminal-ui/#background-jobs)、Page updated: December 8, 2026）。

- Kiro は多くのサブエージェントをバックグラウンドで始める。spec の作業とコンテキストの収集は会話の中に残る
- プロンプトが空のときに `Ctrl+B` を押すと、実行中のシェルコマンドをバックグラウンドへ移す。`Ctrl+B` はサブエージェントを移さない
- シェルのジョブが動いていて、サブエージェントもワークフローも動いていないとき、`Ctrl+G` は Jobs monitor を開く。それ以外のときは、エージェントまたはワークフローのモニターを開く。Jobs monitor では `x` で選んだジョブを止め、`Ctrl+X` を 2 回押すと実行中のジョブをすべて止める
- **Auto background**（`chat.enableAutoBackground`、既定は有効）は、長いシェルコマンドを自動でバックグラウンドへ移す。無効にすると、`Ctrl+B` で移すまでフォアグラウンドに残る。この項目は、バックグラウンドジョブが使えて、接続したエージェントがこの設定を提供するときに `/settings features` に表示され、変更は新しいセッションに適用される（公式 [Chat settings](https://kiro.dev/docs/cli/chat/settings/)、Page updated: December 8, 2026）

サブエージェントの側の説明は [02. Subagents](02_Subagents.md)、画面の説明は [18. Terminal UI](18_TerminalUI.md) にあります。

## Power の Hook と manifest（v3.9.0）

V3 のセッションで、Agent Plugins 1.1 で作った Power が独自の Hook を持てるようになりました（公式 [Powers create](https://kiro.dev/docs/powers/create/)、Page updated: December 8, 2026）。

- Power の作成者は、Power のルートに `hooks.json` を置く。`plugin.json` の `$schema` は 1.1.0（`https://agent-plugins.org/schemas/1.1.0/plugin.schema.json`）にする。古い manifest の隣にある `hooks.json` を Kiro は拒否する
- Hook はセッションの開始時、プロンプトの送信時、ツールの実行時、エージェントの停止時にコマンドを実行する。手元のマシンでコマンドを実行するため、インストールする前に Power の Hook を確認する（公式 [v3.9](https://kiro.dev/changelog/cli/3-9/) の主要節）
- 不正な `hooks.json` があると、その Agent Plugin は Hook・スキル・MCP サーバーを含めて読み込まれない。不正な `mcp.json` は、ほかの構成要素の読み込みを止めない
- Agent Plugins 1.1 の `plugin.json` で、対応するフィールドに不正な値がある Power は読み込まれない
- Power の MCP サーバーの Kiro のオプションは、サーバーの `extensions["dev.kiro"]` オブジェクトに書く。`disabled` を設定すると、Kiro はそのサーバーを読み込まない

Power のハンドラーは、[Hook](22_Hooks.md) の終了コードの規則を使いません。公式 Powers create によれば、ハンドラーはイベントを 1 つの JSON オブジェクトとして標準入力で受け取り、イベントの出力スキーマに合う JSON オブジェクトを 1 つ出すか、何も出しません。それ以外の結果（0 以外の終了コードを含む）は失敗として扱われ、Kiro はハンドラーが何も言わなかったものとして続けます。Power の管理は [44. v2.25 新機能](44_v225NewFeatures.md) にあります。

## `!` のライブターミナルカードとマウスの扱い（v3.8.1・v3.9.0・v3.10.0）

### `!` コマンド

- **v3.9.0**: `!vim` のような全画面の `!` コマンドの中で、`Ctrl+Z` が Kiro CLI ではなくそのコマンドだけを一時停止・再開する。`!less` や `!top` での `Ctrl+C` は、そのプログラムだけに届く（公式 [Terminal UI](https://kiro.dev/docs/cli/terminal-ui/#shell-escape)、Page updated: December 8, 2026）
- **v3.10.0**: macOS と Linux の fullscreen で、`!` コマンドがライブのターミナルカードで動く。進捗バーはその場で更新され、`git log` の pager・`man`・`watch` のような全画面のプログラムは端末全体に開き、終了するとカードに戻る。カードの実行中はプログラムがキーを受け取り、`Ctrl+\` でキーボードをチャットへ移し、もう一度押すとプログラムに戻す。`Ctrl+C` は、キーボードがどちらにあってもコマンドを取り消す。コマンドが終わると、最後の 1,000 行が会話に残る。カードには `PATH` 上の Perl が要り、Perl がないとき・Windows・fullscreen の外では、行単位の出力のままになる（公式 [Terminal UI](https://kiro.dev/docs/cli/terminal-ui/#live-terminal-card)）

### マウス

- **v3.8.1**: tmux 3.2 以降の中でのコピーが、tmux の `set-clipboard` の設定によらず端末のクリップボードに届く。ドラッグコピーの後の通知が、テキストのコピー先、または tmux や Terminal.app でコピーに失敗したときの直し方を示す。SSH 越しの tmux の中で入力が遅れなくなった（公式 [v3.8.1](https://kiro.dev/changelog/cli/3-8-1/) の Fixes）
- **v3.9.0**: GNU screen の中で、マウスのスクロール・クリック・ドラッグ選択が動く。tmux の中ではない screen のウィンドウで Kiro CLI を直接動かしているとき、ドラッグコピーがクリップボードに届く（公式 [Fullscreen](https://kiro.dev/docs/cli/fullscreen/)、Page updated: December 8, 2026）
- **v3.10.0**: `chat.mouseCapture` を `off` にすると、新しいセッションでは Kiro のどの画面でもマウスを取らず、クリック・ドラッグ・マウスホイールを端末または tmux が扱う。キーボードのショートカット（`PageUp`・`PageDown` など）は会話をスクロールするが、Kiro のドラッグ・ダブルクリック・トリプルクリックのコピーには Mouse がオンである必要がある。fullscreen で Kiro がマウスを持つときは、ダブルクリックでポインタの下の単語・ファイルパス・URL を、トリプルクリックで行全体をコピーする。1 回の起動だけ選ぶには、環境変数 `KIRO_MOUSE_CAPTURE` を `off` または `on` にして起動する。この環境変数を設定している間は環境変数が優先し、`/settings` → **Display** → **Full Screen** の **Mouse** 行は読み取り専用になる（公式 [Fullscreen](https://kiro.dev/docs/cli/fullscreen/#mouse-selection)、Page updated: December 8, 2026。公式 [Settings](https://kiro.dev/docs/reference/settings/)、Page updated: December 8, 2026）。tmux の中では、fullscreen の通知が、端末でテキストを選ぶ方法を示す（公式 [v3.10](https://kiro.dev/changelog/cli/3-10/) の主要節）

```bash
kiro-cli settings chat.mouseCapture off
```

同じ **Full Screen** の画面にある Copy on select（`chat.fullscreenCopyOnSelect`、→ [18. Terminal UI](18_TerminalUI.md)）と Mouse の関係は、公式に記載がありません。

## 権限とサンドボックス（v3.9.0・v3.10.0）

- **シェルの変数（v3.10.0）**: 変数を設定する文も、行のどこにあっても 1 つのサブコマンドとして扱われる。bash では `export`・`declare`・`typeset`・`readonly`・`local`・`A=1` のような代入・`for` と `select` のループの見出し、PowerShell では `$env:X = "1"` や `$x = 1` のような代入と `foreach` のループの見出しが対象になる。既定のルールはこれらの文を許可しないため、`export A=1; ls` のような行は承認を求める。`FOO=1 cmd` のような前置きは、そのコマンドの一部として以前と同じく照合される（公式 [Permissions](https://kiro.dev/docs/permissions/#shell-command-parsing)、Page updated: December 9, 2026）
- **PowerShell の引用符（v3.10.0）**: bash の書き方（`\"`）で引用符をエスケープした PowerShell のコマンドは、`allow` ルールに一致しても Kiro が拒否し、エージェントに書き直しを求める（公式 Permissions）
- **Kiro のフォルダの保護（v3.9.0）**: ファイルツールがそこへ書き込む前に Kiro が確認する場合、サンドボックスのコマンドは、ワークスペースと Kiro のホームの `.kiro/agents`・`.kiro/hooks`・`.kiro/workflows`・`.kiro/powers` に書き込めない。確認なしの書き込みを許可していればフォルダは書き込めるままで、Kiro のホームの `powers/data/` は常に書き込める（公式 [Sandbox](https://kiro.dev/docs/sandbox/)、Page updated: December 9, 2026）
- **シンボリックリンク経由の読み取り（v3.9.0・v3.10.0）**: v3.9.0 以降の Linux で、サンドボックス化した stdio の MCP サーバーは、read deny のルールが対象とするファイルを、シンボリックリンクのパスをたどって読めない。v3.10.0 以降の macOS と Linux で `fsMode` が `block` のときは、ルールのワイルドカードの位置にパスのシンボリックリンクがある場合（例: `/home/*/project/secret.txt`）も同じになる。このようなルールはサーバーの起動フォルダを読み取り専用で開かずに隠すため、そのフォルダからコードを読むサーバーは起動しない（公式 Sandbox）。`fsMode` は [57. v3.4〜v3.8 新機能](57_v34NewFeatures.md#サンドボックスv370) を、`/sandbox` の全体は [50. v2.31 新機能](50_v231NewFeatures.md) を参照してください

## MCP のサインイン（v3.9.0・v3.10.0）

- **`oauth.issuer`（v3.9.0）**: `mcp.json` のサーバーの `oauth.issuer` に認可サーバーの issuer URL（HTTPS、またはループバックのホストの HTTP）を設定すると、ブラウザでのサインイン（`oauth.mode` が `auto` のときのブラウザへの切り替えを含む）はこのサーバーだけを通り、保存したクライアントシークレットもこのサーバーにだけ送る。組織のサインインはこの設定を使わない（公式 [MCP configuration](https://kiro.dev/docs/mcp/configuration/)、Page updated: December 9, 2026）
- **サーバーごとのサインイン（v3.10.0）**: Kiro CLI の V3 のセッションで、サーバーの宣言（サーバーの名前と宣言した場所）ごとに OAuth のサインインを持ち、同じ URL の別のサーバーがそのサインインを使う・置き換える・削除することはない。更新後、`~/.kiro/settings/mcp.json` とホームフォルダのエージェントで宣言したサーバーはサインインしたままで、ワークスペースの `.kiro/settings/mcp.json`・ワークスペースのエージェント・Power で宣言したサーバーはもう一度サインインを求める。サーバーの名前を変えたときもサインインし直す（公式 MCP configuration）

詳細は [32. MCP OAuth Management](32_MCPOAuthManagement.md) にあります。

## ACP のワークスペースの信頼（v3.9.0）

ACP クライアントが、ワークスペースを信頼するかを Kiro に伝えられるようになりました（公式 [ACP](https://kiro.dev/docs/cli/acp/#choose-workspace-trust)、Page updated: December 8, 2026）。

```bash
kiro-cli acp --agent-engine=v3 --workspace-trust=untrusted
```

- `--workspace-trust=trusted` または `--workspace-trust=untrusted` を `kiro-cli acp --agent-engine=v3` の起動に付ける。フラグがなければ信頼する扱いになる。このフラグは `--agent-engine=v3` のときだけ働く
- 信頼しないワークスペースでは、グローバルのものを含めて Hook を実行せず、ワークスペースのエージェントと MCP サーバーを読み込まず、Hook を含む Agent Plugin も読み込まない

実機 3.10.0 の `kiro-cli acp --help` にも `--workspace-trust <TRUST>`（説明「Whether the ACP client trusts the workspace: "trusted" or "untrusted". … without the flag the workspace is trusted, as before (v3 engine only)」）があります。ACP の全体は [13. ACP](13_ACP.md)、ワークスペースの信頼確認は [52. v2.33 新機能](52_v233NewFeatures.md) にあります。

## V2 から upgrade したエージェントと V2 の AWS 呼び出し（v3.8.1・v3.10.0）

- **ファイルパス規則（v3.10.0）**: アップグレードしたファイルの規則が、V2 と同じく作業ディレクトリからの相対で照合する。相対のパターンは `./` の下に書かれ、`src/**` は `./src/**` に、`.env` は `./.env` と `./.env/**` になる。変数（`$TMPDIR/**` など）や作業ディレクトリ・ホームより上を指す `..` を含む deny は V3 で同じ位置に置けず、すべてのフォルダで残りのパターンに一致する形で書かれる。変数や `..` の後がワイルドカードだけだと deny がすべてのパスを覆い、エージェントからファイルの読み取りまたは書き込みのツールが外れる（`hidden-tool` の警告）。直し方は、`/upgrade-agent diagnostics` で `hidden-tool` の警告があるエージェントを探し、その `deniedPaths` の変数または `..` を絶対パスに置き換え、`/upgrade-agent` を実行して規則を作り直す（公式 [Upgrade agent configs](https://kiro.dev/docs/cli/v3/upgrade-agent/#file-path-rules)、Page updated: December 8, 2026）。詳細は [34. /upgrade-agent](34_v214UpgradeAgent.md) にあります
- **V2 の `use_aws`（v3.8.1・v3.10.0）**: V2 のエージェントハーネスで、`autoAllowReadonly` がオンでも、v3.8.1 以降は応答をローカルのファイルに書く操作（`s3api get-object` など）と `s3 presign` は読み取り専用の一覧に入らず、位置引数・AWS CLI のグローバルオプション名の引数・`=` を含む引数名・`file://` または `fileb://` で始まる値を持つ読み取り専用の呼び出しは承認を求める。v3.10.0 以降は、`--endpoint-url`・`--ca-bundle`・`--no-verify-ssl`（`--endp` のような短縮形を含む）を渡す呼び出しを拒否する（公式 [Built-in tools](https://kiro.dev/docs/reference/built-in-tools/#execute-aws-commands-cli-2x-legacy)、Page updated: December 8, 2026。→ [組み込みツールリファレンス](../04_reference/04_built-in-tools.md)）

## Spec mode・`/model`・compaction の Hook（v3.9.0）

- **Spec mode**: spec 文書ごとに別のサブエージェントを起動しなくなり、タスクのツールはワークスペースの中の `tasks.md` だけを扱う（公式 [v3.9](https://kiro.dev/changelog/cli/3-9/) の Improvements）。→ [09_v3/ Spec 駆動開発](../09_v3/01_spec-driven-development.md)
- **`/model`**: ピッカーで、左右の矢印キーで検索・並べ替え・編集を切り替える。`/model edit` は表示するモデルと隠すモデルを分けて示し、**Auto** と使用中のモデルは常に表示する。隠したモデルも `/model <model-id>`・`--model`・エージェントの設定・フォールバックの設定で使える（公式 [Slash commands](https://kiro.dev/docs/reference/slash-commands/#model)、Page updated: December 8, 2026）
- **compaction の Hook**: `PreCompact`・`PostCompact` Hook の `matcher` が、compaction の理由（`manual`・`auto`・`overflow`・`model_handoff`）を正規表現で選ぶ。`matcher` がないか `*` なら、すべての理由で動く。3.9.0 より前は Kiro がこの `matcher` を無視していたため、以前に設定した値が compaction を絞り込むようになる。すべての compaction で動かすには、`matcher` を削除するか `*` にする。手動の `/compact` で始まった Hook は、設定した `timeout` を使う（公式 [Hook types](https://kiro.dev/docs/hooks/types/#pre-compaction)、Page updated: December 8, 2026）。→ [22. Hooks](22_Hooks.md)

## 実機での確認（kiro-cli 3.10.0・Linux）

- `kiro-cli acp --help` に `--workspace-trust <TRUST>`（`trusted`・`untrusted`。v3 engine only）がある
- `kiro-cli settings list --all` に `chat.mouseCapture`（「Whether the TUI captures the mouse on every screen: on or off」、string、既定 `on`）と `chat.enableAutoBackground`（boolean）が表示される（→ [設定リファレンス](../04_reference/01_settings.md)）
- 次は実機で動作を確かめていないため**実機では未確認**: `/review`、バックグラウンドジョブ、Power の Hook、ライブターミナルカード、`chat.mouseCapture` の効果、`--workspace-trust` の効果、サーバーごとの MCP のサインイン、アップグレードしたエージェントのファイルパス規則

## 関連リンク

### 本サイト

- [57. v3.4〜v3.8 新機能](57_v34NewFeatures.md)
- [55. v3.0 新機能](55_v30NewFeatures.md)
- [52. v2.33 新機能（ワークスペースの信頼確認）](52_v233NewFeatures.md)
- [50. v2.31 新機能（`/sandbox`）](50_v231NewFeatures.md)
- [44. v2.25 新機能（Powers）](44_v225NewFeatures.md)
- [34. /upgrade-agent](34_v214UpgradeAgent.md)
- [32. MCP OAuth Management](32_MCPOAuthManagement.md)
- [22. Hooks](22_Hooks.md)
- [18. Terminal UI](18_TerminalUI.md)
- [13. ACP](13_ACP.md)
- [02. Subagents](02_Subagents.md)
- [09_v3/（Kiro CLI v3）](../09_v3/README.md)
- [設定リファレンス](../04_reference/01_settings.md)
- [CLI コマンドリファレンス](../04_reference/03_cli-commands.md)
- [スラッシュコマンドリファレンス](../04_reference/02_slash-commands.md)
- [組み込みツールリファレンス](../04_reference/04_built-in-tools.md)
- [変更履歴](../02_update/01_changelog.md)

### 公式情報源

- [Kiro CLI Changelog v3.10](https://kiro.dev/changelog/cli/3-10/)
- [Kiro CLI Changelog v3.9](https://kiro.dev/changelog/cli/3-9/)
- [Kiro CLI Changelog v3.8.1](https://kiro.dev/changelog/cli/3-8-1/)
- [Introducing Kiro reviewer (Preview) in Kiro CLI](https://kiro.dev/changelog/cli/introducing-kiro-reviewer-preview-cli/)
- [Slash commands](https://kiro.dev/docs/reference/slash-commands/)
- [Settings リファレンス](https://kiro.dev/docs/reference/settings/)
- [Built-in tools](https://kiro.dev/docs/reference/built-in-tools/)
- [Terminal UI](https://kiro.dev/docs/cli/terminal-ui/)
- [Fullscreen](https://kiro.dev/docs/cli/fullscreen/)
- [Chat settings](https://kiro.dev/docs/cli/chat/settings/)
- [Powers create](https://kiro.dev/docs/powers/create/)
- [Permissions](https://kiro.dev/docs/permissions/)
- [Sandbox](https://kiro.dev/docs/sandbox/)
- [MCP configuration](https://kiro.dev/docs/mcp/configuration/)
- [ACP](https://kiro.dev/docs/cli/acp/)
- [Upgrade agent configs](https://kiro.dev/docs/cli/v3/upgrade-agent/)
- [Hook types](https://kiro.dev/docs/hooks/types/)
- `kiro-cli version --changelog=all` / `kiro-cli settings list --all` / `kiro-cli acp --help`（実機 3.10.0）

---

**最終更新**: 2026-12-10  
**対象バージョン**: Kiro CLI v3.10.0（v3.8.1〜v3.10.0 とパッチ版 v3.8.2。V3 が既定のハーネス）
