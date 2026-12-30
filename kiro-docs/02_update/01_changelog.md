# Kiro CLI 変更履歴（Changelog）

このページでは、Kiro CLI（旧Amazon Q Developer CLI）の主要なバージョンアップデートと変更内容を記録しています。

## 📋 目次

- [最新バージョン](#最新バージョン)
- [バージョン履歴](#バージョン履歴)
- [変更カテゴリについて](#変更カテゴリについて)
- [移行情報](#移行情報)

---

## 最新バージョン

> **注記**: 本ページは **v3.14.0**（2026-12-22）まで反映しています（v3.10.1〜v3.10.3 は未反映。下記の一次情報の注記を参照）。**v3.0.0**（2026-11-03）で **V3 が対話型セッションの既定のエージェントハーネス**になり、Classic インターフェース・デスクトップアプリ・インラインのオートコンプリートが廃止されました（→ [09_v3/](../09_v3/README.md)、[55. v3.0 新機能](../01_features/55_v30NewFeatures.md)）。それ以前の **v2.8.0**（2026-06-17）から、V3 は `--v3` で先行公開（Early Access）されていました。最新版は[公式 Changelog](https://kiro.dev/changelog/cli/) を参照してください。
>
> **本節の掲載範囲**: 目安として直近 3〜4 系列を掲載し、それより古いものは新しいバージョンの追加時に[バージョン履歴](#バージョン履歴)へ移動します。今回は v3.14.0 の 1 バージョンを追加し、本節には v3.14.0・v3.13.0・v3.12.1・v3.12.0・v3.11.1・v3.11.0（3.11〜3.14 の 4 系列）を掲載し、v3.10.0 はバージョン履歴の先頭に移動しました。
>
> **一次情報について**:
>
> - v2.28.0〜v3.14.0 は公式 Changelog ページを一次情報としています。v3.14.0 の反映では、公式の系列ページ（`https://kiro.dev/changelog/cli/3-14/`）の本文だけを使い、CLI 内蔵 changelog は参照していません。v3.11.0〜v3.13.0 の反映では、公式の系列ページ（`https://kiro.dev/changelog/cli/3-11/`・`3-12/`・`3-13/`）と専用ページ（`3-11-1/`）の本文だけを使い、CLI 内蔵 changelog（`kiro-cli version --changelog=all`）は利用できない前提で参照していません。
> - パッチ版の多くは、系列ページの Patches 節にだけ掲載されています（v2.29.1・v2.34.1・v2.34.2・v2.35.1・v2.35.2・v2.37.1・v3.6.1・v3.6.2・v3.7.1・v3.12.1）。v3.8.2 は、v3.8.1 の専用ページ（`https://kiro.dev/changelog/cli/3-8-1/`）の Patches 節に掲載されています。v3.6.1・v3.6.2・v3.7.1 の専用ページ（`https://kiro.dev/changelog/cli/3-6-1/`・`3-6-2/`・`3-7-1/`）は 404 で存在しません。
> - v2.31.1・v2.33.1・v3.2.1・v3.8.1・v3.11.1 は専用ページ（`https://kiro.dev/changelog/cli/2-31-1/`・`https://kiro.dev/changelog/cli/2-33-1/`・`https://kiro.dev/changelog/cli/3-2-1/`・`https://kiro.dev/changelog/cli/3-8-1/`・`https://kiro.dev/changelog/cli/3-11-1/`）を持ちます（v3.11.1 は v3.11 の Patches 節にも掲載）。
> - **v3.8.0 は、番号でない名前の公式ページ（`https://kiro.dev/changelog/cli/memory-sync-in-kiro-cli/`、Memory Across Devices）に掲載されています**（系列ページ `https://kiro.dev/changelog/cli/3-8/` は 404）。2026-12-01 の反映では公式未掲載として CLI 内蔵 changelog のみを出典にしていましたが、この公式ページに差し替えました（内蔵との差は同節に注記）。
> - **v3.10.1（2026-12-09）・v3.10.2（2026-12-10）・v3.10.3（2026-12-14）は未反映です。** 公式の sitemap と Atom フィードに専用ページ（`https://kiro.dev/changelog/cli/3-10-1/`・`3-10-2/`・`3-10-3/`）があり、v3.10 の系列ページの Patches 節にも掲載されていますが、今回の反映対象（v3.11.0〜v3.13.0）に含まれず、本文を取得していないため、項目を書いていません。次回の反映で、公式の本文を全文で数えて追加します。
- 実機 3.10.0 の CLI 内蔵 changelog（`kiro-cli version --changelog=all`）は 3.9.0 と 3.10.0 の 2 件のみ保持し、どちらも公式と内容が対応します（件数と分類は異なり、差は各節に注記）。
> - v3.0.0〜v3.8.2 と v2.35.0〜v2.36.0 などは、実機が内蔵 changelog を保持しないため、公式のみを出典としています（v3.7.1 と v3.8.0 は、前回の反映時に実機 3.8.0 の内蔵 changelog も参照）。
> - **v2.19.2 と v2.20.2 は、以前の反映で追加した、漏れていた版です。** v2.33.0 と v2.27.1 は、以前は公式未掲載で CLI 内蔵 changelog のみを出典としていましたが、現在は公式 Changelog に掲載されているため、公式を出典としています（件数差は各節に注記）。

### v3.14.0 CLI（2026-12-22）

**主要な変更**: kmux のタブとペインを、Kiro に頼むか `kiro-cli kmux` のコマンドで並べ替えられるようになった。Kiro は、あるセッションが別のローカルセッションへメッセージを送る前に確認する。Windows の kmux は、Kiro のホームが自分専用のときだけ動く。kmux のマウスとキーボードの操作、端末 UI の起動の高速化、12 月のクリスマステーマ、ヘッドレスでのクレジットと経過時間の表示と、MCP・サンドボックス・`/model`・kmux・Windows などの修正を含む。

**機能追加（1件）**:
- 🪟 **kmux のタブとペインを Kiro に頼んで並べ替える**: macOS と Linux で、「API と web のセッションを横に並べて」のような言葉で、kmux のレイアウトを Kiro に頼める。Kiro はセッションを開く・動かす・隠す・入れ替えることと、タブの管理ができ、頼んだときだけレイアウトを変える。同じ変更をスクリプトで行うには、`layout`・`show`・`tab new` などの `kiro-cli kmux` コマンドを実行する。詳細: [公式 kmux](https://kiro.dev/docs/cli/kmux/#ask-kiro-to-arrange-tabs-and-panes)

**改善（10件）**:
- 🔒 **セッション間のメッセージを承認する**: あるセッションが別のローカルセッションへメッセージを送る前に、権限ルールが許可していない限り、Kiro が確認する。1 つのワークフローの実行の中のメッセージは、確認なしで通る。Always allow を選ぶとルールを保存する。詳細: [公式 kmux](https://kiro.dev/docs/cli/kmux/#security-and-trust)
- 🔐 **Windows で kmux を使うには Kiro のホームを自分専用にする**: Kiro のホームがユーザープロファイルの外にある、または他のユーザーが変更できる場合、kmux はオフになり、`KMUX off:` の通知を表示する。`KIRO_HOME` を、ユーザープロファイルの中のフォルダに向ける。詳細: [公式 kmux](https://kiro.dev/docs/cli/kmux/#security-and-trust)
- ⚡ **端末 UI の起動が速くなった**: 端末 UI の起動が速くなった。そのために、Pascal や AsciiDoc など、まれな言語のコードブロックと diff は、構文の色を表示しなくなった。
- ⌨ **キーボードで kmux のサイドバーへ移る**: `Ctrl+Q` の次に `e` を押す。または、いちばん左のペインから `Ctrl+Q` の次に `Left` を押す。ペインへ戻るには、`Ctrl+Q` の次に `Right` を押す。詳細: [公式 kmux のキー一覧](https://kiro.dev/docs/cli/kmux/#key-reference)
- 🖱 **kmux で中クリック**: タブを中クリックすると閉じ、サイドバーのローカルセッションを中クリックすると停止する。詳細: [公式 kmux](https://kiro.dev/docs/cli/kmux/#arrange-sessions-in-tabs-and-panes)
- ➕ **別のエージェントでタブを開く**: 接続したフォルダが 1 つの kmux プロジェクトで、タブの行の `+` を右クリックして New agent session... を選ぶと、自分のエージェントの 1 つでタブを開始する。詳細: [公式 kmux](https://kiro.dev/docs/cli/kmux/#arrange-sessions-in-tabs-and-panes)
- 🔍 **開いているセッションと保存したセッションをまとめて検索する**: `Ctrl+Q` の次に `s` が、開いているセッションも一覧に出す。すでにペインがあるセッションを選ぶと、そのペインへ移る。詳細: [公式 kmux](https://kiro.dev/docs/cli/kmux/#find-the-session-that-needs-you)
- 📋 **入力が要るセッションを背景のタブで開く**: Kiro が開始したローカルセッションが入力を必要とし、ペインがないとき、kmux はそのセッションを背景のタブで開き、今のタブを画面に残す。詳細: [公式 kmux](https://kiro.dev/docs/cli/kmux/#find-the-session-that-needs-you)
- 💡 **ヘッドレスの実行にクレジットと経過時間を表示する**: テキスト出力の V3 の `--no-interactive` の実行は、各ターンのクレジットと経過時間を stderr に表示する。stdout は変わらない。詳細: [公式 Headless](https://kiro.dev/docs/cli/headless/#credits-and-time-on-stderr)
- 🎨 **12 月のクリスマステーマ**: 12 月に `/theme` で `christmas` テーマを選ぶと、赤と緑の見た目になる。詳細: [公式 Terminal UI テーマ](https://kiro.dev/docs/cli/terminal-ui/themes/#use-the-seasonal-christmas-theme)

**バグ修正（28件）**:
- テキストを選択した状態の `Ctrl+C` が、プロンプトを消したり返答を止めたりせず、選択したテキストをコピーする。詳細: [公式 Terminal UI](https://kiro.dev/docs/cli/terminal-ui/#agent-interaction)
- Approve for me が、すぐには判断できなかった操作について、確認を求める回数が減った
- Microsoft Entra ID の背後の MCP サーバーが、`oauthScopes` だけでサインインできる。サインインが拒否されたときは、直すべき点を表示する。詳細: [公式 MCP configuration](https://kiro.dev/docs/mcp/configuration/#scopes)
- イベントストリームが閉じ続ける MCP サーバーに、Kiro が再接続を大量に送らなくなった
- 自分で書いたサブエージェントが、ツール呼び出しで、呼び出し元のエージェントの Hook ではなく、自分の Hook を実行する。詳細: [公式 Subagents](https://kiro.dev/docs/custom-agents/subagents/#what-sub-agents-inherit)
- Linux で、サンドボックスがネットワークのホストの規則を適用できないとき（systemd のない WSL2 など）、「Internal error」と報告する代わりに、直し方を示す。詳細: [公式 Sandbox](https://kiro.dev/docs/sandbox/#errors-and-recovery)
- Windows で、ほかのプログラムが、展開されたばかりのファイルを一時的に持っているとき、`kiro-cli chat` が `Access is denied (os error 5)` で失敗しなくなった
- Windows で、ほかのアプリがクリップボードを使っている間も、`Ctrl+V` での画像の貼り付けが 1 回目で成功する
- ソースプロバイダーが接続されていないリポジトリで `kiro-cli chat --cloud --repo` を使うと、そのプロバイダーの名前と、接続する場所を示す。詳細: [公式 Cloud sessions](https://kiro.dev/docs/cloud-sessions/)
- Amazon Ergo の reasoning effort を設定できる。詳細: [公式 Reasoning effort](https://kiro.dev/docs/models/effort/)
- `HTTP_PROXY` または `HTTPS_PROXY` が設定されているとき、テレメトリはそれを通して送られる
- `KIRO_CLI_CLIENT_APPLICATION` を設定して自分のツールを識別させると、`kiro-cli chat` のリクエストがその名前を運ぶ
- `~/.kiro/agents/` の下に置いたスキルが、`/agent` と `/agent swap` にエージェントとして出なくなった
- MCP サーバーがまだ起動中のときに開いた MCP App のビューが、失敗せず、サーバーを待つ
- `/model` が、モデルのフォールバックがモデルの一覧にもうないとき、警告する
- `/model` で、編集のページまたはフォールバックの選択を開いた直後に押したキーが、捨てられず、そのページに届く
- `/mcp` のサインインが、サーバーが接続した後またはサインインが終わった後に、「Starting OAuth」を画面に残さなくなった
- Spec のタスクの ID と名前が、アクティビティトレイ・タスク画面・アラートで、端末のエスケープシーケンスを通さず、プレーンテキストで表示される
- プロジェクトのピッカーから開いた kmux のセッションが、サンドボックスの設定が一致しているとき、「Sandbox protection paused」で止まらなくなった
- システムが開けるファイルハンドルを使い切っても、kmux は開いたままになる
- 同じタイトルの開いているセッションに、kmux のサイドバーと保存したセッションの一覧で、短い ID を表示する
- Linux で、`kiro-cli acp` のセッションを終えるとき、終了したプロセスをまだ動いていると報告しなくなった
- Linux で、チェックの途中でプロセスが終了した `!` のシェルコマンドが、後のシェルコマンドを止めなくなった
- 説明が折り返されるとき、`/config` のページのすべての行を、スクロールして表示できる
- 最初の `/sandbox off` の適用中に 2 回目の `/sandbox off` を入力しても、最初の適用中の状態を早く終えなくなった
- セッションの再開がエージェントの切り替えを中断したとき、`/autonomous on` が通知を出して止まる
- 通知に見える steering のメッセージが、ターンの終わりにプロンプトとして再送されなくなった
- V2 のセッションで、取り消されたまたは失敗した応答の直後に送ったメッセージに、独自の返信が付く

**📖 詳細解説**: [60. v3.14 新機能](../01_features/60_v314NewFeatures.md)

**出典**: [公式 Changelog v3.14](https://kiro.dev/changelog/cli/3-14/)

**注記**: 公式は 39 項目（主要節 1／Improvements 10／Fixes 28）です。この版は、公式のみを出典としています（CLI 内蔵 changelog は利用できない前提で参照していません）。公式の Changelog は、`KMUX off:` の通知が出る条件の詳細と、kmux のキー一覧の全体を書いていません。本文で V2 または V3 と明記していない修正が V2 専用か両対応かは changelog に記載がなく**未確認**です。

---

### v3.13.0 CLI（2026-12-18）

**主要な変更**: Approve for me が、フラグ付きの操作をブロックした後に確認へ切り替えるまでの回数を選べるようになり、fullscreen が SSH と tmux でほとんど変わった部分だけを再描画するようになった。Kiro からのお知らせのチャット表示、Microsoft Entra ID 向けの MCP サインインの設定、macOS と Windows のサンドボックスの強化と、サンドボックス・MCP・ACP・V2 のセッションの修正を含む。

**機能追加（2件）**:
- ✅ **Approve for me が確認する条件を選ぶ**: Approve for me が、フラグ付きの操作について、3 回ではなく 1 回続けてブロックした後に確認を求めるようになり、危険な実行に早く気づける。確認を求めるまでに許すブロックの回数を変えること、すべてのブロックで確認を求めることもできる。変更は、次に Kiro CLI を起動したときに適用される。詳細: [公式 Permissions](https://kiro.dev/docs/permissions/)
- 🖥 **SSH と tmux で fullscreen の遅れを減らす**: fullscreen のターミナル UI が、行全体ではなく、変わった部分だけを再描画することが多くなった。SSH 接続と tmux のセッションに流れる出力が大きく減り、Kiro が返答をストリーミングしている間も、リモートや多重化したセッションが追いつく。tmux の中では、Kiro の再描画中にカーソルが画面を飛び回らなくなった。詳細: [公式 Fullscreen](https://kiro.dev/docs/cli/fullscreen/)

**改善（3件）**:
- 📢 **チャットに Kiro からのお知らせを表示する**: アカウントに影響するサービスについての Kiro からのお知らせが、チャットに表示される。
- 🔐 **Microsoft Entra ID の背後の MCP サーバーへのサインイン**: Entra ID のサインインが失敗するとき、MCP サーバーに `oauth.resource` を設定する。詳細: [公式 MCP configuration](https://kiro.dev/docs/mcp/configuration/#oauth-properties)
- 💡 **ようこそ画面のヒントを隠す**: `welcome.tips` で、ようこそ画面の「Did you know?」のヒントをオフにする。詳細: [公式 Terminal UI テーマ](https://kiro.dev/docs/cli/terminal-ui/themes/#theme-file-reference)（公式の「Learn more」の移動先は、テーマファイルのリファレンスの節）

**バグ修正（15件）**:
- Windows で、ネットワークへのアクセスをブロックまたは制限したサンドボックスのコマンドが、コンピューター上のほかのサービスへ届かなくなった。管理者として `/sandbox setup` を再実行し、ほかの Kiro クライアントも更新する。詳細: [公式 Sandbox](https://kiro.dev/docs/sandbox/)
- macOS で、ワークスペースがホームフォルダのとき、サンドボックスのコマンドが、ホームフォルダのドットファイルと LaunchAgents に書き込めなくなった。詳細: [公式 Sandbox](https://kiro.dev/docs/sandbox/)
- 2 つの MCP サーバーのツールに一致するエージェントの `tools` エントリが、どちらのツールも提供しなくなる
- `kiro-cli acp --workspace-trust=untrusted` が、自分で開いていないクラウドセッションへのリクエストを拒否する
- 多くのツール呼び出しが同時に動くとき、Approve for me がすぐには確認を求めなくなった
- 期限切れのサインインに 403 のスコープエラーで答える MCP サーバーが、失敗せずにサインインを更新する
- 無効なイメージ参照を持つ OCI の MCP サーバーが、起動されず、未解決として一覧に出る
- 長く続くスペースまたはタブを含むメモリを保存しても、Kiro が固まらなくなった
- サンドボックスをオフにするとき、サンドボックスの中で動いたことがない MCP サーバーの再起動を待たなくなった
- `web_fetch` が、ページの抽出に失敗したとき、エラーの文面をページとして返さず、エラーとして報告する
- タブを動かした後、kmux のサイドバーがタブの順序に従う
- `kiro-cli mcp add` が、MCP の設定の確認に失敗したとき、サービスのエラーコードを示す
- `--no-interactive` の実行の `--effort` が、無視されずにモデルの一覧を待つ
- V2 のセッションが、リクエストが失敗したとき、実際のツールの結果を、取り消し済みにせず保つ
- V2 の ACP セッションで、自動承認したファイルの作成と挿入の diff が、書き込む前のファイルを示す

**📖 詳細解説**: [59. v3.11〜v3.13 新機能](../01_features/59_v313NewFeatures.md)

**出典**: [公式 Changelog v3.13](https://kiro.dev/changelog/cli/3-13/)

**注記**: 公式は 20 項目（主要節 2／Improvements 3／Fixes 15）です。この版は、公式のみを出典としています（CLI 内蔵 changelog は利用できない前提で参照していません）。公式の Changelog は、Approve for me の制限の設定名を書いていません。本サイトは、実機 3.13.0 の `kiro-cli settings list --all` にある `approveForMe.breakerConsecutiveSteps` と `approveForMe.breakerTotalBlocks` を、この機能に対応する設定として設定リファレンスに載せています（対応は公式に記載がなく、実機の説明文との照合です）。本文で V2 または V3 と明記していない修正が V2 専用か両対応かは changelog に記載がなく**未確認**です。

---

### v3.12.1 CLI（2026-12-17）

**主要な変更**: kmux のメッセージとサイドバー、`/kmux` の説明、`/settings` の文言を分かりやすくしたパッチ。

**項目（1件）**:
- kmux のメッセージ、`/kmux` の説明、セッションのサイドバー、`/settings` の文言を分かりやすくした

**📖 詳細解説**: [59. v3.11〜v3.13 新機能](../01_features/59_v313NewFeatures.md)

**出典**: [公式 Changelog v3.12（Patches 節）](https://kiro.dev/changelog/cli/3-12/)

**注記**: v3.12.1 は、v3.12 の系列ページ `https://kiro.dev/changelog/cli/3-12/` の Patches 節だけに掲載されています（専用ページ `3-12-1/` は sitemap にありません）。日付は Patches 節の表示（Dec 17, 2026）です。公式の Patches 節は項目を分類しないため、分類名を付けていません。この版は、公式のみを出典としています（CLI 内蔵 changelog は利用できない前提で参照していません）。

---

### v3.12.0 CLI（2026-12-17）

**主要な変更**: 1 つの保存したプロジェクトで複数の Kiro CLI のセッションを動かす kmux と、端末の見た目を変えるテーマが加わった。MCP サーバー・Hook・端末の動作・ファイルの扱いの改善と、`/review`・`/spec`・サンドボックス・ACP・MCP のスキーマの修正を含む。

**機能追加（2件）**:
- 🪟 **kmux でセッションを並べて動かす**: `kiro-cli kmux` で、ローカルの Kiro CLI のセッションをタブと分割ペインに整理し、各セッションが注意を要する場所をサイドバーに示す。プロジェクトの中のセッションは、既定で互いに読み、メッセージを送れる。プロジェクトがレイアウトを保存するため、`kiro-cli kmux --resume` で最近の作業を開き直せる。チャットから `Ctrl+Q` を 2 回押すと kmux を開く。詳細: [公式 kmux](https://kiro.dev/docs/cli/kmux/)
- 🎨 **Kiro CLI の見た目を選ぶ**: `/theme` で、フルターミナル UI の Default または Classic の見た目を選び、カラーパレットと組み合わせる。自分の色と見た目の選択のためのテーマファイルを作ること、有効なテーマや外観の設定を Kiro に頼んで変えることもできる。詳細: [公式 Terminal UI テーマ](https://kiro.dev/docs/cli/terminal-ui/themes/)

**改善（8件）**:
- 🏷 **端末のタイトルにセッション名を出す**: 端末のウィンドウとタブのタイトルが、既定でセッション名を示す。端末自身のタイトルを保つには、`/settings` の Appearance の Terminal title をオフにする。詳細: [公式 Chat settings](https://kiro.dev/docs/cli/chat/settings/#appearance)
- 🔗 **クリックできるリンクがより多くの端末で働く**: コードの中で折り返す URL、`!` の出力、ツールの出力を含むリンクが、クリックできるまま残る。Kiro は、Rex ターミナルを含む、より多くの端末でリンクを有効にする。オフにするには `KIRO_NO_HYPERLINKS=1` を設定する。詳細: [公式 Terminal UI](https://kiro.dev/docs/cli/terminal-ui/#disabling-individual-features)
- ⏱ **MCP の呼び出しが待ち続けない**: 応答しなくなったツールの呼び出しが、固まらずに失敗する。上限を変えるには `requestTimeout` を設定する。詳細: [公式 MCP configuration](https://kiro.dev/docs/mcp/configuration/#tool-call-limits)
- 🔐 **MCP のサインインが対応するサーバーを増やす**: Kiro が、マルチテナントの Microsoft Entra ID のサーバーに、毎回同意画面を出さずにサインインし、設定した `oauthScopes` を要求し、更新が拒否されたときにサインインを促し、2 回目のサインインが始まったとき、待機中の同意ページを開き直す。詳細: [公式 MCP configuration](https://kiro.dev/docs/mcp/configuration/#oauth-authentication)
- 🧩 **MCP のスキルが付属のファイルを読める**: Kiro が MCP サーバーからスキルを読み込むとき、そのスキルが含むファイルを読める。詳細: [公式 Skills](https://kiro.dev/docs/skills/)
- 📝 **Power が MCP のツール呼び出しの間に入力を求められる**: Power が、呼び出しを取り消す代わりに、完了するための MCP のフォームまたはリンクを表示できる。詳細: [公式 MCP usage](https://kiro.dev/docs/mcp/usage/#mcp-elicitation)
- 🪝 **Hook がセッションの種類を選べる**: `SessionStart` と `SessionEnd` の Hook を、メインのセッション・サブエージェントのセッション・ワークフローのステップだけで動かせる。詳細: [公式 Hook types](https://kiro.dev/docs/hooks/types/#select-sessions-for-session-start-and-session-end-hooks)
- 📂 **相対パスでワークフローのレシピを取り込む**: `include` ノードが、ワークフローの隣のレシピのファイル、または設定したレシピのフォルダにあるファイルを名前で指せる。詳細: [公式 Workflows](https://kiro.dev/docs/workflows/authoring/#reuse-a-recipe-with-include)

**バグ修正（18件）**:
- マウスホイールが、`/review` のペインを、ファイルの一覧を含めて、ポインタの下の部分でスクロールする
- ホームフォルダが NFS にあるとき、V3 のチャットがセッションのロックのエラーで止まらなくなった
- Kiro を終了すると、対応する端末で、端末の前のタブのタイトルに戻る
- `/mcp` の後に `Tab` を押すと、`list` を提案する
- `@file` の参照とファイルの添付が、シンボリックリンクをたどらなくなった
- 信頼しない ACP のワークスペースが、設定・Power・ユーザーのエージェントの MCP サーバーを起動しなくなった
- 大文字小文字を区別しない Linux のマウントで、`.kiro` フォルダの大文字小文字違いが、同じ承認のルールに従う
- Windows で、Kiro が通知音とバックグラウンドの確認にシステムの PowerShell を使う
- Windows で、サンドボックスのコマンドが、ホームフォルダの下への書き込みを求めたとき、止まらなくなった
- 切り詰めモードの `web_fetch` が、報告する 8,192 文字より少なく返さなくなった
- `$HOME/` または `${HOME}/` を使うカスタムエージェントのリソースが、ホームフォルダから解決される
- `!` のシェルコマンドが、現在のフォルダが削除されているとき、そのことを説明する
- 完了したメッセージまたは `!` の出力の中の折り返された単語をダブルクリックすると、単語全体をコピーする
- Plan モードへ切り替えても、Kiro がコードを書くと言うようこその行を表示しなくなった
- Kiro の中断中と外部エディターの実行中は端末のタブのタイトルを消し、Kiro が戻るとセッション名を示す
- `/spec` の親タスクが、必須のサブタスクが残っている間は完了しなくなった
- 最上位に `anyOf`・`oneOf`・`allOf` を持つ入力スキーマの MCP サーバーが、すべてのツール呼び出しで失敗しなくなった
- レジストリの MCP サーバーが、レジストリのエントリが指定するパッケージのバージョンで起動する

**📖 詳細解説**: [59. v3.11〜v3.13 新機能](../01_features/59_v313NewFeatures.md)

**出典**: [公式 Changelog v3.12](https://kiro.dev/changelog/cli/3-12/)

**注記**: 公式は 28 項目（主要節 2／Improvements 8／Fixes 18）です。同じページの Patches 節にある v3.12.1 は別の版として掲載しています。この版は、公式のみを出典としています（CLI 内蔵 changelog は利用できない前提で参照していません）。公式 Changelog は、kmux の設定名と `/kmux` の使い方を説明していません（v3.12.1 の Patches 節が `/kmux` の説明文に触れるだけです）。実機 3.13.0 の `kiro-cli kmux --help` は「Requires the KMUX feature to be enabled」と表示するため、kmux は機能の有効化が要る可能性があります（有効化の方法は公式に記載がなく**未確認**）。本文で V2 または V3 と明記していない修正が V2 専用か両対応かは changelog に記載がなく**未確認**です。

---

### v3.11.1 CLI（2026-12-16）

**主要な変更**: V3 のセッションから、ツール自身のインターフェースをブラウザで開ける MCP App のビューが加わった。Post Tool Use Hook のメッセージのチャット表示、`kiro-cli diagnostic` と `kiro-cli issue` の認証情報の伏せ字化と、データベースのロックのエラー・Linux の CPU 負荷・切り離したサーバーの停止の修正を含む。

**機能追加（1件）**:
- 🖼 **MCP App のビューをブラウザで開く**: 対話型の V3 セッションで、独自のビューを持つ MCP ツールのツールカードに、ビューの行が出る。`Alt+O` で最新のビューをブラウザで開くと、出力をテキストで読む代わりに、ツール自身のインターフェースを使える。ビューの内容は MCP サーバーが提供するため、信頼するサーバーのビューだけを開く。詳細: [公式 MCP usage](https://kiro.dev/docs/mcp/usage/#open-mcp-app-views)

**改善（2件）**:
- 🪝 **Hook のメッセージをチャットに表示する**: 対話型の V3 セッションで、Post Tool Use Hook の `systemMessage` がチャットに表示される。詳細: [公式 Hook types](https://kiro.dev/docs/hooks/types/#post-tool-use)
- 🔒 **診断に認証情報を出さない**: `kiro-cli diagnostic` と `kiro-cli issue` が、API キーなどの認証情報の値の代わりに `<redacted>` を表示する。詳細: [公式 CLI commands](https://kiro.dev/docs/reference/cli-commands/)

**バグ修正（5件）**:
- 1 台のマシンで多くの Kiro CLI のセッションを動かしても、`database is locked` で失敗しなくなった
- Linux で、アイドルまたは再開したセッションが、ホストの CPU 負荷を上げなくなった
- macOS と Linux の V3 セッションで、シェルコマンドが切り離して起動した（たとえば `nohup` で）サーバーが、セッションの終了後も動き続ける
- V2 のエージェントハーネスで、スロットルされたモデルのリクエストが、ターンを終えずに再試行される
- iTerm2 で、マウスホイールを速く回したとき、fullscreen のチャットが通常の速さでスクロールする

**📖 詳細解説**: [59. v3.11〜v3.13 新機能](../01_features/59_v313NewFeatures.md)

**出典**: [公式 Changelog v3.11.1](https://kiro.dev/changelog/cli/3-11-1/)、[公式 Changelog v3.11（Patches 節）](https://kiro.dev/changelog/cli/3-11/)

**注記**: 公式は 8 項目（主要節 1／Improvements 2／Fixes 5）です。v3.11.1 は、専用ページ `https://kiro.dev/changelog/cli/3-11-1/` を持ち、v3.11 の系列ページ `https://kiro.dev/changelog/cli/3-11/` の Patches 節にも掲載されています（Patches 節の項目は、見出しの「MCP App Views in Your Browser」だけです）。日付は専用ページの表示（December 16, 2026）です。この版は、公式のみを出典としています（CLI 内蔵 changelog は利用できない前提で参照していません）。診断の項目の公式の「Learn more」の移動先は `/docs/cli/reference/cli-commands/#kiro-cli-diagnostic` ですが、本サイトの既存のリンクに合わせて `https://kiro.dev/docs/reference/cli-commands/` を示しています。本文で V2 または V3 と明記していない修正が V2 専用か両対応かは changelog に記載がなく**未確認**です。

---

### v3.11.0 CLI（2026-12-15）

**主要な変更**: ブラウザのないマシンで、組織の ID プロバイダー経由のサインインができるようになり、ヘッドレスの chat がフォルダ自身の設定を読み込まずに動くようになった。ACP クライアントにサンドボックスの設定が適用され、トランスクリプト・入力・クリップボード・Windows のシェルの修正を含む。

**機能追加（2件）**:
- 🔐 **どの端末からも組織経由でサインインする**: `kiro-cli login --use-device-flow` が、Microsoft Entra ID や Okta などの組織の ID プロバイダーで使える。職場のメールアドレスまたは Kiro の開始 URL を入力し、任意のデバイスで ID プロバイダーのページでのサインインを完了する。SSH のセッション、コンテナ、ブラウザのないマシンで役に立つ。先に、ID プロバイダーの管理者が、Kiro アプリのデバイスサインインを許可する必要がある。詳細: [公式 Authentication](https://kiro.dev/docs/getting-started/authentication/#sign-in-through-your-organizations-identity-provider)
- 🛡 **フォルダを信頼せずにヘッドレスの chat を動かす**: CI、またはレビューしていないリポジトリで動かすヘッドレスの `kiro-cli chat` に `--workspace-trust=untrusted` を付ける。Kiro は、そのフォルダ自身の MCP サーバー・エージェント・Hook・そのほかのワークスペースの設定を読み込まない。ユーザーレベルの設定は読み込まれ、自分の Hook を含め、Hook は実行されない。このフラグは、実行をサンドボックスで囲まない。詳細: [公式 Permissions](https://kiro.dev/docs/permissions/#run-headless-in-an-untrusted-folder)

**改善（2件）**:
- ⚠ **更新後のエラーを分かりやすくする**: セッションの実行中に `kiro-cli` が置き換えられたとき、エラーが、見つからないプログラムの名前を示し、Kiro CLI を再起動するよう案内する。
- 🏖 **ACP クライアントのサンドボックス**: `sandbox.json` でサンドボックスをオンにしているとき、JetBrains の IDE や Zed などの ACP クライアントが、V3 の `kiro-cli acp` 経由で動かすシェルコマンドが、サンドボックスの中で動く。詳細: [公式 Sandbox](https://kiro.dev/docs/sandbox/)

**バグ修正（9件）**:
- 20 回の短いやり取りの後に、以前のターンがトランスクリプトから消えなくなった
- コマンドを入力してすぐに `Enter` を押すと、`/reply` のような強調表示されたコマンドではなく、入力した `/recap` のようなコマンドが実行される
- `/usage` などのパネルを `Esc` で閉じたとき、返答が届いてもパネルが開き直らなくなった
- tmux の中で SSH 越しに入力しても、キーを押すたびに tmux がペイン全体を再描画しなくなった
- tmux の外で、ワークフローのモニターのような全画面のビューを離れたとき、古い画面が一瞬表示されなくなった
- `/paste` が、BMP の画像だけを提供する WSL2 などの Linux のクリップボードで、画像がないと報告しなくなった
- Windows で、ネットワーク共有のフォルダで cmd が実行する `!` コマンドが、`C:\Windows` ではなくそのフォルダで動く
- 遅いネットワークの検索で Kiro CLI の終了が固まらなくなった（`--resume` も遅くしていた）
- 行の途中で切れた履歴ファイルから、プロンプトの履歴が不完全なエントリを読まなくなった

**📖 詳細解説**: [59. v3.11〜v3.13 新機能](../01_features/59_v313NewFeatures.md)

**出典**: [公式 Changelog v3.11](https://kiro.dev/changelog/cli/3-11/)

**注記**: 公式は 13 項目（主要節 2／Improvements 2／Fixes 9）です。同じページの Patches 節にある v3.11.1 は別の版として掲載しています。この版は、公式のみを出典としています（CLI 内蔵 changelog は利用できない前提で参照していません）。本文で V2 または V3 と明記していない修正が V2 専用か両対応かは changelog に記載がなく**未確認**です。

---

## バージョン履歴

### v3.10.0 CLI（2026-12-08）

**主要な変更**: fullscreen で `!` コマンドがライブのターミナルカードで動き、マウスを端末に任せられるようになった。権限ルールで確かめるシェルコマンドの範囲、MCP サーバーごとのサインイン、V2 からアップグレードしたエージェントのファイルパス規則の変更と、表・サインイン・スクロール・`/rewind` の修正を含む。

**機能追加（2件）**:
- 🖥 **fullscreen の `!` で対話型のプログラムを動かす**: macOS と Linux の fullscreen で、`!` コマンドがライブのターミナルカードで動く。進捗バーはその場で更新され、`git log` の pager や `man` のような全画面のプログラムは画面全体に開き、終了するとカードに戻る。`Ctrl+\` で、入力先をプログラムとチャットの間で切り替える。`!` コマンドの出力は、マルチバイト文字・タブ・進捗バーを崩さずに保つ。詳細: [公式 Terminal UI](https://kiro.dev/docs/cli/terminal-ui/#shell-escape)
- 🖱 **マウスを誰が使うかを選ぶ**: `chat.mouseCapture` を `off` にすると、新しいセッションでは Kiro のすべての画面で端末または tmux がマウスを持ち、端末側のテキスト選択が使える。`PageUp`・`PageDown` は会話をスクロールする。fullscreen で Kiro がマウスを持つときは、ダブルクリックでポインタの下の単語・ファイルパス・URL を、トリプルクリックで行全体をコピーする。tmux の中では、fullscreen の通知が、端末でテキストを選ぶ方法を示す。詳細: [公式 Fullscreen](https://kiro.dev/docs/cli/fullscreen/#mouse-selection)、[公式 Settings](https://kiro.dev/docs/reference/settings/)

**改善（8件）**:
- 🔒 **シェルの変数も権限ルールに従う**: `export A=1; ls` のように `export` を実行する、または変数を設定するシェルの行は、ルールが許可していない限り承認を求める。詳細: [公式 Permissions](https://kiro.dev/docs/permissions/#shell-command-parsing)
- 🔐 **MCP サーバーごとのサインイン**: 宣言した MCP サーバーごとに OAuth のサインインを持ち、別のサーバーが同じ URL を使っていても共有しない。更新後、ワークスペース・ワークスペースのエージェント・Power で宣言した OAuth の MCP サーバーは、もう一度サインインを求める（→ [v3.12.0](#v3120-cli2026-12-17) で Microsoft Entra ID のサーバーと `oauthScopes`、[v3.13.0](#v3130-cli2026-12-18) で `oauth.resource` が加わった）。詳細: [公式 MCP configuration](https://kiro.dev/docs/mcp/configuration/)
- 🔄 **アップグレードしたエージェントのファイルパス規則**: `/upgrade-agent` で V2 からアップグレードしたエージェントが、V2 と同じ方法でファイルパスを照合する。アップグレードしたエージェントが読み取りまたは書き込みのツールを失ったときは、`/upgrade-agent diagnostics` を実行し、拒否ルールの変数または親のパス（例: `$TMPDIR/**`）を絶対パスに置き換えてから、`/upgrade-agent` を実行する。詳細: [公式 Upgrade agent configs](https://kiro.dev/docs/cli/v3/upgrade-agent/#file-path-rules)
- 🔒 **PowerShell の引用符の確認**: PowerShell で、bash の書き方（`\"`）で引用符をエスケープしたコマンドは、許可ルールに一致しても Kiro が拒否し、エージェントに書き直しを求める
- 🔒 **`/review` の間のリポジトリのプログラム**: `/review` の間、リポジトリの git の設定が指定するファイル監視のプログラムとコミット署名の確認を、Kiro が実行しない
- 🪟 **Windows での画像の貼り付け**: Windows で画像を貼り付けるとき、常にシステムの PowerShell を使う
- 🏖 **サンドボックスのワイルドカードの read deny**: macOS と Linux で `fsMode` が `block` のとき、サンドボックス化した MCP サーバーは、ワイルドカードの read deny（例: `/home/*/project/secret.txt`）が対象とするファイルを、パスの一部がシンボリックリンクでも読めない。そのようなルールが隠すフォルダにコードがある MCP サーバーは起動しなくなった。詳細: [公式 Sandbox](https://kiro.dev/docs/sandbox/)
- 🔒 **V2 の AWS 呼び出しの制限**: V2 のエージェントハーネスで、`use_aws` ツールが `--endpoint-url`・`--ca-bundle`・`--no-verify-ssl` を、短縮形を含めて拒否する。詳細: [公式 Built-in tools](https://kiro.dev/docs/reference/built-in-tools/#execute-aws-commands-cli-2x-legacy)

**バグ修正（10件）**:
- ウィンドウより高い表がストリーミング中に行を繰り返さず、表の途中で取り消した返答は表を不完全と示す
- サインインのサービスが停止しているとき、チャットがそのことを示し、サインインを求めずに AWS Builder ID または IAM Identity Center のログインを保つ
- 対話型の V3 セッションで、コマンドラインで渡した最初のメッセージが、MCP サーバーの接続を最大 30 秒待つ
- fullscreen で、`Ctrl+X` のトレイが、長いキューのメッセージを画面の半分に収める
- 速くスクロールしたとき（SSH 越しを含む）、fullscreen のスクロールが行き過ぎない
- ターンの実行中に入力したメッセージを `UserPromptSubmit` Hook が拒否したとき、そのメッセージがモデルに届かない
- エージェントが実行し、シグナルで終了したシェルコマンドが、完了ではなく失敗と表示される
- `/rewind` で、compaction が要約したターンに戻れる
- テキストだけを受け付けるモデルに、Kiro が画像を送らない
- インストールした 2 つの Kiro CLI の版が、互いのランタイムのファイルを上書きしない

**📖 詳細解説**: [58. v3.8.1〜v3.10 新機能](../01_features/58_v310NewFeatures.md)

**出典**: [公式 Changelog v3.10](https://kiro.dev/changelog/cli/3-10/)、`kiro-cli version --changelog=3.10.0`（実機 3.10.0）

**注記**: 公式は 20 項目（主要節 2／Improvements 8／Fixes 10）です。CLI 内蔵 changelog は 22 項目（Added 2／Changed 3／Fixed 10／security 7）で、CLI 内蔵日付（2026-12-08）と公式の表示日は一致します。内蔵は、公式の主要節「Choose who gets the mouse」の内容を Added の 2 項目（`chat.mouseCapture`、ダブルクリック・トリプルクリック）に分け、主要節の末尾にある tmux の通知を Changed の独立した項目（「`/fullscreen` notices are shorter and give tmux users selection and scrolling tips」）にしています。内蔵の security 7 項目は、公式の Improvements のうちファイルパス規則を除く 7 項目に対応します（ファイルパス規則は内蔵では Changed）。

---

### v3.9.0 CLI（2026-12-07）

**主要な変更**: V3 のセッションで、長いシェルコマンドと多くのサブエージェントがバックグラウンドジョブとして動き、Power が独自の Hook を持てるようになった。`/model` のピッカーの再設計、ACP クライアント向けのワークスペースの信頼のフラグと、入力・サインイン・端末・セッションの修正を含む。

**機能追加（2件）**:
- ⏳ **長いコマンドの実行中も作業を続ける**: V3 のセッションで、長いシェルコマンドと多くのサブエージェントがバックグラウンドジョブとして動き、遅いビルドやテストの実行が会話を止めない。Kiro が長いコマンドをバックグラウンドへ移す。実行中のコマンドを自分で移すには `Ctrl+B`、ジョブとサブエージェントを見るには `Ctrl+G` を押す。詳細: [公式 Terminal UI](https://kiro.dev/docs/cli/terminal-ui/#background-jobs)
- 🪝 **Power に Hook を同梱する**: V3 のセッションで、Agent Plugins 1.1 で作った Power が独自の Hook を持ち、セッションの開始時、プロンプトの送信時、ツールの実行時、エージェントの停止時にコマンドを実行できる。Power の作成者は `hooks.json` に Hook を書く。Hook は手元のマシンでコマンドを実行するため、インストールする前に Power の Hook を確認する。詳細: [公式 Powers create](https://kiro.dev/docs/powers/create/)

**改善（9件）**:
- 🔍 **`/model` のピッカーの再設計**: 使えるモデルを検索・並べ替えでき、`/model edit` でピッカーに出すモデルを選ぶ。詳細: [公式 Slash commands](https://kiro.dev/docs/reference/slash-commands/#model)
- ⏸ **全画面のコマンドでの `Ctrl+Z`**: `!vim` のような全画面の `!` コマンドの中で、`Ctrl+Z` が Kiro CLI ではなくそのコマンドだけを一時停止・再開する。詳細: [公式 Terminal UI](https://kiro.dev/docs/cli/terminal-ui/#shell-escape)
- 📋 **Spec mode のサブエージェントの削減**: Spec mode が spec 文書ごとに別のサブエージェントを起動しなくなり、タスクのツールはワークスペースの中の `tasks.md` だけを扱う
- 🏖 **サンドボックスでの Kiro のフォルダの保護**: サンドボックスのコマンドは、`.kiro` の agents・hooks・workflows・powers のフォルダに書き込めない（そこへのファイルの書き込みを確認なしで許可している場合を除く）。Linux では、サンドボックス化した MCP サーバーが、拒否されたファイルをシンボリックリンクのパス経由で読めない。詳細: [公式 Sandbox](https://kiro.dev/docs/sandbox/)
- 🪝 **compaction Hook を理由で選ぶ**: `PreCompact`・`PostCompact` Hook の `matcher` が compaction の理由（`/compact` の `manual` など）を選ぶ。以前の版は `matcher` を無視していた。すべての compaction で Hook を動かし続けるには、`matcher` を削除するか `*` にする。詳細: [公式 Hook types](https://kiro.dev/docs/hooks/types/#pre-compaction)
- 🧩 **Power の MCP サーバーの Kiro のオプション**: Agent Plugins で作った Power が、MCP サーバーに Kiro のオプション（サーバーを読み込まないなど）を設定できる。詳細: [公式 Powers create](https://kiro.dev/docs/powers/create/)
- ⚠ **Power の manifest の厳格化**: Agent Plugins 1.1 の `plugin.json` で、対応するフィールドに不正な値がある Power は読み込まれない。詳細: [公式 Powers create](https://kiro.dev/docs/powers/create/)
- 🔐 **MCP サーバーのブラウザでのサインインを固定する**: `mcp.json` に `oauth.issuer` を設定すると、MCP サーバーのブラウザでのサインインがその認可サーバーだけを使う。詳細: [公式 MCP configuration](https://kiro.dev/docs/mcp/configuration/)
- 🛡 **ACP クライアントのワークスペースの信頼**: ACP クライアントが `--workspace-trust=untrusted` でワークスペースを信頼しない状態で開け、Kiro は Hook を実行せず、そのワークスペースのエージェントと MCP サーバーを読み飛ばす（→ ヘッドレスの `kiro-cli chat` への同じフラグは [v3.11.0](#v3110-cli2026-12-15)、信頼しない ACP のワークスペースと MCP サーバーの修正は [v3.12.0](#v3120-cli2026-12-17)・[v3.13.0](#v3130-cli2026-12-18)）。詳細: [公式 ACP](https://kiro.dev/docs/cli/acp/#choose-workspace-trust)

**バグ修正（20件）**:
- Windows で、完了できない更新はインストール済みの版を保ち、更新が待機中または失敗したことをセッションが示す
- 一時的なトークンの更新の失敗で、AWS Builder ID または IAM Identity Center からサインアウトしない
- エージェントのエンジンが予期せず終了したとき、チャットがすべてのプロンプトを拒否せずにエンジンを再起動する
- 非常に長い返答のストリーミング中に、チャットの入力が遅れない
- tmux または GNU screen の中で Kiro CLI を起動しても、入力したキーを保ち、余計な文字を表示しない
- GNU screen の中で、マウスのスクロール・クリック・ドラッグ選択が動き、tmux の中ではない screen のウィンドウで Kiro CLI を直接動かしているとき、ドラッグコピーがクリップボードに届く
- `!less`・`!top`・`/transcript` の pager での `Ctrl+C` で、Kiro CLI が終了しない
- ツールの承認のプロンプトで左矢印を押しても、ツールを拒否しない（`Esc` は拒否する）
- ツールの実行中に送ったメッセージで、エージェントがプレースホルダーの返答を出して早く止まらない
- 貼り付けた画像が、再開したセッションを含めて、プロンプトとチャットに表示される
- `--sessions` または `--resume-picker` の一覧から開いたチャットに、エージェントが自分で始めた返答が表示される
- まとめて折りたたんだツール呼び出しのうち実行中のものすべてに、承認のプロンプトの待機中も含めて、実行中のアニメーションが表示される
- `/memories` の取り込みと書き出しが、すべての利用者に開かれた（→ [v3.8.0](#v380-cli2026-11-30)）
- 同じマシンの Kiro IDE で選んだ記録の同期の設定が、再起動なしで Kiro CLI に届く
- 手動の `/compact` での `PreCompact`・`PostCompact` Hook が、`timeout` の時間いっぱい動く
- `--no-interactive` の実行で、ツールが許可されていないとき、エージェントがエラーではなく、許可されていないことを知らされる
- エージェントの停止中に終了しても、別の端末がそのセッションを早く開かない
- `kiro-cli logout` が、保存した認証情報を削除できないときにエラーを示す
- V2 のエージェントハーネスで、MCP ツールの呼び出しがサーバーの `timeoutMs` の設定に従う
- V2 のエージェントハーネスで、ターンの終了直後に送ったプロンプトが、終了の報告を先に出さずに実行される

**📖 詳細解説**: [58. v3.8.1〜v3.10 新機能](../01_features/58_v310NewFeatures.md)

**出典**: [公式 Changelog v3.9](https://kiro.dev/changelog/cli/3-9/)、`kiro-cli version --changelog=3.9.0`（実機 3.10.0）

**注記**: 公式は 31 項目（主要節 2／Improvements 9／Fixes 20）です。CLI 内蔵 changelog は 35 項目（Added 5／Changed 6／Fixed 20／security 4）で、CLI 内蔵日付（2026-12-07）と公式の表示日は一致します。内蔵は、公式の Spec mode の項目を Changed（spec 文書ごとのサブエージェント）と security（「Spec task tools refuse a `tasks.md` outside the workspace」）に、サンドボックスの項目を security の 2 項目に分けています。次の 2 項目は、公式の v3.9 の Changelog にはなく、CLI 内蔵 changelog にあります: Changed「An Agent Plugin with an invalid `hooks.json` no longer loads, skills and MCP servers included」（不正な `hooks.json` を持つ Agent Plugin は、スキルと MCP サーバーを含めて読み込まれない。公式 [Powers create](https://kiro.dev/docs/powers/create/)（Page updated: December 8, 2026）にも同じ記載があります）、security「`kiro-cli acp` with `--workspace-trust=untrusted` no longer loads Agent Plugins that have hooks」（`--workspace-trust=untrusted` の `kiro-cli acp` は、Hook を持つ Agent Plugin を読み込まない。公式 [ACP](https://kiro.dev/docs/cli/acp/#choose-workspace-trust)（Page updated: December 8, 2026）にも同じ記載があります）。`/memories` の取り込みと書き出しの修正を、内蔵は「`/memories` import and export work for every user instead of saying they are coming soon」と書いており、v3.9.0 より前は「coming soon」と表示される場合があったことを示します。本文で V2 または V3 と明記していない修正が V2 専用か両対応かは changelog に記載がなく**未確認**です。

---

### v3.8.2 CLI（2026-12-03）

**主要な変更**: バグ修正と安定性の改善のパッチ。

**項目（1件）**:
- バグ修正と安定性の改善（公式の原文: 「This patch includes bug fixes and stability improvements.」）

**出典**: [公式 Changelog v3.8.1（Patches 節）](https://kiro.dev/changelog/cli/3-8-1/)

**注記**: v3.8.2 は、v3.8.1 の専用ページ `https://kiro.dev/changelog/cli/3-8-1/` の Patches 節に掲載されています（専用ページ `3-8-2/` と系列ページ `3-8/` は 404）。日付は Patches 節の表示（Dec 3, 2026）です。公式の Patches 節は項目を分類しないため、分類名を付けていません。実機 3.10.0 の CLI 内蔵 changelog は v3.8.2 を保持しないため、公式のみを出典としています。

---

### v3.8.1 CLI（2026-12-01）

**主要な変更**: Kiro reviewer (Preview) が加わり、pull request を開く前にブランチのレビューを Kiro に頼めるようになった。V2 の AWS 呼び出しのうち、ローカルのファイルに書き込む、または別の場所へリクエストを送る可能性があるものの前に承認を求める。入力の遅れ、tmux でのコピー、`/sessions` の検索、ACP の保存済みの設定、ヘッドレス実行での MCP の起動の修正を含む。

**改善（2件）**:
- 🔍 **Kiro reviewer (Preview)**: `/settings` の Features で Kiro Review (Preview) の設定をオンにして Kiro CLI を再起動し、git リポジトリで `/review` を実行すると、pull request を開く前にブランチをレビューできる。詳細: [公式 Slash commands](https://kiro.dev/docs/reference/slash-commands/#review)、[公式 Introducing Kiro reviewer (Preview) in Kiro CLI](https://kiro.dev/changelog/cli/introducing-kiro-reviewer-preview-cli/)
  - 設定名は、3.8.1 では Kiro Review (Preview) です。公式 Slash commands は、この設定が「named **Kiro Review (Preview)** before Kiro CLI 3.9.0」と書いており、3.9.0 以降の名前は Kiro reviewer (Preview) です。
- 🔒 **ファイルに書き込む、またはエンドポイントを変える AWS 呼び出しの承認**: V2 のエージェントハーネスで、読み取り専用の AWS 呼び出しでも、引数がローカルのファイルに書き込む、または別のエンドポイントへリクエストを送る可能性があるとき（`s3api get-object` の出力ファイルや `endpoint-url` パラメータなど）は承認を求める。詳細: [公式 Built-in tools](https://kiro.dev/docs/reference/built-in-tools/#execute-aws-commands-cli-2x-legacy)

**バグ修正（7件）**:
- `kiro-cli acp` で始めた V3 のセッションが、保存済みの compaction と Tool Search の設定を使う
- ローカルの V3 の `--no-interactive` の実行が、最初のターンの前に、`mcp.noInteractiveTimeout` の時間まで MCP サーバーの接続を待つ
- SSH 越しの tmux の中で、入力が遅れない
- 長い返答や長いコードブロックのストリーミング中に、入力が遅れない
- 多くのローカルのセッションが一致するときも、`/sessions` の検索が、タイトルが一致するクラウドセッションを一覧に出す
- tmux 3.2 以降の中でのコピーが、tmux の `set-clipboard` の設定によらず、端末のクリップボードに届く
- ドラッグコピーの後、通知が、テキストのコピー先、または tmux や Terminal.app でコピーに失敗したときの直し方を示す

**📖 詳細解説**: [58. v3.8.1〜v3.10 新機能](../01_features/58_v310NewFeatures.md)

**出典**: [公式 Changelog v3.8.1](https://kiro.dev/changelog/cli/3-8-1/)

**注記**: 公式は 9 項目（Improvements 2／Fixes 7）で、主要節はありません。v3.8.1 は専用ページ `https://kiro.dev/changelog/cli/3-8-1/` に掲載されています（系列ページ `3-8/` は 404）。実機 3.10.0 の CLI 内蔵 changelog は v3.8.1 を保持しないため、公式のみを出典としています。Kiro reviewer (Preview) は、版番号のない公式の紹介ページ（[Introducing Kiro reviewer (Preview) in Kiro CLI](https://kiro.dev/changelog/cli/introducing-kiro-reviewer-preview-cli/)、表示日 2026-12-01）でも説明されています。

---

### v3.8.0 CLI（2026-11-30）

**主要な変更**: ローカルの V3 セッションで、記録（memories）を他の端末と同期し、取り込み・書き出しできるようになった。

**機能追加（1件）**:
- 🧠 **端末の間で記録を同期する**: ローカルの V3 セッションで `/memories` を入力し、`config` を選び、**Sync memories across your account** を選んで `Space` を押す。Kiro は記録を Kiro のアカウントに保ち、サインインするすべての端末と Kiro Web で記録が使える。パネルには、最後に同期した時刻と、このマシンの記録のうちアカウントにある数が表示される。1 つのスイッチがアカウント全体に適用される。IAM Identity Center または外部 ID プロバイダーのプロファイルでは、先に管理者が許可する。詳細: [公式 Memory](https://kiro.dev/docs/memory/#sync-memories-across-devices)

**改善（3件）**:
- 📥 **記録の取り込みと書き出し**: `/memories` の import が、別のアシスタントまたは `.jsonl` ファイルから記録を取り込み、`/memories` の export が記録をクリップボードにコピーするか `kiro-memories.jsonl` として保存する。詳細: [公式 Memory](https://kiro.dev/docs/memory/#import-and-export-memories)
  - ※v3.9.0 で、取り込みと書き出しがすべての利用者に開かれました（→ [v3.9.0](#v390-cli2026-12-07)）。
- 🎛 **記録の 3 つの選択肢**: `/memories` の config が、Use and create new memories／Use but don't create／Off の 3 つを示す。Kiro CLI 3.5.0 のアクセスレベルと Automatic memory updates のチェックボックスを置き換える。詳細: [公式 Memory](https://kiro.dev/docs/memory/)
- 📋 **記録の一覧の同期の状態**: `/memories` の list が、各記録のクラウドの状態（`synced`・`not synced yet`・`kept on this machine` など）を示す。詳細: [公式 Memory](https://kiro.dev/docs/memory/)

**バグ修正（1件）**:
- V3 のセッションの読み込み中に届いた質問や MCP の入力要求が、閉じられずに応答を待つ

**📖 詳細解説**: [57. v3.4〜v3.8 新機能](../01_features/57_v34NewFeatures.md)

**出典**: [公式 Changelog「Memory Across Devices」（v3.8.0）](https://kiro.dev/changelog/cli/memory-sync-in-kiro-cli/)、[公式 Memory](https://kiro.dev/docs/memory/)（Page updated: December 9, 2026）

**注記**: v3.8.0 は、番号でない名前の公式ページ `https://kiro.dev/changelog/cli/memory-sync-in-kiro-cli/`（表示日 2026-11-30）に掲載されています（系列ページ `3-8/` は 404）。2026-12-01 の反映では公式未掲載として CLI 内蔵 changelog（実機 3.8.0）だけを出典にしていましたが、このページを出典に差し替えました。前回の反映の時点でこのページが公開済みだったかは確認できません。公式は 5 項目（主要節 1／Improvements 3／Fixes 1）、CLI 内蔵 changelog は 3 項目（Added 2／Fixed 1）です。内蔵の「Kiro が各記録をどのくらいの頻度で使ったかの表示」は、公式の 3.8.0 のページにも公式 Memory にも記載がなく、CLI 内蔵 changelog のみの記述です。同期・取り込み・書き出しの動作は、実機では**未確認**です。

---

### v3.7.1 CLI（2026-11-27）

**主要な変更**: 共有の `.agents/skills` フォルダからスキルを読み込む。テーマ、クリック位置、MCP のサインイン、スキルの読み込みに関する修正を含む。

**改善（1件）**:
- 🧰 **`.agents/skills` からスキルを読み込む**: ホームディレクトリと各ワークスペースの `.agents/skills` から、`.kiro/skills` と並べてスキルを読み込む。同じスコープの両方のフォルダに同名のスキルがあるときは `.kiro/skills` のスキルを使う。信頼していないワークスペースでは、`.kiro/skills` と同様に、`.agents/skills` への書き込みの前に確認する。詳細: [公式 Skills](https://kiro.dev/docs/skills/)

**バグ修正（6件）**:
- `/theme` がオートコンプリートに表示され、`/theme auto`・`/theme dark`・`/theme light` がそのテーマを直接適用する
- fullscreen で、新しいクラウドセッションに開いたパネルが、クリックした行を選ぶ
- fullscreen を出たとき、画面をクリアしたとき、`fg` で再開したときのクリックが、クリックした行に当たる
- 別のセッションが先にトークンを更新しても、MCP サーバーのサインインが取り消されない
- フロントマターの値が不正な YAML（例: `argument-hint: [pr] [base]`）のスキルが読み込まれる
- Power の中のスキル・MCP サーバー・steering ファイルのリンクが Power のフォルダの外を指すとき、Kiro がそのスキル・サーバー・ファイルを読み飛ばす

**📖 詳細解説**: [57. v3.4〜v3.8 新機能](../01_features/57_v34NewFeatures.md)

**出典**: [公式 Changelog v3.7（Patches 節）](https://kiro.dev/changelog/cli/3-7/)、`kiro-cli version --changelog=3.7.1`

**注記**: 公式の Patches 節は、v3.7.1 の 7 項目（Improvements 1／Fixes 6）を掲載しています（専用ページ `https://kiro.dev/changelog/cli/3-7-1/` は 404 で存在しない）。CLI 内蔵 changelog（実機 3.8.0 が保持）は 8 項目（Added 1／Fixed 6／security 1）で、内蔵だけが「信頼していないワークスペースで `.agents` の `skills` フォルダへの書き込みに承認を求める」を security の独立した項目としています（公式は Improvements の項目に含めています）。公式だけが、Power のリンクが範囲外を指すときの読み飛ばしを載せています。内蔵は `/theme` の 2 項目を別々に数えています。

---

### v3.7.0 CLI（2026-11-27）

**主要な変更**: `UserPromptSubmit` Hook がプロンプトをモデルに届く前に止められる。MCP サーバーが配信するスキルを、ローカルのスキルと並べて使える。`/sandbox` がファイルモードと組織の設定に対応し、対応する端末は再起動後に会話を開き直せる。

**機能追加（2件）**:
- 🛑 **Hook でプロンプトを止める**: V3 のセッションで、`UserPromptSubmit` Hook が標準出力に `{"decision":"block"}` を出して終了コード 0 で終わるか、終了コード 2 で終わると、Kiro はプロンプトをモデルに送らず、Hook の出力に理由を示す。それ以外の終了コードではプロンプトを送る。詳細: [公式 Hook types](https://kiro.dev/docs/hooks/types/)
- 🧩 **MCP サーバーのスキル**: MCP の Skills 拡張でスキルを配信する MCP サーバーのスキルが、ローカルのスキルと並んでカタログに加わる。`mcp/docs::pdf-forms`（`docs` は MCP 設定のサーバー名）のような名前空間付きのハンドルで読み込む。読み込む前に Kiro が確認し、同じハンドルのローカルのスキルを優先するため、サーバーがローカルのスキルを置き換えることはできない。詳細: [公式 Skills](https://kiro.dev/docs/skills/)

**改善（8件）**:
- ⚡ **最初の画面を先に表示**: テーマ・tmux・Git の確認より前に、最初の画面を描画する
- ⏸ **セッションを離れると作業が止まる**: ローカルの V3 セッションを離れると、ワークフローを一時停止し、実行中の compaction を終える。戻ると、そのセッションだけに許可していたツールの権限を改めて尋ねる。クラウドセッションは動き続ける
- 🔁 **端末の再起動後に会話を開き直す**: Program Resume Protocol（OSC 7577）に対応する端末は、再起動後にローカルのセッションを呼び戻せる。詳細: [公式 Terminal UI](https://kiro.dev/docs/cli/terminal-ui/)
- 🏖 **`/sandbox` のファイルモードと組織の設定**: ローカルの V3 セッションで、`sandbox.json` の `fsMode` をサンドボックスのコマンドに適用する。組織の、必須の使用・ファイルモード・ネットワークモードの設定も適用され、組織がロックした値は変えられない。詳細: [公式 Sandbox](https://kiro.dev/docs/sandbox/)
- 🛡 **サンドボックスの保護**: サンドボックスのコマンドはファイルの権限ルールに従い、Kiro が保存した鍵を読み書きできない。ラップした MCP サーバーは Kiro の保護されたファイルを変更できない。Linux では、サンドボックスのコマンドがデスクトップのセッションのサービスに触れない
- 🐧 **Linux で `socat` が不要**: Kiro CLI のサンドボックスの、ネットワークを絞るモードが `socat` のインストールを要求しなくなった
- 🗜 **大きすぎる会話**: 会話がモデルに収まらないほど大きくなったとき、次のリクエストの前に Kiro が compaction する
- 📝 **大きな書き込みの差分**: 非常に大きな書き込みは、正確な差分の代わりに行ごとの簡易な比較を示すことがあり、数千行の差分でも端末が固まらない

**バグ修正（31件）**:
- ターンの実行中に別のセッションを選ぶと、切り替えずにメッセージを示す
- セッションを切り替えても、選んだセッションのツール・パネル・リポジトリのフッターが保たれる
- 完全なセッション ID での再開が、保存したすべてのセッションを先に一覧せずに開き、`--cloud --resume-id` が完全な `sess_<id>` を受け付ける
- 保存したセッションを Kiro が探している間も、起動直後に入力できる
- セッションダッシュボード（`Ctrl+E`）が、大きなセッションストアでも固まらずに開く
- `/sessions` が、閉じた直後に開き直したときも新しいチャットを表示する
- ターンの途中で終わったワークフローが、セッションを開き直したあとも、完了または失敗の通知を保つ
- 空の要約を返した compaction が、`Compacting conversation...` のまま止まらず、失敗になる
- V3 の `--no-interactive` の実行が、モデルの返答のあとで終わり、compaction の後に返答を重ねない
- `hookSpecificOutput` と一緒にブロックの判断を出す `Stop` または `SubagentStop` Hook が、エージェントの作業を続けさせる
- 失敗した Hook、`Stop` Hook、`SubagentStop` Hook の長い出力が、モデル向けに全文保存される
- 構造化されたコンテンツだけを返す MCP ツールの結果が、モデルに渡る
- `docker pull node:22` のように `:<数字>` で終わるシェルコマンドが、サーバーの起動の可能性があるとして拒否されない
- 実行中のセッションで `/sandbox` をオンにしても、サンドボックスのルールが許すネットワークアクセスや、Windows のすべてのコマンドがブロックされない
- 解析できない MCP 設定ファイルの内容（認証情報など）を、Kiro がログにコピーしない
- `kiro-cli settings --delete` が、キーがもう一方のスコープにだけあるとき、エラーと使うスコープの名前を示す
- `kiro-cli settings` が、`telemetry.enabled` と `codeWhisperer.shareCodeWhispererContentWithAWS` に `true` か `false` だけを受け付ける
- `/context remove` が、コンテキストにないパスに対してエラーを示す
- `/goal clear` が、「clear」という名前の新しい goal を始めず、有効な goal を取り消す
- `/tangent ls` が、各 tangent を 1 行に保ち、長い名前を縮めて `[current]` を見えるようにする
- `/`・`@`・コマンドのオプションのメニューが、低い端末に収まるよう縮み、リサイズ後に新しい幅を使う
- macOS と Linux で、ログインのプロンプトなどチャット前のメニューで `Ctrl+C` を押しても、カーソルが隠れない
- Windows で、セッションで最初の `!` コマンドが、Kiro が PowerShell を探す間、画面を止めない
- `AWS_CONTAINER_CREDENTIALS_FULL_URI` を設定していても、実行中のコマンドの出力が遅れない
- ターンごとのクレジットの行が、ASCII モードやアイコンをオフにしたときに Unicode の箇条書き記号（bullet）を表示しない
- ローカルのセッションを削除すると、そのセッションが持つサブエージェントのセッションも削除される
- Agent Plugin の Power が、ヘッダーが不正な HTTP または SSE の MCP サーバーを読み飛ばし、ほかのサーバーを読み込む
- V2 の `grep` と `glob` が、すべてのツールを信頼していない限り、親フォルダを検索したとき `deniedPaths` の中のファイルを返さず、別のフォルダから始まる `glob` はそのフォルダの権限に従う
- V2 の `/chat save <name>` が、`--force` を付けない限り、既存の `<name>.json` を上書きしない
- V2 のツール検索がオンのとき、起動中またはサインイン待ちの MCP サーバーのツールの検索が、ツールがないと言わず、その状態を示す
- V2 が、Plan エージェントへ切り替えたときに welcome の行を表示しない

**📖 詳細解説**: [57. v3.4〜v3.8 新機能](../01_features/57_v34NewFeatures.md)

**出典**: [公式 Changelog v3.7](https://kiro.dev/changelog/cli/3-7/)

**注記**: 公式は 41 項目（主要節 2／Improvements 8／Fixes 31）です。実機 3.8.0 の CLI 内蔵 changelog は 3.7.1 と 3.8.0 だけを保持するため、v3.7.0 は公式のみを出典としています。本文で V2 または V3 と明記していない修正が V2 専用か両対応かは changelog に記載がなく**未確認**です。

---

### v3.6.2 CLI（2026-11-25）

**主要な変更**: 権限のプロンプトから Approve for me をオンにできる。V3 のヘッドレス実行が V2 に近づき、Lean プリセットでツール呼び出しの理由が表示される。通知・起動・サインインの修正を含む。

**改善（5件）**:
- ✅ **プロンプトから Approve for me をオンにする**: Approve for me が使えるローカルの V3 セッションで、「1 回だけ許可」を出す権限のプロンプトが「Allow once and enable Approve for me」も出す。ワークスペースを確認すると、Kiro がその操作を許可し、そのワークスペースで Approve for me をオンにする（→ 確認を求めるまでのブロックの回数は [v3.13.0](#v3130-cli2026-12-18) で選べる）。詳細: [公式 Permissions](https://kiro.dev/docs/permissions/#approve-for-me)
- 🤖 **V3 のヘッドレス実行の既定のエージェント**: V3 の `--no-interactive` で、`--agent kiro_default` と `--agent kiro_planner` が V3 の既定のエージェントとプランのエージェントを起動する。どのエージェントのファイルも提供しない `chat.defaultAgent` は、止まらず警告して続ける 詳細: [公式 Headless mode](https://kiro.dev/docs/cli/headless/)
- 🌐 **`--trust-tools` と Web 検索**: V3 の `--no-interactive` で、`--trust-tools=web_search` が Web 検索を信頼する。`use_aws` の指定は、効果がないと警告する
- 💡 **Lean でのツール呼び出しの理由**: `/settings output-details` の `lean` プリセットが、各ツール呼び出しを実行する理由を示す 詳細: [公式 In-session settings](https://kiro.dev/docs/cli/chat/settings/#settings-output-details)
- ⌨ **`Ctrl+O` でツール出力**: `Ctrl+O` がツール出力を展開・折りたたむ。`Esc` はもう折りたたまない

**バグ修正（8件）**:
- 端末がフォーカスを報告しないとき（フォーカスイベントをオフにした tmux、Windows、制御端末なし）、権限と質問の通知がセッション全体で鳴らないままにならない
- `Ctrl+O` がプロンプトを隠さず、「Viewing detailed tool output」のヒントを残さない
- tmux・screen の外で Kiro CLI の起動中に打ったキーが、失われたり置換文字になったりしない
- `Space` を押している間に音声入力が失敗したとき、チャットを「Something went wrong」に置き換えず、エラーの通知を表示する
- 起動時に期限切れの Google・GitHub のサインインの更新が HTTP 503 を返したとき、`KIRO_API_KEY` に切り替えるかサインインなしと報告する前に 1 回再試行する
- 外部 ID プロバイダーのログインが別のログインと並んで保存されているとき、`kiro-cli profile` がリクエストに署名する外部 ID プロバイダーのログインを使い、もう一方が IAM Identity Center のとき `kiro-cli whoami` がそれを示す
- 承認カードが、一覧にある MCP の引数の制御文字を、コマンドや URL と同様にエスケープで示す
- ライブのツールのバッチの 3 つの表示行からあふれたツール呼び出しが、消えずに最上行にたたまれる

**📖 詳細解説**: [57. v3.4〜v3.8 新機能](../01_features/57_v34NewFeatures.md)

**出典**: [公式 Changelog v3.6（Patches 節）](https://kiro.dev/changelog/cli/3-6/)

**注記**: 公式の Patches 節は、v3.6.2 の 13 項目（Improvements 5／Fixes 8）を掲載しています（日付は Patches 節の表示 2026-11-25）。実機 3.8.0 の CLI 内蔵 changelog は v3.6.2 を保持しないため、公式のみを出典としています。

---

### v3.6.1 CLI（2026-11-25）

**主要な変更**: リダイレクトのパスが `/oauth/callback` だけの ID プロバイダーを使う MCP サーバーで、サインインが完了するようになった。

**項目（1件）**:
- 🔐 リダイレクトのパスとして `/oauth/callback` だけを許可する ID プロバイダーの MCP サーバーが、サインインを完了できる。一部の MCP サーバーには、もう一度サインインが必要になる場合がある

**📖 詳細解説**: [57. v3.4〜v3.8 新機能](../01_features/57_v34NewFeatures.md)

**出典**: [公式 Changelog v3.6（Patches 節）](https://kiro.dev/changelog/cli/3-6/)

**注記**: 公式の Patches 節は、v3.6.1 の 1 項目を、分類を付けずに掲載しています（日付は Patches 節の表示 2026-11-25）。

---

### v3.6.0 CLI（2026-11-23）

**主要な変更**: サブエージェントの終了時に動く `SubagentStop` Hook と、Hook の長い出力の全文保存が加わった。`/compact` に要約への指示を渡せる。会話の recap、通知の設定、V2 を止める管理者の設定、全ユーザー向けの Windows インストーラーも加わった。

**機能追加（2件）**:
- 🤝 **Hook からサブエージェントへもう 1 つ指示を送る**: V3 のセッションで、`SubagentStop` Hook が、派遣されたサブエージェントが終えたときに動き、結果が戻る前にもう 1 つ指示を送れる。どの Hook でも、出力が 3,000 文字を超えると、Kiro CLI が全文を保存し、エージェントには先頭部分と保存したファイルのパスを渡す。会話は読みやすいまま、全文も残る。詳細: [公式 Hook types](https://kiro.dev/docs/hooks/types/#subagent-stop-cli-v3-only)
- 🗜 **`/compact` に要約へ残す内容を伝える**: V3 のセッションで、`/compact Keep the migration decisions and remaining validation steps` のように `/compact` のあとに指示を書くと、その要約にだけ使われる。指示なしの次の compaction は標準の要約を使う 詳細: [公式 Compaction](https://kiro.dev/docs/compaction/)

**改善（8件）**:
- 📒 **ツール呼び出しを短い台帳で表示**: ツール呼び出しが返答の下に短い台帳として並び、エージェントが次へ進むと 1 行にたたまれる。失敗した呼び出しは個別の行を保つ。テキスト欄が使える編集のショートカットが増え、タブ・絵文字・キャリッジリターンが正しく表示される。詳細: [公式 Terminal UI](https://kiro.dev/docs/cli/terminal-ui/#tool-display)
- 🔑 **MCP のスコープ要求とサインイン**: V3 の MCP サーバーがリクエストの途中で追加の OAuth スコープを求めたとき、Kiro がそのスコープで認可し直して再試行する。複数の端末から同時にサインインしてもすべてのサインインが保たれ、古い stdio サーバーは接続ごとに 1 回起動し、タスク型のツール呼び出しが結果を返す
- 🔔 **通知の設定**: `/settings` の **Notifications** で、通知のオン・オフ、配信方法、通知ごとに音を鳴らすかを選ぶ。詳細: [公式 In-session settings](https://kiro.dev/docs/cli/chat/settings/)
- 🖥 **保持される fullscreen**: `/fullscreen` が選択を保存し、新しいセッションは最後に使ったモードで始まる。端末のリサイズでしか直らなかった乱れた行が出なくなり、`!less` や `!vim` などのシェルプログラムから戻ると画面が再描画される 詳細: [公式 Fullscreen](https://kiro.dev/docs/cli/fullscreen/#start-new-sessions-in-fullscreen)
- 📜 **`/recap`**: V3 のセッションで `/recap` が、これまでの会話の短い recap を示す。Session recap をオンにすると、端末のフォーカスが 3 分失われたあとに自動で recap を作る。詳細: [公式 Slash commands の `/recap`](https://kiro.dev/docs/reference/slash-commands/#recap)
- 🔐 **保存されたログインが `KIRO_API_KEY` に優先**: サインインしているとき、Kiro CLI は `KIRO_API_KEY` ではなくそのログインを使い、起動時にそう伝える。キーを使うには `kiro-cli logout` を実行する 詳細: [公式 Headless mode](https://kiro.dev/docs/cli/headless/#authentication)
- 🏢 **管理対象の端末で V2 を止める**: 管理者が `managed-settings.json` の `settings` オブジェクトで `cli_v2.enabled` を `false` にできる。V2 が既定になる対話型の起動は、通知とともに V3 で始まり、V2 の明示的な起動と非対話型の起動は止まる。詳細: [公式 Agent harness](https://kiro.dev/docs/cli/agent-harness/)
- 🪟 **全ユーザー向けの Windows インストーラー**: Windows の stable リリースに全ユーザー向けのインストーラーが加わり、管理者が端末ごとに 1 回インストールできる

**バグ修正（11件）**:
- `/chat` で切り替えて戻したローカルのセッションが、以前のプロンプトとツールカードを表示する
- V3 の `kiro-cli acp` が、`chat.enableAutoAgentUpgrade` が `false` でない限り、`kiro-cli chat` と同様に、対象の V2 エージェント設定を起動前にアップグレードする
- 1 つのツールの承認に答えても、まだ実行中の別のツールの経過時間がリセットされない
- ワークフローまたはエージェントのモニターで選んだ行が、内容の更新中も選択されたままになる
- 別の端末で開いているローカルのセッションを再開すると、待たずにメッセージを示して終了する
- macOS と Linux で、閉じた端末のエージェントがまだ動いている間も、再開の要求が終了する
- `--delete-session` で V2 のセッションを削除すると、保存したプロンプト履歴も消える
- Mermaid のフローチャートが、各サブグラフの方向を保つ
- 中断された更新が残した更新ファイルを、Kiro CLI が片付ける
- `/theme` が、移行の通知なしにテーマの選択画面を開く
- `kiro-cli whoami` が有効な外部 ID プロバイダーのログインを報告し、Kiro CLI がそのログインでリクエストを送る

**📖 詳細解説**: [57. v3.4〜v3.8 新機能](../01_features/57_v34NewFeatures.md)

**出典**: [公式 Changelog v3.6](https://kiro.dev/changelog/cli/3-6/)

**注記**: 公式は 21 項目（主要節 2／Improvements 8／Fixes 11）で、パッチ版の v3.6.1（1 項目）と v3.6.2（13 項目）は別の節に書いています。実機 3.8.0 の CLI 内蔵 changelog は v3.6.0 を保持しないため、公式のみを出典としています。`/recap` の自動の作成タイミングは、公式 Settings（公式更新日 2026-11-30）と In-session settings が「ターンの終了後、端末から 3 分離れたあと」と書いており、実機 3.8.0 の `kiro-cli settings list --all` の説明（3 分）と一致します。v3.1.0 の節で記録した公式 Settings の「3 アイドル秒」という食い違いは、公式の記述が更新されて解消しています（→ [56. v3.1〜v3.3 新機能](../01_features/56_v33NewFeatures.md)）。

---

### v3.5.0 CLI（2026-11-17）

**主要な変更**: 組織が Amazon VPC に接続したクラウドセッションで、使っている VPC の接続が表示される。V3 のセッションの MCP サーバーに、組織の ID プロバイダーでの 1 回のサインインを共有できる。`kiro-cli login` が開くサインインのポータルを設定できる。

**機能追加（3件）**:
- 🌐 **クラウドセッションを VPC に接続**: 組織は Kiro のクラウドセッションを、Amazon VPC のプライベートなリソースに接続できる。管理者が Kiro コンソールで接続を作り、Controls でプロファイルの既定にする。VPC 接続は、US East（N. Virginia）（`us-east-1`）の IAM Identity Center プロファイル向けに、Enterprise プランでプレビュー中。Kiro CLI 3.5.0 では、VPC に接続したクラウドセッションが、入力欄の下の行と `/session-id` に、接続名・VPC ID・リージョンを示す。`--no-interactive --cloud` は stderr に `[cloud] vpc <name> · <vpc-id> · <region>` の行を出し、`--output-format stream-json` は `vpcConnection` を持つ `cloudSession` レコードを出す。詳細: [公式 Cloud sessions の VPC](https://kiro.dev/docs/cloud-sessions/vpc/)
- 🔐 **組織の ID プロバイダーで MCP にサインイン**: V3 のセッションで、組織のサインインを使うよう設定した MCP サーバーは、サーバーごとのブラウザのフローではなく、組織の ID プロバイダーでの 1 回のサインインを共有する。プロバイダーの issuer とクライアント ID を指定して `kiro-cli mcp idp setup` を実行し、`/mcp` を開いて `Enter` で 1 回サインインする。それまでそれらのサーバーは未接続のまま。所有者が Kiro にクライアント ID を発行した HTTP サーバーには、`kiro-cli mcp add` の `--oauth-client-id <client-id>` を使う（組織のレジストリがそのサーバーの OAuth を管理している場合を除く）。詳細: [公式 MCP configuration](https://kiro.dev/docs/mcp/configuration/#organization-sign-in)
- 🚪 **`kiro-cli login` のサインインポータルを選ぶ**: `auth.portalUrl` を設定すると、`kiro-cli login` が既定のポータルではなくそのポータルをブラウザで開く。管理者は `AuthPortalUrl` ポリシーまたは `managed-settings.json` の `auth_portal_url` で、利用者のポータルを設定できる。Kiro がその値を使えないときは既定のポータルにフォールバックする。詳細: [公式 Governance の Sign-in](https://kiro.dev/docs/enterprise/governance/sign-in/#settings)

**改善（5件）**:
- 🧾 **`stream-json` のエラーの種類**: V3 の `--no-interactive` の `stream-json` 出力のエラーレコードが、バックエンドのエラーの種類を `errorType` と `retryErrorType` に示す 詳細: [公式 Headless mode](https://kiro.dev/docs/cli/headless/#structured-output)
- 🧠 **`/memories` の設定**: V3 のセッションで、`/memories` の設定が、メモリのアクセスレベル（`read & write`・`read only`・`off`）を、別の **Automatic memory updates** のチェックボックスとともに設定する。前の版で示した 4 つの組み合わせの選択に代わる 詳細: [公式 Memory](https://kiro.dev/docs/memory/)
- 🔁 **フォールバックモデルのヒント**: モデルの可用性のエラーが、フォールバックモデルを未設定のとき、その設定方法を示す
- 🔧 **`publish-pr` が取り下げられた PR から回復**: 同梱の `publish-pr` ワークフローが、マージキューがマージせずに外したプルリクエストを、待たずに回復する
- 🪟 **Windows のファイルのプロパティ**: Windows で `kiro-cli.exe` のファイルのプロパティに、説明・会社名・製品名・バージョンが表示される

**バグ修正（27件）**:
- V2 のセッションで、並列のツール呼び出しのバッチで多数の `preToolUse` Hook が動いても、エージェントが固まらない
- `--mode` が、エージェントを指定しない V3 の `--no-interactive` の実行に適用され、セッションが提供しないモードは終了コード 4 で止まる。`--agent` と `chat.defaultAgent` が引き続き優先する
- 最初のプロンプトの前に拒否された V3 の `--no-interactive --cloud` の実行が、作ったクラウドのサンドボックスを削除する
- ファイルをパスで名指すヘッドレスの `--cloud` のプロンプトが、そのファイルをサンドボックスに送る
- クラウドセッションが、実行できないエージェントやモードを、アップグレードのヒントなしに、利用できないとして拒否する
- `/sessions rename` が、未知のサブコマンドとして拒否せず、クラウドセッションの名前を変える
- クラウドセッションでモードを切り替えても、切り替えが取り消されたという誤った警告が出ない
- サンドボックスの再起動後、別のプロセスが保持していると報告せず、クラウドセッションが再び読み込まれる
- V3 の `kiro-cli acp` のセッションが、`chat.defaultAgent` と `chat.defaultModel` で始まる。クライアントが選んだモデルは保たれ、利用できない既定は警告とともに飛ばされる
- V2 や Classic の会話を ID で再開すると、以前の V3 のコピーを開き直し、V3 で追加したターンを保つ（V3 の外でソースが変わっていない限り）
- V3 のセッションが、有効なエージェントの V2 の `toolsSettings` の拒否リストに、V3 の `permissions` の拒否ルールがどれもブロックしないパスやコマンドがあるとき、チャットと `--no-interactive` の出力の `[warn]` 行で警告する
- 組織のレジストリからインストールしたコンテナ型の MCP サーバーが接続できる
- ポートやロックファイルを握る stdio の MCP サーバーを編集したとき、以前のプロセスが閉じてから再起動し、起動に失敗しない
- MCP サインインのトークン更新が、トークンのエンドポイントからの同一オリジンの HTTP 307・308 リダイレクトに従い、以後の更新がすべて失敗することがない
- リモート MCP のサインインが、認可コードを Kiro 自身のコールバックのパスに届いたときだけ受け付ける
- `kiro-cli serve` が、すべての接続で、起動時に表示するベアラートークンを要求する（実機 3.8.0 では `kiro-cli serve` は削除済みで、`--help` が「has been removed」と案内する。削除された版は未確認で、公式 Changelog 3-4〜3-7 と 3.8.0 の内蔵 changelog に削除の記載はない）
- `/spec` で、タスクの完了や状態の変更を頼むと、文章で答えずにタスクを更新する
- `/spec` のチェックポイントが、ほかのすべてのタスクのあとではなく、`tasks.md` が置く位置で動く
- バグ修正などの feature 以外の spec の要件分析が、feature spec にだけ適用できるというエラーを返す。種別の記録がない spec は feature spec として分析される
- 不正なファイルの添付が、添付したプロンプトだけを失敗させ、以後のプロンプトは動く。修正したファイルを同じ名前で添付し直すと、新しいアップロードが送られる
- 長い待機のあとに再試行したモデルのリクエストが、再試行のたびに現在のサインインのトークンを送り、`Token expired` で失敗しない
- モデルが読んだ Power のスキルが、会話が要約されたあとも適用され続ける
- 端末が停止を確認しないシェルコマンドが、セッションを固まらせない。コマンドのタイムアウトに 60 秒の猶予を足した後、ツールがタイムアウトを報告してターンが続く
- OneDrive などのクラウドストレージのリンクを含むホームフォルダのセッションで、最初のプロンプトが固まらない
- `/model` の設定で `Enter` を押すと、モデルの一覧に戻らず `/settings` と同様に値を進める。`Tab` と `Shift+Tab` は引き続きペインを切り替える
- Windows で、全ユーザー向けにインストールした Kiro CLI の上に、非表示のユーザーごとのコピーをインストールしない。端末ごとのインストールでは、`kiro-cli update` が管理者向けの案内を表示して 0 以外で終了する
- 別のユーザーが `/tmp/kiro-log` を所有する共有の Linux ホストでも、ターミナル UI のログが失敗しない。`kiro-tui.log` は先に `$XDG_RUNTIME_DIR/kiro-log` の下に書かれる

**📖 詳細解説**: [57. v3.4〜v3.8 新機能](../01_features/57_v34NewFeatures.md)

**出典**: [公式 Changelog v3.5](https://kiro.dev/changelog/cli/3-5/)

**注記**: 公式は 35 項目（主要節 3／Improvements 5／Fixes 27）です。実機 3.8.0 の CLI 内蔵 changelog は 3.5.0 を保持しないため、公式のみを出典としています。公式の Memory は、`/memories` の設定が 3.5.0 以降は 3 つのアクセスレベルと別のチェックボックス、3.4.0 は 4 つの組み合わせの選択だったと書いています。本文で V2 または V3 と明記していない修正の一部（Windows の更新など）が V2 専用か両対応かは**未確認**です。

---

### v3.4.0 CLI（2026-11-16）

**主要な変更**: ツール呼び出しの入力を書き換える Hook と、権限のプロンプトに答える `PermissionRequest` Hook が加わった。`/memories` の 4 つの選択、クラウドセッションの再開と一覧の拡充、ヘッドレス・コンテキストウィンドウ・MCP・検索・`/tangent`・`/rewind`・表示の修正を含む。

**機能追加（1件）**:
- 🪝 **Hook でツール呼び出しを書き換える・権限のプロンプトに答える**: V3 のセッションで、`PreToolUse` Hook が `allow`・`ask`・`deny` の判断に加えて `updatedInput` を返すと、ツールが動く前にツール呼び出しの入力を置き換える。新しい `PermissionRequest` Hook は、ツール呼び出しが権限を尋ねるときに動き、`allow` か `deny` で答えるため、承認を待つはずの呼び出しをスクリプトが許可・拒否できる。どの Hook の `deny` も `allow` に優先し、Hook の権限の答えはその 1 回のツール呼び出しにだけ適用される。詳細: [公式 Hook types](https://kiro.dev/docs/hooks/types/)

**改善（8件）**:
- 🇩🇪 **ヨーロッパ（フランクフルト）のクラウドセッション**: ヨーロッパ（フランクフルト）の Kiro プロファイルが、クラウドセッションを作成し接続できる
- 🧠 **メモリの 4 つの選択**: V3 のセッションで、`/memories` の設定が、以前の `read & write`・`read only`・`off` のレベルと別の自動更新のチェックボックスの代わりに、「Use and create automatically」「Use and create when asked」「Use but don't create」「Off」の 4 つを示す（3.5.0 でレベル 3 つとチェックボックスに戻った） 詳細: [公式 Memory](https://kiro.dev/docs/memory/)
- ▶ **クラウドセッションをヘッドレスで再開**: `--cloud --resume` が、`--no-interactive` の実行でも最新のクラウドセッションを続け、ないときは終了コード 1 で終わる 詳細: [公式 Headless mode](https://kiro.dev/docs/cli/headless/#cloud-sessions-in-v3)
- 📄 **クラウドのヘッドレス実行のローカル `mcp.json`**: `--no-interactive --cloud` の実行が、ローカルの `mcp.json` の有効なサーバーのうち、クラウドセッションがクラウドの設定を使うため使われないものの数を伝える
- 📚 **クラウドの `/knowledge` のパス**: クラウドの `/knowledge add` と `/knowledge update` が、索引するパスがクラウドのサンドボックスの中だと伝える
- 🙈 **クラウドセッションが実行できないものを隠す**: `/permissions` や `/chat save` のように、クラウドセッションが実行できない機能のコマンド・サブコマンド・ヒントを、`/` メニュー・Tab 補完・`/help` から外す。`/sandbox` のようにそれでも打つと、何も起きないか入力がモデルに送られるのではなく、動かない理由を示す 詳細: [公式 Cloud sessions](https://kiro.dev/docs/cloud-sessions/#cli)
- ⌨ **クラウドセッションで `Ctrl+C` を 2 回**: `Ctrl+C` を 2 回押すと、`/quit` と同様に、エージェントが作業を続けるかを尋ねる。2 秒以内の 3 回目で、エージェントを動かしたまま終了する
- ⏳ **`/effort` の通知なし**: `/effort` が実行時に非推奨の通知を出さなくなった。引数なしの `/effort` は、引き続き `/model` の Effort 設定を開く

**バグ修正（26件）**:
- 新しい `--no-interactive` のセッションが、プロンプトがモデルのコンテキストウィンドウに収まらないとき、要約や切り詰めたコピーで答えず、終了コード 1 で失敗する
- 起動時に、Kiro CLI の起動中に別のツールが作った `cli.json` を置き換えない
- 現在のエージェントのハーネスが `/guide` を提供しないとき、`/help` が `/guide` を勧めない
- V3 のヘッドレス実行が、エラーを `2>&1` で標準出力に合流させても、途中で終わらない
- ターンが compaction の結果なしで終わったあとも、「Compacting conversation...」が画面に残らない
- リクエストがモデルのコンテキストウィンドウを超えたとき、エージェントがターンを失敗させず回復する
- `/compact` のあと、コンテキストの使用状況の表示が更新される
- `file_search` が、大きなツリーで固まらず、30 秒で止まって部分的な結果を返す
- エージェント設定の `oauth` 設定を持つ MCP サーバーが、その設定を保ち、サインインできる
- 検索ツールが、入れ子の `.gitignore` のルールを守る。先頭や途中に `/` を持つルールは、そのフォルダから適用される
- 検索ツールが、ホームフォルダ、それを含むフォルダ、`/` のスキャンを拒否する
- `/tangent` から戻ると、`Cancelled` ではなく回答を含む会話全体を再描画する
- fullscreen で、`/rewind` がフォークした会話の上に古いターンを表示しない
- `/goal` が、Workflows をオンにしなくても動く
- `--list-sessions` が、クラウドセッションを、このディレクトリのセッションのあとの別のグループに一覧する
- 再開するセッションがないとき、`--resume` がそう伝える。stderr だけでなくターミナル UI にも表示する
- リポジトリのないクラウドセッションが、プロンプトが名指す `./` と `../` のファイルを、現在のディレクトリから読んで添付する
- V3 のセッションで、不明な `--resume-id` が、その ID で空のローカルセッションを開かず、エラーで止まる
- V3 の MCP サーバーが、トップレベルの `oauthScopes` が未設定のとき、`oauth.oauthScopes` または `oauth.scopes` の入れ子の OAuth スコープを守る
- V3 の MCP サーバーが、接続のタイムアウト `timeoutMs` を守る
- macOS のサンドボックスのコマンドと MCP サーバーが、POSIX セマフォを使える
- `/memories` の設定が、組み込みの既定ではなく、`KIRO_DEFAULT_SETTINGS` のファイルが設定するメモリの既定を示す
- エージェントモニターの出力が、ペインが縮んでも最新の内容にとどまる
- fullscreen で、末尾へ戻るピルが、長い会話でも新しいメッセージの件数を正しく保つ
- 検索中にフォルダがシンボリックリンクに差し替えられたとき、`@` のファイルの候補を取り下げる
- ファイルの読み取りが失敗したとき、ホームフォルダのパスとして承認なしに再試行しない

**📖 詳細解説**: [57. v3.4〜v3.8 新機能](../01_features/57_v34NewFeatures.md)

**出典**: [公式 Changelog v3.4](https://kiro.dev/changelog/cli/3-4/)

**注記**: 公式は 35 項目（主要節 1／Improvements 8／Fixes 26）です。実機 3.8.0 の CLI 内蔵 changelog は 3.4.0 を保持しないため、公式のみを出典としています。本文で V2 または V3 と明記していない修正の一部が V2 専用か両対応かは**未確認**です。

---

### v3.3.0 CLI（2026-11-12）

**主要な変更**: `/copy N` と `/copy last N` で、以前の回答や直近のメッセージをコピーできるようになった。自動 compaction を始めるコンテキスト使用率を `/settings` の **Compaction** で選べる。サブエージェントのタスクがエージェントモニターに表示される。V2 エージェントを V3 へアップグレードするときに、許可ルールが広がらなくなった。

**機能追加（2件）**:
- 📋 **`/copy N`・`/copy last N`**: `/copy` は従来どおり最新の回答をコピーする。`/copy N` は N 番目に新しい回答（`/copy 2` は 1 つ前の回答）、`/copy last N` は直近 N 件のメッセージを古い順にコピーする。プロンプトは `**You:**`、回答は `**Kiro:**` のラベルが付き、ツール呼び出しをはさんだ 1 つの回答は 1 件と数える。会話全体は `/transcript` を使う。詳細: [公式 Slash commands の `/copy`](https://kiro.dev/docs/reference/slash-commands/)
- 🗜 **自動 compaction の開始点を選ぶ**: V3 セッションで `/settings` の **Compaction** を開くと、現在のセッションの閾値（古い履歴を要約するコンテキスト使用率）を確認し、グローバルの既定を設定できる。値は `compaction.autoCompactionThreshold` に保存され、次に開始・読み込みするセッションに適用される。ワークスペースの `cli.json` で上書きできる。同じ画面で自動 compaction のオン・オフも切り替える。詳細: [公式 Settings](https://kiro.dev/docs/reference/settings/)

**改善（4件）**:
- 👀 **サブエージェントのタスクを表示**: サブエージェントに渡されたタスクが、インラインのサブエージェントパネルと `Ctrl+G` のモニターで読める。モニターはサブエージェントの最終回答も示す。
- 🔧 **`/model` の操作**: `Tab`・`Shift+Tab` でモデル一覧とモデル設定のパネルを行き来する。一覧の先頭で `Up` を押すと検索・並べ替え・編集の操作に移り、`Down` か `Esc` で一覧に戻る。
- 🔒 **エージェントのアップグレード後も許可ルールを広げない**: V2 エージェントを V3 へアップグレードするとき、どの glob にも正確に対応しない `allowedCommands` と `web_fetch.trusted` の正規表現は、より広い glob にせず、`unconvertible-pattern` の警告とともに削除する。その結果、V3 は正規表現が許可していた操作の前に承認を尋ねる。書き直し方は `kiro-cli agent upgrade` と `/upgrade-agent diagnostics` に表示される。
- 🔄 **停止したワークフローセッションの再読み込み**: 停止したワークフローのセッションが、エージェントの再起動後に、メッセージを再送せずに再読み込みされる。

**バグ修正（11件）**:
- V3 の `--no-interactive` の実行が、選んだモデルについて `chat.modelDefaults` に保存された effort を適用する
- ローカル V3 の `--resume` と `--no-interactive --resume` が、新しい空のローカルセッションではなく、会話のある最新のセッションを開く
- V3 の `--no-interactive` で、`--trust-tools` が V3 のツール ID に加えて V2 のツール名、`@server`・`@server/tool`・`@builtin`、`*`・`?` のパターンを受け付ける。V2 の実行は、シェルツールの名前として `run_command` と `execute_pwsh` を受け付ける
- `/memories` が、別の記録を選んだあとに前の記録の読み取りエラーを表示しない
- `/model fallback` と `/model edit` のページが検索行にラベルを付け、カーソルが画面の端に来ない
- 完了した `/goal` が、代わりに開始した goal の状態を消さない
- 音声録音のキャンセルが、別の録音の文字起こしを破棄しない
- マウスのキャプチャがオンの fullscreen のドラッグ選択で、クリップボードのツールが成功したときだけ「Copied」と表示し、そうでなければ選択がシステムのクリップボードに届かなかったと表示する
- セッションを切り替えても、最新の会話が自分のツールとコンテキストのパネルにつながったままになる
- エージェントが途中で打ち切った検索結果が、Grep のツール行で、余分なファイルではなく打ち切りとして表示される
- `/sessions` と `/copy` のヒントがプロンプトの下に表示されない

**📖 詳細解説**: [56. v3.1〜v3.3 新機能](../01_features/56_v33NewFeatures.md)

**出典**: [公式 Changelog v3.3](https://kiro.dev/changelog/cli/3-3/)、`kiro-cli version --changelog=3.3.0`

**注記**: 公式は 17 項目（主要節 2／Improvements 4／Fixes 11）で、CLI 内蔵 changelog（実機 3.3.0）は 18 項目（Added 4／Changed 2／Fixed 10／removed 1／security 1）です。内蔵は `/copy N` と `/copy last N` を別の項目に分け、許可ルールの縮小を security、ヒントの非表示を removed に分類しています。公式は、前者を Improvements、後者を Fixes に分類しています。

---

### v3.2.1 CLI（2026-11-11）

**主要な変更**: **Output details** がすべての利用者に提供され、ツール呼び出しの詳細を 1 行から全出力まで `/settings` で選べるようになった。ディスプレイのない Linux でのサインイン、Identity Center のフラグ付きのサインイン、`/model fallback` の設定に関する修正を含む。

**改善（3件）**:
- 🎛 **Output details**: `/settings` の **Output details**、または `/settings output-details` で、ツール呼び出しの詳細の量を選ぶ。`collapsed`・`lean`・`default`・`full` のプリセットを選ぶか、ツールの引数・推論・出力フィルタ・サブエージェントの詳細・切り詰めを個別に設定する。thinking の表示は `/settings display` ではなくここへ移った。詳細: [公式 Terminal UI](https://kiro.dev/docs/cli/terminal-ui/)
- 🧩 **ツール呼び出しの見た目の統一**: shell・検索・汎用のツール出力がツール呼び出しの隅にぶら下がる形で表示され、`read` の呼び出しは返したファイルの行を示し、完了したツール呼び出しが 2 件以上続くと 1 つの要約行にたたまれて `Ctrl+O` で展開できる。ファイル書き込みの承認は上限付きのプレビューではなく差分の全体を示し、完了した検索はスクロールバックに結果の件数を残してファイル名を並べない。
- 👻 **起動画面**: ワークスペースの信頼と trust-all の画面が、チャットのホームと同じ大きさの Kiro の ghost を表示する。

**バグ修正（14件）**:
- `/model fallback` の設定が現在のエージェントで機能する
- `/tools` が、MCP のツールをオンデマンドで読み込む組み込みの補助ツールを一覧に出さない（MCP のツール自体は一覧に残る）
- サインアウト中でターミナルのない `kiro-cli chat` が、サインインを始めず、サインインの案内を表示する
- グラフィカルなセッションのない Linux で、ターミナルの `kiro-cli login` がデバイスフローを使い、コードと URL を表示する
- `kiro-cli login --license pro` に `--identity-provider` と `--region` を付けると、「No region was given」で失敗せず、その Identity Center インスタンスにサインインする
- 長時間動くセッションで権限ファイルが変わったとき、エージェントが数秒止まらない
- セッションを再読み込みしても、権限の承認カードが詳細を保つ
- 会話が要約されたあとも、セッションで読み込んだスキルが使える
- Workflows がオフのとき、`/goal` などのワークフローのコマンドが、テキストをプロンプトとしてモデルに送らず、オンにする方法を案内する
- 却下したワークフローの計画がメインチャットに残る
- spec のタスクを番号で頼むと、正しいタスクが見つかる
- ripgrep が検索の一部でエラーを報告しても、ファイル検索が結果を保つ
- Windows のネットワークドライブ上の設定ファイルが、ライブリロードを保つ
- 新しい版の初回起動で、ようこそ画面の上に「Preparing V3...」の行が残らない

**📖 詳細解説**: [56. v3.1〜v3.3 新機能](../01_features/56_v33NewFeatures.md)

**出典**: [公式 Changelog v3.2.1（専用ページ）](https://kiro.dev/changelog/cli/3-2-1/)、[公式 Changelog v3.2（Patches 節）](https://kiro.dev/changelog/cli/3-2/)、`kiro-cli version --changelog=3.2.1`

**注記**: 公式の専用ページは 17 項目（Improvements 3／Fixes 14）、CLI 内蔵 changelog（実機 3.3.0 が保持）は 22 項目（Added 1／Changed 7／Fixed 14）です。内蔵は、Output details の追加、thinking の移動、ツール呼び出しの見た目の変更（5 項目）、起動画面の変更を別々の項目に分けているため、公式の Improvements 3 項目が内蔵の 8 項目に対応します。Fixed の 14 項目は両者で内容が対応します。公式の系列ページ `3-2/` の Patches 節は、v3.2.1 を題名（Output Details and Sign-In Fixes）だけで掲載しています。

---

### v3.2.0 CLI（2026-11-10）

**主要な変更**: 端末に収まらない幅広い Mermaid 図を専用の画面で開く全画面ビューアが加わった。OAuth の設定なしで、より多くの MCP サーバーにサインインできる。反復回数を使い切ったワークフローのループを、あと 1 回進めるか完了にできる。

**機能追加（2件）**:
- 📊 **幅広い図を専用の画面で開く**: 対応する Mermaid 図が端末に収まらないとき、ソースと通知、プロンプトの上の入口を表示する。`Ctrl+]` または `/diagram` で、最新の幅広い図を全幅の専用画面で開く。矢印キーとマウスホイールで動かし、`Tab` で古い図へ進み、`Esc` で下書きを保ったままチャットに戻る。キーは `chat.keybindings.viewDiagram` で変える。詳細: [公式 Terminal UI](https://kiro.dev/docs/cli/terminal-ui/)
- 🔑 **クライアント登録なしで MCP サーバーにサインイン**: Tableau のホスト型 MCP のように、Client ID Metadata Documents に対応し、動的クライアント登録を提供しないサーバーへ、Kiro が自身のホスト型クライアントメタデータドキュメントでサインインする。設定に `oauth` ブロックは要らない。動的クライアント登録を提供するサーバーは従来どおりそれを使い、設定済みの `clientId` と `clientMetadataUrl` は引き続き優先される。詳細: [公式 MCP configuration](https://kiro.dev/docs/mcp/configuration/)

**改善（4件）**:
- 🔁 **反復の上限に達したワークフローのループ**: 反復回数を使い切って一時停止したループが、ワークフローモニターと一時停止した行の下に、あと 1 回反復するか、ループを完了にして実行を続けるかの 2 つの選択肢を示す。
- 🤖 **autonomous モードのワークフロー**: autonomous モードでワークフローを頼むと、依頼を渡さずに、そのモードではワークフローが動かないと伝える。
- 🔍 **ファイル検索とシンボリックリンク**: ファイル検索がシンボリックリンクをたどらなくなり、壊れたリンクやループで遅くならず、無視されるフォルダへのリンク経由でしか届かないファイルは一覧に出ない。
- 🔒 **`XDG_CONFIG_HOME`・`HOME` の接頭辞の承認**: V2 エージェントハーネスで、`XDG_CONFIG_HOME` や `HOME` を接頭辞に付けた shell コマンドが、読み取り専用のコマンドを自動で許可していても、実行前に承認を求める。

**バグ修正（15件）**:
- カスタムエージェントで途中停止したあと、次のプロンプトで、停止したタスクを続けない
- 同梱ワークフローのステップが、要求するモデルを使えないとき、別のモデルで動く
- 大きなツール出力が `/rewind` や `/tangent` のあともエージェントに読める
- すべての spec タスクを実行するとき、サブエージェントがターン上限で止まったタスクを完了にしない
- V2 エージェントハーネスで、要約を渡したサブエージェントに、ターンを終えるよう伝え、要約ツールを呼び続けない
- `UserPromptSubmit` Hook がプロンプトに加えた指示が、`/tangent` や `/rewind` でセッションを分岐しても残る
- 別のプログラムで開いているセッションが、2 つ目の Kiro のプロセスからのプロンプトを断り、保持しているプログラムを示す。両者が 1 つの transcript に書き込まない
- V3 が、エージェント設定で宣言された、変わっていないナレッジベースを更新のたびに作り直さない
- 大きなファイル書き込みなど長いツール引数の受信中に、エージェントが止まらない
- `kiro-cli acp` を通して動かすエディタとツールが、Kiro CLI のセッションと同じ OS と作業ディレクトリのコンテキストをエージェントに渡す
- `kiro-cli chat --help` と `kiro-cli acp --help` が、動く環境では V3 を既定のハーネスとし、V2 がまだ適用される場所を示す
- `kiro-cli acp` が、認識しない `acp.agentEngine` の値を無視するとき、stderr に警告する
- fullscreen で、展開した `/context` の表示が、ファイル一覧が画面より高いとき、矢印キーでスクロールする
- spec の生成カードと review 画面が、spec ファイルのエスケープシーケンスを出力しない
- Windows で、PowerShell が失敗またはタイムアウトしても MCP サインイン URL の `/copy` と `Ctrl+Y` がクリップボードにコピーし、Windows と Linux のドラッグ選択のコピーが、1 つのツールがエラーで終わると次のクリップボードのツールを試す

**📖 詳細解説**: [56. v3.1〜v3.3 新機能](../01_features/56_v33NewFeatures.md)

**出典**: [公式 Changelog v3.2](https://kiro.dev/changelog/cli/3-2/)

**注記**: 実機 3.3.0 は v3.2.0 の CLI 内蔵 changelog を保持しないため、公式のみを出典としています。公式の項目のうち V2 エージェントハーネスに限ると書かれているものは、その旨を本文に残しています。

---

### v3.1.0 CLI（2026-11-05）

**主要な変更**: 会話の compaction の前後で動く `PreCompact`・`PostCompact` Hook が加わった。セッションが使ったクレジットを `/usage`・ステータス行・ワークフローのステップ行に表示する。環境の既定設定を配布する `KIRO_DEFAULT_SETTINGS`、任意のセッション要約、サブエージェントによる親の Memory の読み取りも加わった。レンダリング、サブエージェント、ワークフロー、ヘッドレスの修正を多数含む。

**機能追加（2件）**:
- 🪝 **compaction の前後で Hook を動かす**: CLI V3 のセッションで、`PreCompact` Hook が手動または自動の compaction の前に動き、compaction を拒否できる。`PostCompact` Hook は compaction の後に動き、要約を受け取る。古い履歴を要約する前に会話のコピーを保存する、compaction が終わったあとに要約を保管・確認する、といった使い方ができる。詳細: [公式 Hook types](https://kiro.dev/docs/hooks/types/)
  - ※v3.9.0 で、`PreCompact`・`PostCompact` Hook の `matcher` が compaction の理由（`/compact` の `manual` など）を選ぶようになりました。それより前の版は `matcher` を無視していました（→ [v3.9.0](#v390-cli2026-12-07)）。
- 💳 **セッションのクレジットを見ながら作業する**: `/usage` がセッションの使ったクレジットを示す。`/settings display` の任意の **Session credits** セグメントをオンにすると、ステータス行にその合計を出し続ける。ワークフローモニターは、各ステップ行にそのステップが使ったクレジットを示す。詳細: [公式 Slash commands の `/usage`](https://kiro.dev/docs/reference/slash-commands/)

**改善（10件）**:
- ⚙ **環境の既定設定**: macOS と Linux で、`KIRO_DEFAULT_SETTINGS` に root 所有の設定ファイルの絶対パスを設定すると、その値が最も低い層として適用され、利用者自身の `cli.json` が上書きする。詳細: [公式 Settings](https://kiro.dev/docs/reference/settings/)
- 💬 **Session recap**: `/settings` > Features の Session recap、または `chat.enableSessionRecap` をオンにすると、数秒の待機後にプロンプトの上に短い要約を表示する。要約ごとに追加のモデル呼び出しが発生し、クレジットを使う。（v3.6.0 で挙動が変わった: 3 分離れたあとに作られ、再起動は不要。→ [v3.6.0](#v360-cli2026-11-23)）
- 🧠 **サブエージェントが親の Memory を読む**: サブエージェントは、自分を呼び出したエージェントの memories を読める。追加・変更・削除はできない。
- 🔑 **プロンプトを失わずにサインインを案内**: Kiro がサインインのトークンを得られないとき、プロンプトを断ってサインインの案内を表示し、プロンプトをセッションに保存しない。
- 📏 **エージェントのリソースの上限**: エージェントの `file://` リソースは 32 ファイル、100,000 文字までで、大きなファイルは切り詰めるか読み飛ばす。
- 🔔 **通知を 1 行に集約**: 通知が緊急度の高い順に 1 行に並び、`+N waiting` の件数を示す。警告とエラーは、キー操作で閉じるまで画面に残る。
- 🤫 **起動時の表示を静かに**: クラウド設定・learnings・Steering の起動時の取得が、ツールカードを出さなくなった。クラウド設定は、読み込みの成功時と失敗時に短い通知を示す。
- 🌐 **Web ページを Markdown で取得**: `web_fetch` がサイトに Markdown を要求し、ドキュメントのコードブロックとリンクが残る。
- 🔐 **MCP の状態を所有者のみに**: macOS と Linux で、リモート MCP の登録・認証情報のファイルが、利用者のみが読み書きでき、新しい認証情報のフォルダは所有者のみの権限で作られる。
- 🔒 **リダイレクトした `git` の承認**: V2 エージェントハーネスで、`GIT_DIR` や `GIT_WORK_TREE` を接頭辞に付けた `git` コマンドが、実行前に承認を求める。

**バグ修正（41件）**:
- 構造化コンテンツを返す MCP ツールの結果が、テキストがそれを反映していない限り、追加の JSON ブロックとして含まれる
- ホームディレクトリから `kiro-cli acp` を始めたとき、グローバルの Skills が読み込まれる
- `/agent swap kiro_default` がデフォルトのエージェントに切り替える
- 回答の 1 行が、まれに欠けたり繰り返されたりしない
- サブエージェントの実行中に送ったメッセージが、サブエージェントが読んだあとに待ち行列のトレイから消える
- 応答のない接続のプロンプトが 90 秒間再試行される
- ターン上限で止まったサブエージェントが、未完了の作業を報告し、そのカードが止まった理由を示す
- トークンエンドポイントの障害が、MCP ツールの呼び出しを失敗させても、MCP サーバーのサインインを保つ
- 出力トークンの上限やステップの上限で打ち切られたターンが、早く止まったと示す
- `/context show` が、読み込めなかった `skill://` ファイルを一覧に出す
- 512 MiB を超えるセッションが開く
- `SHELL` が未設定でも、`bash` があれば shell コマンドが `bash` で動く
- セッションを始めても、動いている別のセッションのログを削除しない
- `str_replace` が `$$` と `$&` をそのまま書く
- サブエージェントが自分の `file://` リソースを読み込む
- ワークフローの終了時に送ったプロンプトが捨てられない
- spec のタスクの実行が、property-based testing の結果を、承認を求めずに記録する
- ワークフローの実行が、チェックアウト中のブランチに着地する
- `kiro-cli agent upgrade` と `/upgrade-agent` が、エージェントが V3 の提供しないツール（`todo_list` など）を使うとき警告する
- スクロールバックのツールカードが、古い `ctrl+o to toggle` のヒントを表示しない
- ツール呼び出しのあとの空のモデル応答が、ターンを終わらせる
- あとのプロファイル確認が失敗しても、組織の利用者に MCP と Web ツールがオンのままになる
- spec の「Run required tasks」が、必須のタスクをすべて終える
- 入力を待つ shell コマンドが、すぐに EOF を受け取る
- Mermaid のシーケンス図が、複数行のラベル、分岐、非同期の矢印、`rect` の領域を描画する
- `kiro-cli agent validate` が、エージェント設定が不正または見つからないとき、0 以外で終了する
- 壊れたナレッジベースの一覧が、セッションやサブエージェントの起動を妨げない
- 隔離された AWS リージョンで、エージェントのリクエストが正しいサービスホストに届く
- 終了コード 2 の `PreToolUse` Hook が、理由を示さなくてもツール呼び出しをブロックする
- Windows で shell コマンドを止めると、そのコマンドが起動したプロセスも止まる
- サブエージェントのナレッジベースが、エージェントのファイルが変わったときに更新される
- 端末のサイズを変えても、チャットが空白になったり古い幅で描かれたりしない
- スクロールバックしているとき、幅が変わっても、読んでいた行が見える位置に残る
- フッターのセッションクレジットの合計が、セッションを開き直してもリセットされない
- `--no-interactive` の実行と `kiro-cli acp` が、stderr に `[INFO]` の起動行を出さない
- `--no-interactive` の出力で、ツール呼び出しのあとのテキストが新しい行から始まる
- クラウドセッションに対応しないリージョンで、クラウドセッションが利用不可と表示される
- 保存中のクラッシュのあとにセッションを開き直しても、次の履歴エントリが保たれる
- `web_fetch` が、10 MB の上限を超えるページを大きすぎると報告する
- 結果のない `web_search` が、プロバイダーのメッセージを表示する
- fullscreen のチャットで、ツール出力を展開・折りたたみしても、同じ画面の行に留まる

**📖 詳細解説**: [56. v3.1〜v3.3 新機能](../01_features/56_v33NewFeatures.md)

**出典**: [公式 Changelog v3.1](https://kiro.dev/changelog/cli/3-1/)

**注記**: 実機 3.3.0 は v3.1.0 の CLI 内蔵 changelog を保持しないため、公式のみを出典としています。項目の数は公式の分類（主要節 2／Improvements 10／Fixes 41）で、合計 53 項目です。

---

### v3.0.0 CLI（2026-11-03）

**主要な変更**: **V3 が、動作する環境の対話型セッションの既定のエージェントハーネスになった**。V2 の利用者には、既定を適用する前に確認する。Kiro CLI は単一のスタンドアロンの `kiro-cli` バイナリになり、Classic インターフェース、デスクトップアプリ、インラインのオートコンプリートが廃止された。

**破壊的変更と既定の変更（2件）**:
- ⚠ **Classic インターフェース・デスクトップアプリ・オートコンプリートの廃止（Breaking changes）**:
  - **Classic インターフェース**: Classic（V1）の対話型の体験は動かない。コマンド・エイリアス・設定がまだ Classic を選んでいるときは、チャットの開始時に **Continue with V3** が提示され、スクリプトは選択を無視する。V2 エージェントを使い続けるには `kiro-cli --v2` を実行する
  - **デスクトップアプリ**: Kiro CLI はデスクトップアプリを同梱しなくなった。macOS のデスクトップアプリは、次の更新確認でスタンドアロンの `kiro-cli` に切り替わる。再インストールや導入方法の変更は、公式の「Moving from the Kiro CLI desktop app」を参照
  - **オートコンプリートとインライン提案**: デスクトップアプリとともに廃止され、スタンドアロンの代替はない。`autocomplete`・`inline`・`translate`・`theme`・`dashboard` のコマンドは使えず、スクリプトから削除する。`kiro-cli doctor` を実行すると `kiro-cli diagnostic` または `kiro-cli issue` を案内する
- 🚀 **V3 を既定で開始**: `--v3` は不要になった。
  - **対話型**: 新規セッションは V3 で始まる。すでに V2 を使っている場合は、先に確認される
  - **ヘッドレス**: 既定では、`--trust-all-tools` を使うスクリプトが V3 で始まり、ほかのスクリプトは V2 のまま
  - **ACP**: 既定では、新しいクライアントが V3 で始まり、既存のクライアントは、すでに対応していない限り V2 のまま
  - V2 形式のままのカスタムエージェントは、オフにしない限り Kiro がアップグレードする。V3 は、クラウドセッション（切断後に `/sessions` から再開）、Memory、Approve for me、`/sandbox`、`/autonomous on`、実行前に計画を示す Workflows（`/settings` > **Features** でオン）を提供する

**📖 詳細解説**: [55. v3.0 新機能](../01_features/55_v30NewFeatures.md)、[09. Kiro CLI v3](../09_v3/README.md)

**出典**: [公式 Changelog v3.0](https://kiro.dev/changelog/cli/3-0/)、[公式 Upgrade from CLI 2.x](https://kiro.dev/docs/cli/v3/)、[公式 Choose an agent harness](https://kiro.dev/docs/cli/agent-harness/)

**注記**: 実機 3.3.0 は v3.0.0 の CLI 内蔵 changelog を保持しないため、公式のみを出典としています。公式の本文は、主要な変更の説明に加えて、Breaking changes と Start on V3 by default の 2 節を載せており、項目数はこの 2 節です。公式の Changelog に載っていない V3 の既定化の詳細（起動時の選択プロンプトの答え、ヘッドレスと ACP の例外、古い glibc の Linux）は、公式ドキュメント（Choose an agent harness、Page updated: 2026-11-03）によります。

---

### v2.37.1 CLI（2026-10-31）

**主要な変更**: 起動時の通知、エージェントの welcome 行、What's new の見た目を整え、fullscreen のスクロールボタンがホバーで変化するようになった。[V3] は、出力上限で打ち切られた回答の案内、アイドル時の CPU 使用の低下、更新後もサインインが維持される修正を含む。

**項目（5件）**:
- 🎨 起動時の通知、エージェントの welcome 行、What's new が、題名と詳細を分けて表示するようになった。V3 の welcome 画面は、ドキュメントへのリンクとコマンドを題名の下にまとめ、起動時のヒントを表示しない。
- 🖱 `/fullscreen` の「最下部へ戻る」ボタンが、ホバーで見た目を変え、新しいメッセージが届くとドットが緑になる。
- ✂ [V3] 回答がモデルの出力上限で打ち切られたとき、その旨を表示し、Kiro に続きを頼むよう案内する。
- ⚡ macOS と Linux で、アイドル状態の V3 セッションの CPU 使用が減った。
- 🔐 [V3] この版で開始した V3 セッションは、その後の Kiro CLI の更新後もサインインが維持される。

**📖 詳細解説**: [54. v2.35〜v2.37 新機能](../01_features/54_v237NewFeatures.md)

**出典**: [公式 Changelog v2.37（Patches 節）](https://kiro.dev/changelog/cli/2-37/)、`kiro-cli version --changelog=2.37.1`

**注記**: 公式の Patches 節は、v2.37.1 の 5 項目を、分類を付けずに掲載しています（専用ページ `https://kiro.dev/changelog/cli/2-37-1/` は 404）。CLI 内蔵 changelog（実機 2.37.1。Changed 3／Fixed 1 の 4 項目）は、公式にある「V3 のサインインが更新後も維持される」を含みません。ほかの 4 項目は内容が対応しますが、内蔵は fullscreen のボタンを「濃い塗りで、ホバーで明るくなり、新しいメッセージでドットが緑になる」、CPU の項目を「エンジンのプロセスツリーを追跡する CPU 使用が大幅に減る」と表現しています。公式は「ホバーで見た目が変わる」「CPU 使用が減る」と書いているため、公式の記述に合わせました。`[V3]` の表記がない項目（起動時の通知の見た目、fullscreen のボタン）が V2 専用か両対応かは changelog に記載がなく**未確認**です。

---

### v2.37.0 CLI（2026-10-30）

**主要な変更**: V3 セッションの開始時に、V2 形式のエージェントを自動でアップグレードする動作が既定で有効になった。ターミナル認証を宣言する ACP クライアントが、ターミナルから Kiro にサインインできるようになった。Mermaid のノードの形状と入れ子の subgraph の描画、同梱ランタイムの展開先を選ぶ `KIRO_RUNTIME_DIR`、[V3] の承認プロンプトの整理も含む。fullscreen のスクロールとクリック位置、Homebrew の更新案内に関する修正も含む。

**機能追加（2件）**:
- 🔄 **[V3] V2 エージェントを V3 の起動時に既定で自動アップグレード**: V3 セッションの開始時に、V2 形式のエージェントを V3 形式へアップグレードする。`chat.enableAutoAgentUpgrade` が未設定なら起動時の移行が有効になり、明示的な `false` は無効のまま。ワークスペースとグローバルのエージェントのディレクトリ（`KIRO_AGENT_CONFIG_DIR` を設定している場合はそのディレクトリ）を対象とし、各エージェントのファイルを `.json.bak` のバックアップを保存してから書き換える。V2 のままにするには `kiro-cli settings chat.enableAutoAgentUpgrade false` を実行する。その場合、対話型の V3 の起動では、まだアップグレードが必要なエージェントの数を示す通知が表示される。詳細: [公式 Upgrade agent configs](https://kiro.dev/docs/cli/v3/upgrade-agent/)
- 🔑 **ACP クライアントから Kiro にサインイン**: `kiro-cli acp` がサインアウト状態で起動したとき、ターミナル認証を宣言する ACP クライアントに **Log in to Kiro** の方法を提示し、ターミナルで `kiro-cli login` を実行する。サインインして再接続すると、エージェントがその認証情報で起動する。クライアントがターミナル認証を宣言しない場合は、`kiro-cli login` の実行を求める。サインインするまで、ほかのリクエストは認証が必要というエラーを返す。詳細: [公式 ACP の Sign in from an ACP client](https://kiro.dev/docs/cli/acp/#sign-in-from-an-acp-client)

**改善（6件）**:
- 🎨 **Mermaid 図の描画の強化**: フローチャートがノードの形状と種類の色を保ち、入れ子の subgraph をソースの表示ではなくグループの印付きで描画し、長いラベルを狭い端末に収める。詳細: [公式 Terminal UI の Mermaid diagrams](https://kiro.dev/docs/cli/terminal-ui/#mermaid-diagrams)
- 📁 **同梱ランタイムの展開先を選ぶ**: `KIRO_RUNTIME_DIR` に絶対パスを設定すると、Kiro の同梱ランタイムをホームディレクトリではなくそのパスへ展開する。詳細: [公式 CLI commands の環境変数](https://kiro.dev/docs/reference/cli-commands/)
- 🔄 **スクリプト内の V2 エージェント向けの案内**: V3 の `--no-interactive` の実行が、指定したエージェントが V2 形式であるために止まったとき、変換に使う `kiro-cli agent upgrade <directory>` コマンドを案内する。詳細: [公式 Exit codes](https://kiro.dev/docs/reference/exit-codes/)
- 🔐 **[V3] 承認プロンプトの短縮**: メインチャットの V3 の承認プロンプトは、複数行のコマンドの先頭の 1 行だけを表示する。`Ctrl+O` で残りを表示する。
- 🔐 **[V3] 承認ルールのページの明確化**: V3 の承認ルールのページは、スコープの選択肢を `s` のヒントとともに強調し、ツール全体の行が 1 回の呼び出しではなく Shell などのツール名を示す。
- 👻 **Kiro の ghost が画面に留まる**: Kiro の ghost が、待機中も本来の色を保ち、`/agent` のようなコマンドメニューや `/memories` のようなパネルが開いている間も、余地があればホーム画面に残る。

**バグ修正（6件）**:
- 🖥 fullscreen が、transcript が短いときや `Ctrl+L` の後でも、プロンプトを最下部の行に保つよう修正。
- 🖱 fullscreen でのクリック（最下部へ戻るボタンを含む）が、上の行が折り返されていても、クリックした行に当たるよう修正。
- 🖱 AWS CloudShell や古い tmux を動かす端末で、`/fullscreen` のマウスホイールによるスクロールが動くよう修正。
- 🔒 [V3] `/spec` のプロンプト、レビューコメント、`/spec view` の要約が、spec の本文にあるエスケープシーケンスを出力しないよう修正。
- 🔧 エージェントが見つからず止まった `--no-interactive` の実行が、別のエージェントにフォールバックしたと伝えず、`stopping (exit 4)` と表示するよう修正。
- 🍺 macOS で、`kiro-cli update` が `brew upgrade --cask kiro-cli` を案内するよう修正（cask は `--greedy` フラグなしでアップグレードできる）。

**📖 詳細解説**: [54. v2.35〜v2.37 新機能](../01_features/54_v237NewFeatures.md)

**出典**: [公式 Changelog v2.37](https://kiro.dev/changelog/cli/2-37/)、`kiro-cli version --changelog=2.37.0`

**注記**: 公式 Changelog は 14 項目（主要節 2／Improvements 6／Fixes 6）、CLI 内蔵 changelog（実機 2.37.1）は 18 項目（Added 2／Changed 7／Fixed 8／security 1）です。内容は対応し、件数と分類が異なります。内蔵は Mermaid を 3 項目（形状と色・入れ子のコンテナ・長いラベル）、Kiro の ghost を 2 項目（本来の色・ホーム画面に残る）、承認ルールのページを 2 項目（スコープの強調・ツール全体の行）に分けていますが、公式はそれぞれ 1 項目にまとめています（18 − 2 − 1 − 1 = 14）。分類も異なり、内蔵の Changed の「fullscreen がプロンプトを最下部に保つ」「`kiro-cli update` の案内」は公式の Fixes、内蔵の security の「`/spec` のエスケープシーケンス」は公式の Fixes の項目です。本サイトは公式を正として 14 項目を掲載しています。`[V3]` の表記がない次の項目は、V2 専用か両対応かが changelog に記載されていないため**未確認**です: 改善「Mermaid 図」「`KIRO_RUNTIME_DIR`」「ghost」、バグ修正「fullscreen のプロンプト位置・クリック位置・マウスホイール」「`--no-interactive` の `stopping (exit 4)`」「`kiro-cli update` の案内」。機能追加「ACP クライアントからのサインイン」は `kiro-cli acp` の動作として記載され、どのエンジンが対象かは changelog にありません。

---

### v2.36.0 CLI（2026-10-29）

**主要な変更**: 対話型の V3 セッションに **Approve for me** が加わり、Kiro が定型的な操作を代わりに承認する。シェルコマンドのサブコマンド単位の承認ルール、`kiro-cli agent upgrade` が出す権限の警告、`kiro-cli acp` のエンジンを選ぶ `acp.agentEngine` 設定も含む。

**機能追加（1件）**:
- ✅ **[V3] Approve for me**: 対話型の V3 セッションで、Kiro が定型的な操作を承認し、危険な操作をブロックし、判断できないときは尋ねる。既存の deny・ask・allow のルールが先に判定し、Approve for me はルールで決まらない操作だけを扱い、承認した各操作に **Approved for you** と表示する。`/permissions` の **Policies** で選ぶ（選択肢が表示される場合のみ）。詳細: [公式 V3 Permissions の Approve for me](https://kiro.dev/docs/permissions/#approve-for-me)

**改善（8件）**:
- ✋ **[V3] サブコマンドをプロンプトから承認**: `git stash pop` のような shell コマンドの承認を求められたとき、ルールの選択肢に、完全一致のコマンドと `git *` の間に `git stash *` が加わる。詳細: [公式 V3 Permissions の Approval rule tiers](https://kiro.dev/docs/cli/v3/permissions/#approval-rule-tiers)
- ⚠ **[V3] V3 のルールが V2 で許可されていたものをブロックするときの警告**: `kiro-cli agent upgrade` が、アップグレード後のルールが V2 で許可されていたものを拒否・非表示・承認要求にするときに警告し、結果の表にファイルごとの警告数を表示する。V3 セッションも、V2 で許可されていたものをルールがブロックするエージェントごとに、V2 へ戻る方法とともに、セッションにつき 1 回通知する。詳細: [公式 Upgrade agent configs](https://kiro.dev/docs/cli/v3/upgrade-agent/)
  - ※v3.10.0 で、`/upgrade-agent` で V2 からアップグレードしたエージェントは、V2 と同じ方法でファイルパスを照合するようになりました（→ [v3.10.0](#v3100-cli2026-12-08)）。
- 🔌 **`kiro-cli acp` のエンジンを選ぶ**: 新しい `acp.agentEngine` 設定が、ACP セッションのエンジンを `v1`・`v2`・`v3` から選ぶ。`--agent-engine` フラグが設定より優先され、どちらもなければ `kiro-cli acp` は `v2` で動く。詳細: [公式 ACP の Choose the engine](https://kiro.dev/docs/cli/acp/#choose-the-engine)
- 🛡 **git の設定を環境変数で変える shell コマンドは先に承認を求める**: V2 セッションで、`GIT_CONFIG_GLOBAL` のような環境変数で git の設定を変える shell コマンドが、実行前に承認を求めるようになった。
- 📋 **[V3] `/spec` の質問の明確化**: `/spec` の要件の質問が進捗の件数を表示し、分析が完了すると総数が確定する。
- 🐚 **[V3] shell カードを目的で題する**: ツールの reasoning と引数を表示する設定のとき、V3 の shell ツールカードが、モデルの説明を題名にし、その下にコマンドを表示する。それ以外のときは従来どおり。
- 🎨 **Mermaid の title と注記**: Mermaid 図が、`title:` と図全体の注記を、描画の上に表示する。
- 👻 **fullscreen で Kiro の ghost をクリック**: `/fullscreen` で Kiro のロゴの ghost をクリックすると、5 つのアニメーションの次が再生される。

**バグ修正（3件）**:
- 🔐 [V3] 承認プロンプトのルール行が、長いパスのファイル名を途中で切らずに保つよう修正。
- 🔌 非 ASCII の名前を持つ、利用できない MCP ツールを列挙するエージェント設定を、クラッシュせず読み込むよう修正。
- 🖥 折り返されたツールコマンドのインデントされた行が、狭い端末で空の行にならず、テキストを保つよう修正。

**📖 詳細解説**: [54. v2.35〜v2.37 新機能](../01_features/54_v237NewFeatures.md)

**出典**: [公式 Changelog v2.36](https://kiro.dev/changelog/cli/2-36/)

**注記**: 公式 Changelog は 12 項目（主要節 1／Improvements 8／Fixes 3）です。実機 2.37.1 は v2.36.0 の CLI 内蔵 changelog を保持しないため（`kiro-cli version --changelog=2.36.0` は内容を返さない）、公式のみを出典としています。`[V3]` の表記がない次の項目は、V2 専用か両対応かが changelog に記載されていないため**未確認**です: 改善「`acp.agentEngine`」「Mermaid の title と注記」「fullscreen の ghost」、バグ修正「MCP ツールの非 ASCII の名前」「折り返されたツールコマンドのインデント」。「git の設定を環境変数で変える shell コマンド」は V2 セッションの変更です。

---

### v2.35.2 CLI（2026-10-28）

**主要な変更**: autocomplete のデスクトップアプリの廃止を段階的に展開する。

**項目（1件）**:
- 🖥 autocomplete のデスクトップアプリの廃止を、段階的な展開として続ける。より多くの macOS のデスクトップアプリのインストールが、次の更新確認でスタンドアロンの Kiro CLI に切り替わり、元へ戻すコマンドを示す起動時の通知が表示される。

**出典**: [公式 Changelog v2.35（Patches 節）](https://kiro.dev/changelog/cli/2-35/)

**注記**: 公式の Patches 節は、v2.35.2 の 1 項目を掲載しています（専用ページ `https://kiro.dev/changelog/cli/2-35-2/` は 404）。実機 2.37.1 は v2.35.2 の CLI 内蔵 changelog を保持しないため、公式のみを出典としています。

---

### v2.35.1 CLI（2026-10-28）

**主要な変更**: 性能の改善を含むパッチ。

**項目（1件）**:
- ⚡ このパッチは、性能の改善を含む。

**出典**: [公式 Changelog v2.35（Patches 節）](https://kiro.dev/changelog/cli/2-35/)

**注記**: 公式の Patches 節は、v2.35.1 の 1 項目を掲載しています（専用ページ `https://kiro.dev/changelog/cli/2-35-1/` は 404）。改善の具体的な内容は公式に記載がありません。実機 2.37.1 は v2.35.1 の CLI 内蔵 changelog を保持しないため、公式のみを出典としています。

---

### v2.35.0 CLI（2026-10-27）

**主要な変更**: Kiro CLI が root または Administrator で起動したときに警告し、V3 セッションが組織の MCP と Web ツールの設定に従うようになった。fullscreen で長い回答から先頭のプロンプトへ戻る操作、レジストリが隠した MCP サーバーの V3 での表示も加わり、モデルフォールバック、セッションの再開、音声入力、MCP 接続の修正を含む。

**機能追加（2件）**:
- ⚠ **root／Administrator での起動の警告**: macOS と Linux で root として、Windows で Administrator としてセッションを開始すると、警告を表示する。ツール、shell コマンド、Hooks、MCP サーバーがその権限で動き、root 所有のファイルを作ったりシステムの設定を変えたりし得るため。警告は何もブロックしない。意図的に昇格した権限で実行する場合は、`kiro-cli settings app.warnOnElevatedPrivileges false` で警告を止める。詳細: [公式 Settings リファレンス](https://kiro.dev/docs/reference/settings/)
- 🏢 **[V3] 組織の MCP と Web ツールの設定に従う**: V3 セッションが、組織の Kiro 設定に従って、MCP サーバーと `web_search`・`web_fetch` ツールを有効・無効にする。

**改善（3件）**:
- 🖱 **fullscreen でプロンプトへ戻る**: TUI で長い回答までスクロールすると、最上行にその回答のプロンプトの最初の行が表示される。その行をクリックするとプロンプトへ戻る。詳細: [公式 Fullscreen](https://kiro.dev/docs/cli/fullscreen/)
- 🔌 **[V3] レジストリが隠した MCP サーバーを表示**: V3 の `/mcp` が、組織の MCP レジストリが隠した設定済みのサーバーを一覧し、レジストリが提供するサーバーを宣言する方法を説明する。詳細: [公式 MCP registry](https://kiro.dev/docs/mcp/registry/)
- 👻 **Kiro の ghost**: 元の Kiro の ghost が起動時に迎え、会話の中にも表示され続ける。

**バグ修正（10件）**:
- 🔄 V2 セッションで Auto を選んでいるときに、拒否された応答がターンを終わらせていたのを、ターンを再試行して別のモデルが答えられるよう修正。
- 🔄 V2 のモデルフォールバックが、拒否された応答にツール呼び出しが含まれるときに止まらないよう修正。
- 🔄 [V3] ツールの結果の直後にモデルが出力なしで拒否したとき、V3 セッションがループせずターンを終えるよう修正。
- 🔧 [V3] V2 のセッションを再開したとき、V3 がエージェント `default` が見つからないという警告を出したり、planner を落としたりしないよう修正。
- 🐧 [V3] Linux で、再起動後に V3 セッションを再開しても、セッションが別の端末で開かれているという報告をしないよう修正。
- ⏱ `/chat` または `--resume` が大きなセッション履歴を一覧するとき、タイムアウトを報告するまで 10 秒ではなく最大 30 秒待つよう修正。
- ⌨ 音声入力の「scratch that」のようなコマンドや Backspace の連打が、チャットのプロンプトと検索欄でテキストを削除するよう修正。
- 🔌 [V3] `kiro-cli mcp list` が、スキップされたレジストリのサーバーを有効と表示しないよう修正。
- 🔌 [V3] プロトコルの確認に HTTP 403 で答える HTTP の MCP サーバーに、V3 が失敗せず接続するよう修正。
- 📄 [V3] 要求されたオフセットがファイルの末尾を過ぎているとき、`read_file` ツールがファイルが存在しないと報告しないよう修正。

**📖 詳細解説**: [54. v2.35〜v2.37 新機能](../01_features/54_v237NewFeatures.md)

**出典**: [公式 Changelog v2.35](https://kiro.dev/changelog/cli/2-35/)

**注記**: 公式 Changelog は 15 項目（主要節 2／Improvements 3／Fixes 10）です。実機 2.37.1 は v2.35.0 の CLI 内蔵 changelog を保持しないため、公式のみを出典としています。`[V3]` の表記がない次の項目は、V2 専用か両対応かが changelog に記載されていないため**未確認**です: 機能追加「root／Administrator での起動の警告」、改善「fullscreen でプロンプトへ戻る」「ghost」、バグ修正「`/chat` と `--resume` の待ち時間」「音声入力のコマンドと Backspace」。バグ修正の 1 件目（Auto の再試行）と 2 件目（モデルフォールバック）は V2 セッションの変更です。

---

### v2.34.2 CLI（2026-10-26）

**主要な変更**: 対象となるすべてのユーザーに V3 の案内を表示する。

**項目（1件）**:
- 🔔 対象となるすべてのユーザーに、対話型の V2 チャットの開始時に V3 の案内を表示する。

**出典**: [公式 Changelog v2.34（Patches 節）](https://kiro.dev/changelog/cli/2-34/)

**注記**: 公式の Patches 節は、v2.34.2 の 1 項目を掲載しています（専用ページ `https://kiro.dev/changelog/cli/2-34-2/` は 404）。実機 2.37.1 は v2.34.2 の CLI 内蔵 changelog を保持しないため、公式のみを出典としています。「対象となる」ユーザーの条件は公式に記載がなく**未確認**です。

---

### v2.34.1 CLI（2026-10-26）

**主要な変更**: 空行を含む待ち行列のメッセージの数え方を修正。

**項目（1件）**:
- 🔧 空行を含む、待ち行列に入れたメッセージが、アクティビティトレイと Workflow モニターで、1 件の保留メッセージとして数えられ、表示される。

**出典**: [公式 Changelog v2.34（Patches 節）](https://kiro.dev/changelog/cli/2-34/)

**注記**: 公式の Patches 節は、v2.34.1 の 1 項目を掲載しています（専用ページ `https://kiro.dev/changelog/cli/2-34-1/` は 404）。実機 2.37.1 は v2.34.1 の CLI 内蔵 changelog を保持しないため、公式のみを出典としています。

---

### v2.34.0 CLI（2026-10-23）

**主要な変更**: [V3] のローカルセッションで MCP ツールがフォームやリンクで入力を求められるようになり、Workflow の計画承認に変更案を直接入力できるようになった。`/settings` の **Workflow use** で Workflow の起動方針を選べ、`/memories` から Memory を削除でき、`/model edit` で `/model` のピッカーに出すモデルを選べる。Workflow の再開、ヘッドレス実行の MCP サインイン、保存済みセッション、アクセシビリティ、HTTP の MCP サーバーのリダイレクトに関する修正も含む。

**機能追加（1件）**:
- 🔌 **[V3] MCP elicitation**: ローカルの V3 セッションで、MCP ツールが追加情報を必要とするとき、一時停止してフォームまたはリンクを表示する。必要な情報を入力する、別のページで操作を完了する、要求を拒否する、のいずれかができる。ツールは呼び出しをやり直さずに続行する。詳細: [公式 MCP usage](https://kiro.dev/docs/mcp/usage/#mcp-elicitation)

**改善（5件）**:
- ✏️ **[V3] Workflow の計画を開始前に修正**: V3 の Workflow の計画承認に、変更案を直接入力できる。Kiro は、どのステップも実行される前に計画を更新する。詳細: [公式 Workflows](https://kiro.dev/docs/workflows/#start-from-the-agent)
- 🧠 **[V3] CLI から Memory を削除**: `/memories` を開いて Memory を選び、`Ctrl+D` を押すと削除できる。詳細: [公式 Memory](https://kiro.dev/docs/memory/#review-what-kiro-remembers)
- 🧩 **表示するモデルを選ぶ**: `/model edit` で、使わないモデルを `/model` のピッカーから隠せる。隠したモデルも ID を指定すれば使える。詳細: [公式 Slash commands の `/model`](https://kiro.dev/docs/reference/slash-commands/#model)
- 🔄 **[V3] Workflow の起動方針（Workflow use）**: `/settings` の Features に新しい **Workflow use** 設定が加わった。**Only when asked**・**Only for large tasks**・**As much as possible** から、Kiro が Workflow を始める頻度を選ぶ。詳細: [公式 Settings](https://kiro.dev/docs/cli/chat/settings/#settings-features)
- 🔐 **[V3] ワークスペースを 1 回の起動だけ信頼**: V3 を `--trust-workspace` 付きで起動すると、選択を保存せずにワークスペースの信頼確認を省略できる。詳細: [公式 Permissions](https://kiro.dev/docs/permissions/#trust-a-workspace-in-kiro-cli)

**変更（4件）**:
- 🔐 **[V3] ツール承認の選択肢の順序**: V3 の承認は **Allow once** と **Deny once** を先頭に並べ、続いて許可または拒否のルールを保存する選択肢を並べる。
- 🗑️ **[V3] セッション削除の確認**: V3 のセッションダッシュボードが、セッションを削除する前に確認する。
- 🛡️ **[V3] 解析できない shell コマンドの拒否**: V3 は、解析できない shell コマンドを、承認を求めずに拒否する。
- 🔌 **[V3] サブエージェントの MCP の範囲**: V3 のサブエージェントは、親エージェントがインラインで宣言した MCP サーバーを受け取らなくなった。

**セキュリティ（1件）**:
- 🔒 **[V3] HTTP のリモート MCP サーバーのリダイレクト**: HTTP 経由のリモート MCP サーバーが、同一オリジンのリダイレクトだけに従う。

**バグ修正（17件）**:
- 🔧 エージェントがツール呼び出しの準備中に静かになったとき、画面が固まったように見えず `Working...` を表示するよう修正。
- 🔧 [V3] ヘッドレスモードが、エージェントの質問に答えたり、信頼されたツールを指定しない要求を承認したりしないよう修正。
- 🔌 [V3] ヘッドレスモードが、対話セッションで保存された MCP サインインを再利用するよう修正。
- 🔧 [V3] 保存済みセッションが多くても、`/sessions` が固まらずに開き、スクロールできるよう修正。
- 💳 エンタープライズの超過利用（overage）の状況と消費済みクレジットが `/usage` に表示されるよう修正。
- 🔄 [V3] Workflow が、再起動後に再計画や完了済みステップの繰り返しをせず、続きから再開するよう修正。
- 🧠 V2 の Rust エンジンと V3 が、モデルの拒否の後も部分的な返信を保持するよう修正。フォールバックモデルは、プロンプトにもう一度答えるのではなく、その続きから返信する。
- 🎨 `chat.allowIcons` が off のとき、端末が罫線文字とブロック文字を使わず、矢印キーを単語として読み上げるよう修正。
- 🎨 チャット内の Mermaid 図が、生の HTML を表示したり描画に失敗したりせず、より多くの場合に描画されるよう修正。
- 🔐 [V3] deny ルールが選んだスコープに保存され、ルールがブロックした呼び出しがキャンセルとして報告されないよう修正。
- ⏪ [V3] 失敗した、または完了しなかったターンへの `/rewind` が、正しい位置から分岐するよう修正。
- 🔄 [V3] Workflow モニターのツール承認が、現在の呼び出しで開き、`q` で閉じるよう修正。
- 🔌 [V3] `kiro-cli acp` が、エージェントの実行中に終了しないよう修正。
- ⌨️ 貼り付けた画像と、メニューやピッカーのフィルターに貼り付けた、または音声入力したテキストが動作するよう修正。
- 🤖 [V3] `/agent` で切り替えたエージェントが宣言した Skills を読み込むよう修正。
- 🛡️ [V3] macOS のサンドボックスで、`ssh` と `ssh-keygen` が `No user exists for uid` で失敗しないよう修正。
- 🪟 [V3] Windows で、ワークスペースのフォルダ外のファイルを削除できるよう修正。

**📖 詳細解説**: [53. v2.34 新機能](../01_features/53_v234NewFeatures.md)

**出典**: [公式 Changelog v2.34](https://kiro.dev/changelog/cli/2-34/)、`kiro-cli version --changelog=2.34.0`

**注記**: 公式 Changelog は 28 項目（主要節 1／Improvements 9／Fixes 18）、CLI 内蔵 changelog も 28 項目（Added 6／Changed 4／Fixed 17／security 1）で、項目の内容は 1 対 1 で一致します。分類だけが異なり、内蔵の Added 6 は公式では主要節 1 と Improvements 5、内蔵の Changed 4 は公式の Improvements 4、内蔵の security 1 は公式の Fixes の末尾の項目です。本サイトは、この対応に従って掲載しています。`[V3]` の表記がない次の項目は、V2 専用か両対応かが changelog に記載されていないため**未確認**です: 改善「`/model edit`」、バグ修正「`/usage` の超過利用（overage）」「`Working...` の表示」「`chat.allowIcons` が off のときの端末表示」「Mermaid 図の描画」「貼り付けた画像とフィルターへの入力」。バグ修正「V2 の Rust エンジンと V3 の部分的な返信の保持」は V2 と V3 の両方が対象です。

---

### v2.33.1 CLI（2026-10-21）

**主要な変更**: [V3] の Workflows は、有効にしても自動では始まらず、依頼したときだけ実行されるようになった。スクリーンリーダー使用時の `/tools` の出力、MCP の設定、V2 から V3 へのセッション再開に関する修正も含む。

**変更（1件）**:
- ⚠️ 🔄 **[V3] Workflows は依頼したときだけ開始**: V3 のセッションで Workflows を有効にしても、Workflow は、利用者が明示的に依頼したときだけ実行される。機能を有効にしただけでは始まらない。詳細: [公式 Workflows](https://kiro.dev/docs/workflows/#start-from-the-agent)

**バグ修正（15件）**:
- 🔧 スクリーンリーダーが有効なとき、`/tools` が各ツールをフィールドごとに 1 行・ラベル付きで一覧し、スクリーンリーダーが Source・Status・Description を個別に読み上げるよう修正。
- 🔌 `kiro-cli mcp add --agent` が、`tools` リストに新しいサーバーを含まないエージェントにもそのサーバーを付与し、`chat.enableAutoAgentUpgrade` が on のとき V3 向けにエージェントファイルをアップグレードするよう修正。詳細: [公式 MCP configuration](https://kiro.dev/docs/mcp/configuration/#adding-servers-to-a-specific-agent)
- 🔄 [V3] V2 のセッションを V3 で再開したとき、保存済みのツール承認が引き継がれなかったことと、V3 で承認を保つ方法を伝えるよう修正。
- 🧠 [V3] モデルが履歴内の画像を拒否しても、compaction が失敗せず、画像なしで再試行するよう修正。
- 🔌 [V3] MCP サインインの後、固定された OAuth コールバックポートを占有したままにしないよう修正。
- 🔌 [V3] 利用できないオプションの Power の MCP サーバーが、V3 のプロンプトのターンをブロックしないよう修正。
- 🖼️ [V3] 画像が多い長いセッションが、リクエスト上限で失敗せず、古い画像を省略して上限内に収めるよう修正。
- 🔄 [V3] Workflow の計画承認が、最初の選択肢をハイライトした状態で開き、Enter で選べるよう修正。
- 🎨 コードプレビュー内の HTML の doctype とタグの括弧が、読みやすいコントラストのテーマ色を使うよう修正。
- 🧠 [V3] サブエージェントとして動くカスタム V3 エージェントが、自身のナレッジベースを再び検索できるよう修正。
- 🔌 [V3] V3 のレジストリから追加した MCP サーバーが、カタログのパッケージバージョンで再び起動するよう修正。
- 📋 [V3] spec タスクの実行後に送ったメッセージが、そのタスクを更新し続けられるよう修正。
- 🌐 [V3] `@builtin` を使う V3 エージェントが、V2 と同様に Web 検索を含むよう修正。
- 🤖 [V3] 起動された V3 サブエージェントが、親エージェントの Skills ではなく自身の Skills を読み込むよう修正。
- 🏠 [V3] ホームフォルダで V3 セッションを開始しても、ユーザーエージェントのファイルの allow・deny ルールが失われないよう修正。

**📖 詳細解説**: [53. v2.34 新機能](../01_features/53_v234NewFeatures.md)

**出典**: [公式 Changelog v2.33.1](https://kiro.dev/changelog/cli/2-33-1/)、`kiro-cli version --changelog=2.33.1`

**注記**: 公式 Changelog は 16 項目（Improvements 1／Fixes 15）、CLI 内蔵 changelog も 16 項目（Changed 1／Fixed 15）で、項目の内容は 1 対 1 で一致します。公式が Improvements に置く「Workflows は依頼したときだけ開始」は、既存の挙動が変わるため、本サイトでは「変更」に置いています。`[V3]` の表記がない次の項目は、V2 専用か両対応かが changelog に記載されていないため**未確認**です: バグ修正「スクリーンリーダー使用時の `/tools`」「`kiro-cli mcp add --agent`」「コードプレビューの HTML の配色」。

---

### v2.33.0 CLI（2026-10-20）

**主要な変更**: [V3] の対話セッションで、フォルダの hooks・agents・MCP サーバー・steering・workflows・言語サーバー設定を読み込む前に、そのフォルダを信頼するか確認するようになった。クローンしたリポジトリは、利用者が承認するまでエージェントの動作を変えられない。V3 でモデルフォールバックを再び設定でき、Workflow の計画承認がステップツリーで表示される。V2 の `grep` ツールの並列検索による高速化、サブグラフを含む Mermaid フローチャートの描画、[V3] の長いセッションでのメモリ削減も加わった。セキュリティ面では、[V3] のサンドボックスのネットワーク規則がホスト名の大文字小文字に関係なく一致し、Windows の hook コマンドが作業ディレクトリの同名プログラムを実行しなくなった。

**機能追加（2件）**:
- 🔐 **[V3] ワークスペースを信頼してから設定を読み込む**: 対話型の V3 セッションをフォルダで初めて始めるとき、Kiro CLI はそのフォルダの hooks・agents・MCP サーバー・steering・workflows・言語サーバー設定を読み込む前に **Trust this workspace?** 画面を表示する。**Trust, continue** か **Don't trust, exit** を選ぶ。回答はワークスペースのルートごとに `~/.kiro/workspace-roots/` に保存されるため、画面はフォルダごとに 1 回表示される。ホームディレクトリの信頼は保存されず、起動のたびに確認する。回答を変えるには、画面が示すワークスペースごとのファイルから `workspaceTrusted` を削除する。詳細: [公式 Permissions](https://kiro.dev/docs/permissions/#workspace-trust)
- 🧠 **[V3] モデルフォールバックの設定**: V3 のセッションで、モデルフォールバックを再び設定できる。`/model` の設定ペインと `/model fallback` のコマンドが、エージェントが対応していれば、フォールバックの設定を保存する。保存した選択は現在のセッションに適用され、以降のセッションにも保持される。`/model` を開いてフォールバックの選択を確認できる。詳細: [公式 Slash commands の `/model`](https://kiro.dev/docs/reference/slash-commands/#model)

**改善（6件）**:
- 🔄 **[V3] Workflow の計画をステップツリーで承認**: V3 の Workflow が計画の承認を求めるとき、コンパクトなステップツリーを表示する。ステップを展開して詳細を読んでから、何かが実行される。trust-all が on のときは、ルールを保存せず、1 回限りの Allow で計画に答える。詳細: [公式 Workflows](https://kiro.dev/docs/workflows/#start-from-the-agent)
- 🎨 **Mermaid のサブグラフ・色・折り返しラベル**: チャット内の Mermaid フローチャートが、サブグラフをタイトル付きの枠として描画し、スタイルクラスの色を適用し、`<br/>` を 2 行目として描画する。ノードのラベルは最大 4 行に折り返され、それより長いテキストは省略記号で終わる。詳細: [公式 Terminal UI](https://kiro.dev/docs/cli/terminal-ui/#mermaid-diagrams)
- 🔄 **[V3] Workflow の PR ウォッチがコンフリクト・チェック・スレッドに対応**: GitHub の PR を監視する V3 の Workflow が、PR にマージコンフリクトがあるとき、チェックが失敗したとき、レビューのスレッドに回答が付いたときに動く。これらのイベントが届くまでは、モデルのターンなしで待つ。詳細: [公式 Workflow patterns](https://kiro.dev/docs/workflows/patterns/#publish-and-respond)
- ⚡ **V2 の `grep` ツールの並列検索**: V2 の `grep` ツールがファイルを CPU コア全体で並列にスキャンするため、大規模なプロジェクトでの検索が速く終わる。
- ⚡ **[V3] 長いセッションのメモリ**: V3 のセッションが保持するメモリが時間とともに減り、何時間使ってもエージェントの応答性が保たれる。
- 🚦 **[V3] スロットリングエラーの区別**: V3 のスロットリングエラーが、モデルの過負荷なのか、利用者自身のレート制限に達したのかを伝える。

**セキュリティ（2件）**:
- 🔒 **[V3] サンドボックスのネットワーク規則**: サンドボックスのネットワーク規則が、ホスト名の大文字小文字に関係なく一致する。`example.com` と書いた規則は `Example.COM` にも適用される。
- 🔒 **[V3] Windows の hook コマンド**: Windows で、hook コマンドが作業ディレクトリにある同名のプログラムを実行しなくなった。

**バグ修正（19件）**:
- 🎨 [V3] `chat.terminalTitle` が有効なとき、端末タイトルが作業ディレクトリに戻らず、セッションのタイトルを表示するよう修正。
- 💬 [V3] Workflow の完了後など、Kiro が自発的に開始する返信が数語で途切れないよう修正。
- ⌨️ [V3] `/agent`・`/model`・`/effort` が、入力途中の引数をインラインで再び補完するよう修正。
- 🧠 自動モデルリトライの通知が、モデル名を示さないよう修正。
- 🔧 [V3] `/sessions` が、検索インデックスの追従中に数秒間固まらないよう修正。
- 🤖 ホームディレクトリから Kiro CLI を起動しても、グローバルのエージェントが 2 回表示されないよう修正。
- 🔧 [V3] ホームディレクトリで `/sandbox` がグローバルのサンドボックス設定をプロジェクト設定として扱わないよう修正。そこでプロジェクト設定を変更しても、グローバル設定を上書きしたり削除したりしない。
- 🔧 [V3] `permissions.yaml` のサンドボックスのネットワーク規則を編集すると、実行中のサンドボックスに適用されるよう修正。以前は、`/sandbox off` と `/sandbox on` の後に新しい規則が有効になった。
- 🔧 [V3] `kiro-cli chat --agent <agent> @agent-sop:<name>` が、入力したテキストをそのまま送らず SOP を実行するよう修正。`--no-interactive` でも同様。
- ☁️ [V3] 応答が返らないリクエストの後も、クラウド設定の同期が続くよう修正。リクエストはタイムアウトして再試行される。
- ☁️ [V3] クラウドセッションの `/code` が、ローカルの作業ディレクトリではなく、サンドボックスのワークスペースルートと `lsp.json` のパスを表示するよう修正。
- ☁️ [V3] クラウド設定が空のとき、セッションにクラウド設定の同期カードが表示されないよう修正。
- 🔧 [V3] `code` ツールが、実際のエラーがある Python ファイルで「No diagnostics found」と報告せず、Python などの応答の遅い言語サーバーの報告を待つよう修正。
- 🪟 [V3] Windows の Workflow が、ドライブ文字の大文字小文字が異なるレシピファイルを拒否しないよう修正。
- 🔄 [V3] Workflow の review loop が、レビュー担当が承認した時点で止まり、上限まで実行し続けないよう修正。`jsonPath` が `$.` で始まる `fileCheck`（`$.verdict` など）が、指定したフィールドを読む。詳細: [公式 Author workflows](https://kiro.dev/docs/workflows/authoring/#define-stop-conditions)
- 🔄 [V3] 組織が Auto モデルを無効にしていても、Workflow が失敗せずに実行されるよう修正。
- 🔒 セマンティック検索のモデルのダウンロードが、モデルのディレクトリの外にファイルを展開しないよう修正。
- ⌨️ `/model ` の後に Tab を押すと、`set-current-as-default` をモデルとして一覧せず、サブコマンドとして再び表示するよう修正。
- 📚 [V3] `/code summary` が、「Unknown subcommand 'summary'」で失敗せず、コードインテリジェンスの概要からコードベースのドキュメントを生成するよう修正。

**📖 詳細解説**: [52. v2.33 新機能](../01_features/52_v233NewFeatures.md)

**出典**: [公式 Changelog v2.33](https://kiro.dev/changelog/cli/2-33/)、`kiro-cli version --changelog=2.33.0`

**注記**: 前回の反映時は公式 Changelog に未掲載で、CLI 内蔵 changelog（28 項目）のみを出典としていました。現在は公式 Changelog が 29 項目（主要節 2／Improvements 6／Fixes 21）を掲載しているため、公式を正として分類と文言を差し替えています。CLI 内蔵 changelog との違いは次のとおりです。公式のみにある項目は「自動モデルリトライの通知がモデル名を示さない」と「セマンティック検索のモデルのダウンロード」の 2 件です。内蔵の Added「フォルダの信頼確認」は公式では主要節、内蔵の Fixed「フォールバックモデルを再び設定」は公式では主要節、内蔵の Fixed「スロットリングエラー」は公式では Improvements、内蔵の Fixed「Mermaid のノード説明」は公式では Mermaid の Improvements の項目に統合されています。内蔵の Security 2 件は、公式では Fixes に置かれています。公式が Fixes に置くセマンティック検索のモデルのダウンロードの修正は、公式も内蔵もセキュリティと分類していないため、バグ修正に置いています。`grep` の並列スキャンは、公式が「V2 の `grep` ツール」と明記しているため V2 の項目です。`[V3]` の表記がない次の項目は、公式にも V2 専用か両対応かの記載がないため**未確認**です: 改善「Mermaid のサブグラフ・色・折り返しラベル」、バグ修正「自動モデルリトライの通知」「ホームディレクトリでのグローバルエージェントの重複表示」「セマンティック検索のモデルのダウンロード」「`/model ` の後の Tab 補完」。公式 [Permissions](https://kiro.dev/docs/permissions/#trust-a-workspace-in-kiro-cli) は、フォルダの信頼確認が対話型の V3 セッションだけに適用され、非対話実行（`--no-interactive`）と V1・V2 のセッションは確認なしにワークスペースの設定を読み込むと説明しています。

---

### v2.32.0 CLI（2026-10-15）

**主要な変更**: [V3] の書き込み承認でフォルダ単位の許可ができるようになり、V3 のクラウドセッションを非対話実行から使えるようになり、Workflow が実行前に計画を表示するようになった。[V3] の出力スタイルが 3 種追加され、Workflow の特定のステップで Powers と MCP サーバーを使えるようになった。⚠️ [V3] の Workflow は、ステップのセッションがタスクで開き、review loop が 2 回の却下で一時停止する。

**変更（3件）**:
- ⚠️ 🔄 **[V3] Workflow ステップのセッションはタスクで開く**: V3 の Workflow ステップのセッションが、親の会話のコピーではなく、そのステップのタスクで開く。詳細: [公式 Workflows](https://kiro.dev/docs/workflows/)
- ⚠️ 🔄 **[V3] Workflow の review loop**: V3 の Workflow の review loop が、レビューが 2 回却下されると一時停止し、続行方法を確認する。詳細: [公式 Run and manage workflows](https://kiro.dev/docs/workflows/manage/#review-loop-decisions-in-v3)
- ⚠️ 🧠 **V2 のサブエージェントのモデルフォールバック**: V2 セッションから起動されたサブエージェントが、そのセッションのモデルフォールバック設定に従う。詳細: [公式 Slash commands の `/model`](https://kiro.dev/docs/reference/slash-commands/#model)

**改善（11件）**:
- 📁 **[V3] 書き込み承認でフォルダを許可**: V3 セッションがファイルの書き込みを求めたとき、選んだフォルダをこのセッションで許可できる。ワークスペース内のフォルダはワークスペーススコープも使え、ワークスペース外のフォルダはユーザースコープを使える。そのフォルダ内への以降の書き込みは、`ask` または `deny` ルールが適用されない限り、この許可を再利用する。詳細: [公式 Permissions](https://kiro.dev/docs/permissions/#approval-scopes-in-cli-v3)
- ☁️ **[V3] 非対話実行でのクラウドセッション**: V3 の非対話実行が `--cloud` と `--repo` に対応する。プレーンテキスト出力にクラウドセッション ID が出力されるため、後でそのセッションを再開または削除できる。詳細: [公式 Headless mode](https://kiro.dev/docs/cli/headless/#cloud-sessions-in-v3)
- 🔄 **[V3] Workflow の計画プレビュー**: V3 の `/workflow run` のピッカーで選択すると、Workflow の開始前に計画プレビュー付きの確認フォームが開く。プロンプトから Workflow を作成する場合も、どのステップも実行される前に承認用の計画が表示される。詳細: [公式 Workflows](https://kiro.dev/docs/workflows/#start-from-the-agent)（v2.33.0 で計画承認がステップツリーになり、v2.34.0 で計画に変更案を入力できるようになった → [v2.33.0](#v2330-cli2026-10-20)・[v2.34.0](#v2340-cli2026-10-23)）
- 🔐 **[V3] 承認スコープの表示**: V3 の Always Allow ページが選択中のスコープを表示する。`s` を押すと session・workspace・user を切り替えられる。詳細: [公式 Permissions](https://kiro.dev/docs/permissions/#approval-scopes-in-cli-v3)
- ✏️ **[V3] Workflow への平易な言葉での変更**: V3 の Workflow は、実行中に、残りのステップへの平易な言葉による変更を受け付ける。詳細: [公式 Run and manage workflows](https://kiro.dev/docs/workflows/manage/#revise-work-that-has-not-started)
- ⚡ **[V3] Workflow ステップでの Powers と MCP**: V3 の Workflow のコーディング・計画・設計ステップが Powers を使える。設計ステップは、設定済みの MCP サーバーも使える。詳細: [公式 Author workflows](https://kiro.dev/docs/workflows/authoring/)
- 🎨 **[V3] 新しい出力スタイル**: V3 の `/settings display` が **Proactive**・**Explanatory**・**Learning** の出力スタイルを選べるようになった。詳細: [公式 Settings](https://kiro.dev/docs/cli/chat/settings/#output-styles-in-v3)
- 🧠 **What's new での Memory の紹介**: 起動時の What's new が Memory を紹介し、使用中のエンジンとメモリ設定に応じた次の手順を示す。詳細: [公式 Memory](https://kiro.dev/docs/memory/)
- 🖥️ **端末のプログラム状態**: OSC 7501 に対応する端末が、Kiro CLI がアイドル・作業中・完了・承認または回答の待機中・エラーによる停止のどれかを表示できる。`KIRO_NO_PROGRAM_STATUS` を設定すると無効にできる。詳細: [公式 Terminal UI](https://kiro.dev/docs/cli/terminal-ui/#program-status-for-supporting-terminals)
- 📋 **[V3] セッション一覧の更新**: V3 の保存済みセッション一覧が、バックグラウンドのディレクトリスキャンを待たずにすぐ表示される。
- 📦 **[V3] ネイティブライブラリの削減**: V3 の Kiro CLI が、2 つのネイティブ画像ライブラリ `sharp` と `libvips` を同梱しなくなった。

**バグ修正（18件）**:
- 🔧 [V3] `/chat save` で `.zip` を付けない名前を指定すると、そのファイルが zip のセッションアーカイブであることを表示するよう修正。詳細: [公式 Session management](https://kiro.dev/docs/cli/chat/session-management/#from-chat)
- 🔧 [V3] `/chat load` が、保存後に改変されたセッションアーカイブについて説明するよう修正。詳細: [公式 Session management](https://kiro.dev/docs/cli/chat/session-management/#from-chat)
- ☁️ [V3] 非対話実行でクラウドセッションを `--resume-id` で指定すると、空のローカルセッションを開始せず、そのセッションを再開するよう修正。
- 🔧 プレーンテキストの非対話実行が、ターンがキャンセルまたは拒否された理由、あるいはセッションを開始できなかった理由を説明するよう修正。
- 🔧 stdout が閉じられている場合に、非対話実行がターンを完了せず、非 0 で終了するよう修正。
- 🔌 MCP OAuth のリンクがサーバーの接続時に消え、通知にサーバー名が表示されるよう修正。
- 🔌 [V3] 組織の MCP レジストリのサーバーが、レジストリの `oauth` と `oauthScopes` の設定を使うよう修正。詳細: [公式 Registry](https://kiro.dev/docs/mcp/registry/#oauth-for-remote-registry-servers)
- 🔧 [V3] コマンド承認が、コマンドを実行するシェル向けにシェル構文を検査するよう修正。fish を含め、承認プロンプトがシェルによるコマンドの解析と一致する。
- 🧠 V2 の `/model` フォールバックピッカーで None を選ぶと、このマシンとプロファイルでフォールバックが off になるよう修正。詳細: [公式 Slash commands の `/model`](https://kiro.dev/docs/reference/slash-commands/#model)
- 🧠 V2 の `/model` のフォールバック行が、ターゲットが未設定のときに拒否へ応答するベンダー既定を名前で示すよう修正。
- 🔧 ステージを開始できない V2 の crew が、永遠に待たず、そのステージのエラーで失敗するよう修正。
- 🧠 [V3] モデルが出力予算をすべて推論に使っても、ターンが早く終わらないよう修正。
- 🖼️ [V3] プロバイダーが大きすぎるとして拒否した画像を、ターンを失敗させず、プロバイダーのサイズ上限で再試行するよう修正。
- 🧠 [V3] 再開したセッションが、モデル一覧の読み込み前に、保存済みのモデルと effort を表示するよう修正。
- 🔄 [V3] 並列ブランチで一時停止した Workflow ステップが、成功または失敗を報告したときに終了するよう修正。
- 🔄 [V3] エージェントの再起動中にバッファされた Workflow のメッセージが、再起動後も残るよう修正。
- 🔄 [V3] 終了済みの Workflow ステップが、親へ追加情報を送れるよう修正。
- 🔄 [V3] Workflow の一時停止メッセージが、実行が自動的に再開すると表示しないよう修正。実行を再開するとステップが再試行される。

**📖 詳細解説**: [51. v2.32 新機能](../01_features/51_v232NewFeatures.md)

**出典**: [公式 Changelog v2.32](https://kiro.dev/changelog/cli/2-32/)、`kiro-cli version --changelog=2.32.0`

**注記**: 公式 Changelog は 32 項目（Improvements 14／Fixes 18）、CLI 内蔵 changelog は 34 項目（Added 7／Changed 9／Fixed 18）で、件数と分類が異なります。本節は公式を正として 32 項目を掲載しています。内蔵の「Powers」と「MCP servers」は公式では 1 項目（Workflow ステップでの Powers と MCP）、内蔵の「`/workflow run` の確認フォーム」と「プロンプトから作る Workflow の計画表示」は公式では 1 項目（Workflow の計画プレビュー）にまとめられています。公式が Improvements に置く「Workflow ステップのセッション」「Workflow の review loop」「V2 のサブエージェントのモデルフォールバック」は、既存の挙動が変わるため本サイトでは「変更」に置いています。「端末のプログラム状態」は changelog に V2／V3 の記載がありませんが、公式 [Terminal UI](https://kiro.dev/docs/cli/terminal-ui/#program-status-for-supporting-terminals) は V2 と V3 が OSC 7501 で状態を報告すると説明しています。公式 [Exit codes](https://kiro.dev/docs/reference/exit-codes/) ページには、stdout が閉じられたときの非 0 終了の記載がなく、終了コードの値は**未確認**です。

---

### v2.31.1 CLI（2026-10-14）

**主要な変更**: エージェントの返信内の Mermaid 図をチャットに描画するようになり、保存済みの設定が V3 のヘッドレス実行で効くようになった。コピーしたプロンプト、ブロック状態のペイン、モデルフォールバック、compaction、Windows のセットアップ、リリースノート、AWS サインイン、Workflow の出力に関する修正も含む。

**改善（1件）**:
- 🎨 **Mermaid 図**: エージェントの返信内のフローチャート、シーケンス図、状態遷移図、ER 図が、端末内のアートとして描画される。未対応の構文、大きすぎる図、または ASCII アートが off の場合は、Kiro が Mermaid のソースを表示する。詳細: [公式 Terminal UI](https://kiro.dev/docs/cli/terminal-ui/#mermaid-diagrams)

**バグ修正（9件）**:
- 🔧 [V3] 非対話実行が、保存済みの compaction と Tool Search の設定を適用し、対話セッションと一致するよう修正。詳細: [公式 Headless mode](https://kiro.dev/docs/cli/headless/#saved-v3-settings)
- 🔧 `chat.disableWrap` のセッションと Lite ペインからコピーしたプロンプトの先頭に、余分な空白が 2 つ付かないよう修正。
- 🖥️ ターミナルペインマネージャーの Herdr が、Kiro が権限または回答を待っている間、V3 セッションをブロック中として表示し、操作が必要なペインを見つけられるよう修正。
- 🧠 モデルが応答テキストなしで拒否した場合も、モデルフォールバックが実行されるよう修正。
- 🧠 compaction が、モデルの拒否を会話の要約として保存しないよう修正。
- 🪟 Windows の `/sandbox setup` が一時フォルダの外で実行され、ポリシーがそこでのプログラムをブロックしている場合の失敗を避けるよう修正。詳細: [公式 Local command sandbox](https://kiro.dev/docs/sandbox/#errors-and-recovery)
- 🔧 `/changelog` がリリースノートの各エントリを別々の行に表示するよう修正。
- 🔐 IAM Identity Center のサインインが、隔離された AWS パーティションでも動作するよう修正。
- 🔧 [V3] `/workflow` で、Workflow のレシピのテキストが端末のエスケープシーケンスを出力できないよう修正。

**📖 詳細解説**: [50. v2.31 新機能](../01_features/50_v231NewFeatures.md)

**出典**: [公式 Changelog v2.31.1](https://kiro.dev/changelog/cli/2-31-1/)

---

### v2.31.0 CLI（2026-10-13）

**主要な変更**: [V3] のローカルコマンドサンドボックス（`/sandbox`）とローカル autonomous モード（`/autonomous`）がすべての V3 ユーザーに提供され、MCP ツールがオンデマンドで読み込まれるようになった。⚠️ `KIRO_HOME` が V3 のグローバル設定・サインイン・セッション・エージェント状態に適用され、保存済みの `sandbox.json` が V3 のヘッドレス実行に適用される。

**機能追加（2件）**:
- 🛡️ **[V3] ローカルコマンドサンドボックス（`/sandbox`）**: `/sandbox` を実行すると、エージェントが実行する shell コマンドとその子プロセスを、オペレーティングシステムのサンドボックス内に置く。外向きのネットワークアクセスを、ブロック・よく使われる開発用ホストに限定・開放のいずれにするかを選べる。ローカルの stdio MCP サーバーを同じサンドボックス内で実行することもできる。エージェント本体、組み込みのファイルツール、リモート MCP サーバーはサンドボックスの外に残る。権限ルールは引き続きエージェントの動作を制御する。サンドボックスはリスクを減らすが、完全な隔離を保証できないため、提案されたコマンドの確認を続けること。詳細: [公式 Local command sandbox](https://kiro.dev/docs/sandbox/)
- 🤖 **[V3] ローカル autonomous モード（`/autonomous`）**: V3 のローカルセッションで `/autonomous on` を実行すると、shell コマンドごとの承認を求められずに Kiro がタスクを進める。Kiro は Default エージェントに切り替え、先にローカルコマンドサンドボックスを有効にする。詳細: [公式 Local command sandbox](https://kiro.dev/docs/sandbox/)

**変更（2件）**:
- ⚠️ 🏠 **[V3] ホームディレクトリの一本化（`KIRO_HOME`）**: `KIRO_HOME` を絶対パスに設定すると、仕事用と個人用など別々の Kiro プロファイルを保てる。V3 はグローバル設定、サインイン、セッション、エージェントの状態をそこに保存する。既存の MCP サインインは 1 回だけそこへコピーされる（→ [v2.3.0](#v230-cli2026-05-12)）。詳細: [公式 Configuration scopes](https://kiro.dev/docs/configuration/#file-paths)
- ⚠️ 🛡️ **[V3] ヘッドレス実行での保存済みサンドボックス設定**: グローバルまたはプロジェクトの `sandbox.json` で `enabled: true` の設定が、V3 のヘッドレス実行に適用されるようになった。保護なしで続行せず停止させたい場合は `--sandbox` を付ける。詳細: [公式 Local command sandbox](https://kiro.dev/docs/sandbox/)

**改善（1件）**:
- 🔌 **[V3] オンデマンドの MCP ツール**: V3 が MCP ツールの定義を必要なときにだけ読み込み、モデルのコンテキストをより多く作業に残す。詳細: [公式 Tool search](https://kiro.dev/docs/mcp/tool-search/)

**バグ修正（7件）**:
- 🔧 V1 の `--no-interactive` 実行が、無関係なツール承認エラーを報告せず、ターンを終わらせたエラーで終了するよう修正。
- 🖼️ アニメーション WebP 画像内のテキストが、V3 セッションで Kiro が最初のフレームを読むときも鮮明に保たれるよう修正。
- ⚡ V3 のクラウド設定と Kiro サービスへのリクエストが、停滞しても固まらず 15 秒で停止するよう修正。
- 🔌 streamable HTTP サーバー上の V3 の MCP ツールが、サーバーがセッションを切断した後も動作し続けるよう修正。
- 🏠 `KIRO_HOME` が相対パス、ファイルシステムのルート、ホームディレクトリ、またはその親ディレクトリの場合に、Kiro が `~/.kiro` にフォールバックするよう修正。
- ☁️ V3 のクラウドセッションで、コードインテリジェンスのインジケーターと `/code` パネルがクラウドのワークスペースを反映するよう修正。
- 🔐 トークンの更新中に認証サービスが一時的なエラーを返しても、GitHub と Google のサインインが終了しないよう修正。

**📖 詳細解説**: [50. v2.31 新機能](../01_features/50_v231NewFeatures.md)

**出典**: [公式 Changelog v2.31](https://kiro.dev/changelog/cli/2-31/)

---

### v2.30.0 CLI（2026-10-12）

**主要な変更**: 起動時のプロンプトで V3 への切り替えを勧める段階的な展開が始まった。V3 は 10 月末に CLI 3.0 の既定になる。あわせて [V3] のモデルフォールバック通知を追加し、エージェントを V3 へアップグレードしても V2 のアクセス権限をより多く保持するようになり、画面リーダー・tmux・Knowledge 検索の問題を修正した。

**機能追加（2件）**:
- 🚀 **チャット開始時の V3 への切り替え提案**: 起動時のプロンプトは、10 月末に CLI 3.0 で V3 が既定になるのに先立って段階的に展開されているため、すぐには表示されない場合がある。表示されたら **Switch to V3 and upgrade my configs** を選ぶと、V3 を既定のハーネスとして保存し、エージェントの自動アップグレードを有効にし、カスタムエージェント設定の移行を開始する。`kiro-cli --v3` でいつでも V3 を試せる。詳細は [Kiro CLI V3 のロールアウトの案内（公式ブログ）](https://kiro.dev/blog/cli-3)を参照（→ [09_v3/](../09_v3/README.md)）。
- 🧠 **[V3] モデルが切り替わったときの通知**: V3 セッションで、モデルがリクエストを拒否した、または利用できず、ターンが別のモデルへ移った場合に、transcript に通知が表示される。別のモデルがターンを引き継いだことが分かり、返信が変わった理由に迷わない。詳細: [公式 Terminal UI](https://kiro.dev/docs/cli/terminal-ui/#model-fallback-notices)

**改善（1件）**:
- 🔐 **アップグレード済みエージェントの権限**: 生成された V3 のフィールドが変更されていない、アップグレード済みのエージェントで V2 の信頼設定を変更すると、Kiro CLI が対応する V3 の権限を更新する。詳細: [公式 Upgrading agent configs](https://kiro.dev/docs/cli/v3/upgrade-agent/#refreshing-upgraded-agents)

**バグ修正（6件）**:
- ♿ 画面リーダーが、`/settings display` の Screen reader オプションを通じて、フル TUI のストリーミング返信を追従するよう修正。詳細: [公式 Settings](https://kiro.dev/docs/cli/chat/settings/#screen-reader-support)
- 🔄 エージェントを V3 へアップグレードしたときに、V2 のワークスペース読み取りアクセスと `fs_read` のスキル信頼を保持するよう修正。詳細: [公式 Upgrading agent configs](https://kiro.dev/docs/cli/v3/upgrade-agent/#what-gets-converted)
- 🖥️ tmux でスクロールバックしても、長い返信の後に空白行だけの画面が表示されないよう修正。
- 🎨 末尾に改行のない出力の後に Kiro CLI を起動しても、UI がずれた位置に描画されないよう修正。
- 🔍 Classic と V2 の Knowledge 検索が、小さな knowledge base からチャンクを黙って落とさないよう修正。詳細: [公式 Slash commands の `/knowledge`](https://kiro.dev/docs/reference/slash-commands/#knowledge)
- 🎨 一部の Linux 端末とリモートデスクトップで、チャット内のアイコン周辺に文字化けや余分な文字が出る問題を修正。

**📖 詳細解説**: [49. v2.30 新機能](../01_features/49_v230NewFeatures.md)

**出典**: [公式 Changelog v2.30](https://kiro.dev/changelog/cli/2-30/)

---

### v2.29.1 CLI（2026-10-10）

**主要な変更**: Classic と V2 の MCP OAuth サインインを修正。

**バグ修正（1件）**:
- 🔌 Classic と V2 の MCP OAuth サインインが、issuer を要求するサーバーで動作するよう修正。

**📖 詳細解説**: [48. v2.29 新機能](../01_features/48_v229NewFeatures.md)

**出典**: [公式 Changelog v2.29（Patches 節）](https://kiro.dev/changelog/cli/2-29/#patch-2-29-1)

---

### v2.29.0 CLI（2026-10-09）

**主要な変更**: ローカルの V3 セッションで、作業から得た有用なコンテキストを後のチャットセッションで呼び出せる **Memory**（`/memories`）を追加。⚠️ [V3] の ACP は既定で Kiro CLI のログインを使い、[V3] のカスタムエージェントは、ツール設定が許可する MCP サーバーだけを起動する。

**機能追加（1件）**:
- 🧠 **[V3] Memory（チャットセッションをまたぐコンテキスト）**: Kiro が作業から有用なコンテキストを学び、後のセッションで必要になったときに呼び出す。たとえば、デバッグ中にリポジトリの結合テストがローカルデータベースを投入するまで失敗することを Kiro が学べば、後のセッションは原因を調べ直さず、先にデータベースを投入できる。Kiro がメモリを使うとき、作業中のチャットに `command=get` とメモリのタイトルを示す **Memory** のエントリが表示される。ローカルの V3 セッションで `/memories` と入力して `config` を選ぶと、`read & write`・`read only`・`off` を選べる。`read only` は「Use existing memories. No changes or automatic updates.」と説明され、`off` は Kiro によるメモリの使用と変更を止める。アクセスの変更は次のセッションから適用される。`read & write` では、**Automatic memory updates** により、セッション終了後も含めて Kiro がメモリを作成・改善でき、この設定の変更は即座に適用される。信頼していないワークスペースでは、Kiro はメモリを読めるが、追加・変更・削除はできない。`list` を選ぶと、保存されたメモリを検索・プレビュー・開くことができる。一覧では閲覧とプレビューができ、メモリの修正はチャットで Kiro に依頼する（メモリの削除は、v2.34.0 で一覧から `Ctrl+D` でもできるようになった → [v2.34.0](#v2340-cli2026-10-23)）。詳細: [公式 Memory](https://kiro.dev/docs/memory/)

**変更（3件）**:
- ⚠️ 🔌 **[V3] ACP のサインイン**: `kiro-cli acp` が既定で Kiro CLI のログインを使うようになった。接続するクライアントがサインインを扱う場合は `--auth-method=client` を渡す。
- ⚠️ 🔌 **[V3] MCP サーバーの起動**: カスタムエージェントは、ツール設定が許可する `mcp.json` のサーバーだけを起動するようになった。
- ⚠️ 🔌 **[V3] MCP サーバーの環境**: `stdio` の MCP サーバーが、エージェントの環境全体を継承するようになった。

**改善（4件）**:
- 🔐 **プロファイルごとの Device flow 制御**: 管理者は Kiro のプロファイルごとに Device flow サインインを無効にできる。CLI は Device flow でのログインとプロファイル切り替えの際にそれらのプロファイルを非表示にし、ブラウザでのサインインは引き続き利用できる。
- 🔄 **ディレクトリ単位のエージェントアップグレード**: `kiro-cli agent upgrade <dir>` が、トップレベルのエージェント JSON ファイルを、V2 と V3 の両方が読み込める形式にアップグレードする。`--dry-run` で書き込まずに変更をプレビューでき、`--no-backup` で既定のバックアップを省略できる（→ [v2.14.0](#v2140-cli2026-07-22)）。
- 🪝 **V2 TUI の Hook グループ**: `read` などの Hook マッチャーが、そのグループのすべてのツールを対象にするようになり、ブロックする `preToolUse` Hook がグループ内のどのツールも止められる。
- 🪝 **V2 TUI の Hook 入力**: ツールの Hook が `tool_tags` を受け取るようになり、スクリプトがツールのグループを確認できる。

**バグ修正（16件）**:
- 🔒 Classic の `fs_write` が、シンボリックリンクによって `allowedPaths` の外へ向けられた書き込みを自動承認しないよう修正。
- 🧠 Classic と V2 のモデルフォールバックの変更が、再起動なしで現在のセッションに反映されるよう修正。
- 🔌 V2 と V3 が MCP OAuth の認可 URL を表示し、SSH や tmux のセッションからも開けるよう修正。
- 📊 V3 の非対話実行が、`telemetry.enabled` と `KIRO_DISABLE_TELEMETRY` に従うよう修正。
- 🔄 V3 の `/upgrade-agent` が、`fs_read` などの旧形式の Hook マッチャーを、動作するように書き換え、書き換えでマッチが広がる場合は警告するよう修正。
- 🔍 Classic と V2 の Knowledge 検索が、すべてのベースにわたる 1 つにまとまった結果セットを返し、ページネーションを共有し、指定した上限とファイル種別を検索全体に適用するよう修正。
- ⚡ 高負荷時に V3 セッションが閉じられる可能性があった問題を修正。
- 🤖 サブエージェントとして起動された V3 のカスタムエージェントが、自身の `mcpServers` を読み込むよう修正。
- 🧠 V3 が、既定のモデルが effort に対応している場合に、セッション開始時に effort セレクターを表示するよう修正。
- 🖼️ V3 が、リクエストを失敗させず、選択したモデルに収まるよう画像をリサイズするよう修正。
- 🔐 `us-east-1` 以外で発行された V3 の `KIRO_API_KEY` が、そのホームリージョンで認証されるよう修正。
- 🔧 バックエンドが JSON でないエラーページを返したとき、V3 が読みやすい再試行メッセージを表示するよう修正。
- 🔧 再開した V3 セッションが、`UserPromptSubmit` Hook の出力を会話に保持するよう修正。
- 🔧 MCP サーバーの起動中に送信したプロンプトを、V3 の Stop がキャンセルするよう修正。
- 🧠 新しいプロンプトが届いた時点で終了しかけていたターンを、V3 がモデルの履歴に保持するよう修正。
- 📎 プロンプトの途中にスラッシュコマンドが現れた場合も、V3 が手動の Steering ファイルを読み込むよう修正。

**📖 詳細解説**: [48. v2.29 新機能](../01_features/48_v229NewFeatures.md)

**出典**: [公式 Changelog v2.29](https://kiro.dev/changelog/cli/2-29/)

---

### v2.28.0 CLI（2026-10-05）

**主要な変更**: Classic の対話セッションから 3.0 へ切り替えられるようになり、[V3] の Hook がツールのカテゴリで一致できるようになった。長い V3 セッションの安定性も改善した。⚠️ `Workflows: sub-agent tool` の設定行を廃止し、Workflows が有効な V3 チャットは常に Workflows で委譲する。

**機能追加（2件）**:
- 🚀 **Classic の対話セッションから 3.0 へ切り替え**: 3.0 を実行できるホストで対話型の Classic セッションを開始すると、Kiro が切り替えを提案する。**Switch to 3.0 and upgrade my agent configs** を選ぶと、3.0 を既定として保存し、エージェント設定をアップグレードし、実行したコマンドを 3.0 で再実行する。断ると、約 1 週間に 1 回、Kiro が再度案内する（→ [v2.26.0](#v2260-cli2026-09-30)）。
- 🪝 **[V3] ツールカテゴリによる Hook の一致**: V3 セッションで、ツールの実行前後に動く Hook が、内部のツール ID だけでなく、shell・read・write などのカテゴリ、または特定の MCP サーバー・ツールで一致できる。

**変更（1件）**:
- ⚠️ 🔄 **[V3] Workflows による委譲の一貫化**: `/settings` > Features から **Workflows: sub-agent tool** の行が削除され、保存済みの設定値は動作を変えなくなった。Workflows が有効な場合、V3 のチャットは常に Workflows で委譲する。同じ役割を共有する並列のサブエージェントには別々の行が表示され、それぞれを個別に確認・承認できる（→ [v2.27.0](#v2270-cli2026-10-01)）。なお、v2.33.1 で、V3 の Workflows は依頼したときだけ開始する動作に変わり、v2.34.0 で **Workflow use** により起動の方針を選べるようになった（→ [v2.33.1](#v2331-cli2026-10-21)・[v2.34.0](#v2340-cli2026-10-23)）。

**改善（6件）**:
- 🧠 **ターン途中のモデル・effort の変更**: Kiro の作業中でも `/model` と `/effort` のピッカーが開く。選択は現在のターンが終わった後に適用される。
- ⚡ **V3 の長いセッション**: V3 が完了したターンをメモリに保持せず解放する。非常に長いチャットでの蓄積が減る。
- 🔧 **V3 の中断されたツールの状態表示**: V3 のターンがツール呼び出しへの応答がないまま終わった場合に、Kiro が状態をより正確に報告する。ツールが開始されなかったのか、完了したのか、結果が不明なのかを示す。
- 🖱️ **Full Screen の表示設定の追加**: `/settings` > Display > Full Screen に **Copy on select** が加わった。off にすると fullscreen モードがテキスト選択を取り込まなくなり、すでにコピーを処理している端末や tmux がその操作を担える。
- 🪟 **Windows での V2 の MCP サーバー引数**: Windows の V2 セッションで、`|`・`&`・`%`・空白を含む引数が、直接解決される stdio MCP サーバーへそのまま届くようになった。
- 📋 **アクティビティトレイの拡張**: 展開したアクティビティトレイが 6 件で止まらず、すべてのタスクを一覧する。fullscreen では一覧の高さを画面の約半分までに制限する。Lite のトレイは、3 件ではなく最大 6 件の Workflow を表示する。

**バグ修正（3件）**:
- 🔧 V2 TUI で、サブエージェントの終了後に会話が応答しなくなる問題を修正。
- 🖥️ 一部の端末で、エージェントモニターまたはセッションダッシュボードを離れた後に、チャット画面の位置がずれる問題を修正。
- 🎤 音声録音のヒントが、存在しない `/settings voice` を案内していた問題を修正。ヒントは有効な `kiro-cli settings` コマンドを示す。

**📖 詳細解説**: [47. v2.28 新機能](../01_features/47_v228NewFeatures.md)

**出典**: [公式 Changelog v2.28](https://kiro.dev/changelog/cli/2-28/)

---

### v2.27.1 CLI（2026-10-02）

**主要な変更**: [V3] `/tangent merge` とモデルフォールバックを追加し、[V3] 非対話実行で hooks・knowledge・code intelligence に対応し、`--no-interactive` の Workflows が完了まで接続を維持するようになった。⚠️ 非対話実行で指定エージェントを適用できない場合の終了コードが変わった。

**機能追加（5件）**:
- 🧠 **モデルフォールバック（V1・V2 エンジン）**: V1・V2 エンジンで、拒否されたターンを、設定済みまたはサービスが提供するフォールバックモデルで再試行する。バックエンドがモデルを利用不可とした場合は、設定済みのフォールバックモデルでのみ再試行する。`/model fallback` で確認・変更する。
- 🔀 **[V3] `/tangent merge [dest]`**: tangent で得た結果を親セッション、または名前を指定したセッションへ取り込む。取り込み済みの tangent を開き直すと、プロンプト全文ではなく要約行を表示する。
- 🤖 **[V3] 非対話実行で hooks・knowledge・code intelligence に対応**: V3 の `--no-interactive` 実行が、Hooks、knowledge base、code intelligence に対応する。
- 🔄 **[V3] `--no-interactive` の Workflows**: 完了時の再開（completion wake）や後から来た `--trust-all-tools` の承認をまたいで、既定で最大 6 時間、完了まで接続を維持する。`KIRO_HEADLESS_WORKFLOW_TIMEOUT_SECS` でこの上限を短くできる。これらの実行は機能設定に従い、Workflow が未完了で終わった場合はそれを報告する。
- 📊 **[V3] `--no-interactive` 実行での Workflow の進捗報告と使用量計上**: V3 の `--no-interactive` 実行が、Workflow の進捗を報告し、完了時の再開ターンごとの使用量を計上し、子ステップの出力を実行自体の出力から分けて保つ。

**変更（1件）**:
- ⚠️ 🚦 **非対話実行で指定エージェントを適用できない場合の終了コード**: `--agent`（または新規の V3 セッションでの `chat.defaultAgent`）で指定したエージェントが利用できないとき、既定エージェントで回答せず終了コード 4 で終了する。それ以外の理由で `--agent` を適用できないときは、警告して回答するのではなく、終了コード 1 で終了する。遅れて exit 4 になる場合も、それまでに書き出した出力はそのまま残る。（v3.6.2 で変わった: どのエージェントのファイルも提供しない `chat.defaultAgent` は、警告して既定のエージェントで続ける。→ [v3.6.2](#v362-cli2026-11-25)）

**バグ修正（8件）**:
- 🧠 [V3] 新規・再開したセッションが、モデル一覧が判明した時点で、モデルが利用できない、または変更されたことを通知し、`/model` を案内するよう修正。保存済みの既定モデルが利用できない場合は、既定モデルへフォールバックする。
- 🔧 [V3] `/upgrade-agent diagnostics` を開いた数秒後に画面が空白になり入力が固まる問題を修正。
- 🔌 パスベースの OAuth discovery URL に対してルートの issuer を返すリモート MCP サーバー（セルフマネージドの GitLab など）で、V2 のサインインが issuer 不一致で失敗しないよう修正。
- 🔧 [V3] `/chat save -f <path>` が既存ファイルで失敗せず、`--force` と同じく上書きするよう修正。`/chat save` は、セッションを開始したディレクトリと異なる場所から Kiro を起動した場合も動作する。
- 🔧 失敗した shell コマンドが、終了ステータスと併せて stdout と stderr の両方を表示し、shell 出力が最後の内容行で終わるよう修正。
- 🎨 色付き出力やハイパーリンクなど、端末のエスケープシーケンスを含むテキストを貼り付けても、プロンプトにシーケンスの残骸が残らないよう修正。
- 🔧 [V2] `read` ツールでまとめて実行した `Directory` 操作が、それぞれ自身の一覧を返すよう修正。
- ⚡ [V3] Workflow の実行が多いセッションの再開が速くなるよう修正。CLI 内蔵 changelog は、完了済みのステップすべてのクレジットの読み込みを待たなくなったためと説明している。

**📖 詳細解説**: [46. v2.27 新機能](../01_features/46_v227NewFeatures.md)

**出典**: [公式 Changelog v2.27（Patches 節）](https://kiro.dev/changelog/cli/2-27/#patch-2-27-1)

**注記**: 公式の Patches 節は 14 項目、CLI 内蔵 changelog（`kiro-cli version --changelog=2.27.1`。実機 2.33.0 は v2.27.1 を保持しない）は 18 項目（Added 5／Changed 2／Fixed 11）で、件数と分類が異なります。本節は公式を正として 14 項目を掲載し、公式の Patches 節は分類を持たないため、各項目は CLI 内蔵 changelog の分類（Added／Changed／Fixed）に従って振り分けています。内蔵の 4 項目は公式では別の項目に含まれており、掲載内容は欠けていません: 「`/tangent merge` 後に開き直したときの要約行」は `/tangent merge` の項目、「終了コード 4」と「終了コード 1」は終了コードの 1 項目、「`/chat save -f`」と「別ディレクトリからの `/chat save`」は 1 項目、「`--no-interactive` の Workflows が機能設定に従い、未完了を報告する」点は Workflows の項目に含まれ、「子の出力を分離する」点は進捗報告の項目に含まれます。モデルフォールバックについて、CLI 内蔵 changelog は「拒否された、または容量超過のターンを既定で別のモデルで再試行する」と記載し、公式 Patches は上記のとおり V1・V2 エンジンで設定済みまたはサービス提供のフォールバックモデルを使うと記載しています。本サイトは公式の記述を採用しています。公式 [Exit codes](https://kiro.dev/docs/reference/exit-codes/) ページ（公式更新日 2026-10-05）は終了コード 4（Requested Agent Not Found）を掲載しています。

---

### v2.27.0 CLI（2026-10-01）

**主要な変更**: [V3] Workflows 有効時の委譲方法を選べるようになり、Steering がファイル・フォルダの内容をその場で取り込めるようになり、[V3] 保存済みプロンプトがスラッシュコマンドになった。⚠️ [V3] は `todo_list` ツールを提供しなくなった。

**機能追加（3件）**:
- 🔄 **[V3] Workflows: sub-agent tool**: Workflows を有効にすると、新しい設定 **Workflows: sub-agent tool** が既定で on になり、メインのチャットはサブエージェントへ直接、または Workflows 経由で委譲できる。`/settings features` で off にすると、メインチャットの委譲は Workflows 経由に限られる（エージェント設定が許可していれば、Workflow のステップ内では引き続きサブエージェントを使える）。実機 2.27.1 の設定キーは `chat.enableMainAgentSubagentTool`。詳細: [公式 Settings](https://kiro.dev/docs/cli/chat/settings/#settings-features)
  - ※v2.28.0 で `/settings` > Features の **Workflows: sub-agent tool** の行が廃止され、保存済みの設定値は動作を変えなくなった。Workflows が有効な V3 チャットは常に Workflows で委譲する（→ [v2.28.0](#v2280-cli2026-10-05)）
- 📎 **Steering のライブコンテキスト**: ファイル全体を参照する `#[[file:...]]` が全サーフェスで動作する。CLI V3 では 1 行指定・行範囲指定と、1 階層のディレクトリ一覧を返す `#[[folder:...]]` も使える。CLI V3 では Steering 文書の読み込み時に参照先が展開され、セッションのファイル読み取りポリシーに従う。詳細: [公式 Steering](https://kiro.dev/docs/steering/#file-references)
- 💬 **[V3] 保存済みプロンプトをスラッシュコマンドとして実行**: ワークスペース・グローバル・MCP のプロンプトがスラッシュコマンドとして現れる。補完に引数のヒントが表示され、実行するとファイルテンプレートまたは MCP の内容を展開してからモデルへ送る。詳細: [公式 Manage prompts](https://kiro.dev/docs/cli/chat/manage-prompts/)

**変更（2件）**:
- ⚠️ 📋 **[V3] `todo_list` ツールの廃止**: V3 は `todo_list` ツールを提供しなくなり、V3 では `chat.enableTodoList` は効果を持たない。
- ⚙️ **[V3] Output style の場所**: V3 の **Output style**（v2.25.0 で追加）が、トップレベルの `/settings` メニューから `/settings display` 配下へ移動。

**セキュリティ（2件）**:
- 🔒 **ローカル状態のパーミッション**: Kiro のホーム（`~/.kiro`）の状態と過去のセッションデータを所有者のみアクセス可能にした。CLI 内蔵 changelog は、対象がすべてのエンジンが保持するセッション transcript・ログ・プロンプト履歴・設定・エージェント・プロンプトであり、以前のリリースで作られたファイルも含むと説明しています。
- 🔒 **Registry モードの MCP 設定**: registry モードで同名のローカル MCP エントリがある場合、registry サーバー自身のコマンドまたは URL を使い、サポートされるローカルの上書き設定だけを保持する。

**改善（7件）**:
- 🔁 **[V3] セッション再開**: `--resume` が、現在のローカル／クラウドの起動場所に一致する最新のセッションを選ぶ。
- 🔄 **Workflow ステップの回復**: Workflow のステップが接続失敗をその場で最大 24 時間再試行してから一時停止し、Kiro の再起動後に回答されたステップも進捗と完了の報告を再開する。表示される Workflow の所要時間は一時停止中の時間を含まない。
- ☁️ **Herdr のクラウド復元**: Herdr がサーバー再起動後にクラウドの V3 会話も復元できる（v2.26.1 で追加されたローカル V3 会話の復元とは別）。
- 📝 **差分に絞ったファイル表示**: フル TUI の write カードが、ファイル全体ではなく変更行と前後の文脈を表示する。既定では最大 40 行の差分を表示し、`Ctrl+O` または自動展開（`chat.autoExpandToolOutput`）で実行中の差分全体を表示する。
- 🧠 **非対話実行の推論 effort**: `--effort` が非対話実行にも適用される。
- 📋 **V3 エージェントの一覧**: `kiro-cli agent list` が V3 形式のエージェントも表示する。
- ⚡ **V3 の起動高速化**: 大きな `permissions.yaml` がある場合、V3 の起動が最大で約 0.5 秒速くなる。

**バグ修正（10件）**:
- 🔧 失敗した shell コマンドが出力と失敗を 1 つの `output:` ラベルの下にまとめて表示し、インデントされた行の折り返しが上書きされず、エントリがスクロールバックへ入るときに transcript の行間がずれないよう修正。
- 🔧 未知のエージェントを指定したサブエージェント要求が、既定エージェントのツールを使わずエラーを報告するよう修正。
- 🌐 selective モードの `web_fetch` の結果に上限を設け、後続リクエストが過大にならないよう修正。
- ⚡ テレメトリのエクスポートが遅くても CLI の終了が止まらないよう修正。
- 🔧 V3 の `/context` が、ホームディレクトリから起動したときにグローバル Steering を重複表示しないよう修正。
- 🔄 ファイルのリネームでアトミックに配置したエージェント設定が、再起動なしでホットリロードされるよう修正。
- 🎨 fullscreen でのドラッグコピーが、画面上の折り返し行ではなく元のメッセージテキストをコピーするよう修正。
- 🔄 V3 の Workflow ステップが、応答停止からの回復時に完了済みのツール結果を保持し、再実行しないよう修正。
- 🔧 V3 の context-gatherer サブエージェントが調査結果を親へ返すよう修正。
- 🔧 V3 の trust-all モードで、永続化可能な capability をエージェントサービスが省略した場合に承認要求を繰り返さないよう修正。

**📖 詳細解説**: [46. v2.27 新機能](../01_features/46_v227NewFeatures.md)

**出典**: [公式 Changelog v2.27](https://kiro.dev/changelog/cli/2-27/)、`kiro-cli version --changelog=2.27.0`

---

### v2.26.1 CLI（2026-09-30）

**主要な変更**: 企業プロキシの TLS インスペクション環境で [V3] が OS の証明書ストアを既定で信頼するようになり、V2 ACP の拒否通知・`--resume-id`・`--model` の扱いを修正。

**機能追加（1件）**:
- 🖥️ **Herdr でのローカル V3 会話の復元**: ターミナルペインマネージャー Herdr が、サーバー再起動後に `kiro-cli chat --agent-engine=v3 --resume-id <session-id>` を実行して、既存のローカル V3 会話を対話ペインに復元できる。

**変更（1件）**:
- 🤖 **V2 ACP の拒否通知**: ACP クライアントが拒否と正常な完了を区別できる。ターンの最終応答がコンテンツフィルタの対象になった場合、内部情報を出さずに `end_turn` ではなく `stopReason: refusal` を返す。

**バグ修正（5件）**:
- 🔒 企業プロキシの証明書を OS のストアに導入している TLS インスペクション環境で、V3 が "No model available" と表示しないよう修正。V3 は既定で OS の証明書ストアを信頼し、`NODE_USE_SYSTEM_CA` を明示した場合（`0` を含む）はその値が優先される。
- 🔧 同じ応答で要求された複数ツールのうち 1 つを `preToolUse` hook がブロックしても、V1・V2 のセッションが使える状態を保つよう修正。
- 🔌 `/mcp` で `Enter` を押したとき、選択したサーバーが有効・設定済みで、保留中の OAuth URL がある場合にだけ OAuth 認証を開始するよう修正。
- 🔧 ターミナル UI で `--resume-id` がローカルのセッションに一致しない場合に、代わりの会話を開始しないよう修正。クラウドセッションが有効なら、完全なセッション ID がローカルに見つからないときにクラウドのセッションストアを確認し、それでも解決しない場合にだけ問題を報告する。
- 🧠 `--model` が V2 の `--no-interactive` 実行に適用されるよう修正。空でない値を明示すると、選択したエージェントのモデルと、再開したセッションに保存されたモデルを上書きする。

**出典**: [公式 Changelog v2.26.1](https://kiro.dev/changelog/cli/2-26/#patch-2-26-1)

---

### v2.26.0 CLI（2026-09-30）

**主要な変更**: [V3] で再利用可能な複数ステップの Workflows をオプトインで使えるようになり、⚠️ Classic の起動時に非推奨通知が出るようになった。V3 はファイル・ツール・shell の承認チェックを厳格化。

**機能追加（1件）**:
- 🔄 **[V3] Workflows**: V3 セッションで `/settings` → **Features** → **Workflows** を有効にし、Kiro CLI を再起動して適用する（実機 2.27.1 の設定キーは `chat.enableWorkflows`）。望む結果を伝えて Kiro に Workflow を作らせるか、`/workflow run` でレシピを起動し、`/workflow` コマンドで実行を確認・管理する。詳細: [公式 Workflows](https://kiro.dev/docs/workflows/)

**変更（1件）**:
- ⚠️ 🖥️ **Classic の非推奨通知**: Classic セッションの起動時に非推奨の通知が表示される。フラグ・環境変数・保存済み設定のどれが Classic を起動したかを特定し、ターミナル UI へ切り替える手順を案内する。詳細: [公式 Terminal UI](https://kiro.dev/docs/cli/terminal-ui/#using-the-classic-interface)
  - ※v2.28.0 で、3.0 を実行できるホストの対話型 Classic セッションに 3.0 への切り替えの提案が加わった。v2.30.0 では、起動時のプロンプトで V3 への切り替えを勧める段階的な展開が始まった（→ [v2.28.0](#v2280-cli2026-10-05)、[v2.30.0](#v2300-cli2026-10-12)）

**セキュリティ（4件）**:
- 🔒 **Hook・LSP の書き込みをファイル単位で承認**: V3 の Hook と LSP による編集が、Hook ファイルの書き込み前と、リネーム・フォーマット操作で変更する各ファイルの変更前に承認を求める。
- 🔒 **MCP ツールの承認を最新に保つ**: 未信頼のワークスペースでは V3 の MCP ツールが呼び出しと再試行のたびに承認を求め、すべての MCP 呼び出しが実行前に承認がまだ有効かを確認する。
- 🔒 **未信頼ワークスペースでの shell 承認**: 未信頼のワークスペースでは、保存済みまたは広い許可があっても、V3 の shell コマンドが起動のたびに承認を求める。
- 🔒 **ツール実行直前の承認再確認**: V3 のツール実行が、動作の直前に各承認を再確認する。待機中に変更・取り消された承認は適用されない。

**バグ修正（2件）**:
- 🔒 macOS と Linux で、同じファイルにシンボリックリンクや別の表記のパスでアクセスした場合にも、V3 のファイル権限ルールが適用されるよう修正。
- 🖼️ V3 セッションの再読み込み後に、ツールが返した画像を復元するよう修正。

**📖 詳細解説**: [45. v2.26 新機能](../01_features/45_v226NewFeatures.md)

**出典**: [公式 Changelog v2.26](https://kiro.dev/changelog/cli/2-26/)

---

### v2.25.0 CLI（2026-09-28）

**主要な変更**: Powers をチャットやコマンドラインからインストール・アンインストールできるようになり、[V3] Output style、fullscreen のスクロール速度、[V3] `SessionEnd` Hook を追加。

**機能追加（4件）**:
- 🔌 **Powers のインストールとアンインストール**: ローカルの V3 セッションで `/powers install <name|path>` を実行するとカタログまたはローカルディレクトリから Power を追加し、`/powers uninstall <name>` で削除する。利用可能な Powers がすぐ更新され、現在のセッションで使える。チャットを起動せずに管理するには `kiro-cli powers install <name|path>` または `kiro-cli powers uninstall <name>` を実行する。詳細: [公式 Powers installation](https://kiro.dev/docs/powers/installation/)
- 🎨 **[V3] Output style**: V3 セッションで `/settings` を開き、Kiro の応答の書式を選ぶ。アップグレード済みのエージェントが提供する Output style も選択肢に含まれる（v2.27.0 で `/settings display` 配下へ移動）。実機 2.27.1 の設定キーは `chat.outputStyle`。詳細: [公式 Settings](https://kiro.dev/docs/cli/chat/settings/)
  - ※v2.32.0 で、V3 の `/settings display` に **Proactive**・**Explanatory**・**Learning** の出力スタイルが追加された（→ [v2.32.0](#v2320-cli2026-10-15)）
- 🖱️ **fullscreen のスクロール速度**: `/settings display` → **Full Screen** → **Scroll speed** で、マウスホイール 1 回あたりの transcript の移動量を 1・2・3 行から選ぶ（既定 2 行）。新しい **Full Screen** 画面には既存の **Start fullscreen** も含まれる。実機 2.27.1 の設定キーは `chat.fullscreenWheelRows`（公式 Settings リファレンス未掲載）。詳細: [公式 Fullscreen](https://kiro.dev/docs/cli/fullscreen/)
- 🪝 **[V3] `SessionEnd` Hook**: 新しいトリガー `SessionEnd` で、V3 セッションの終了時に Hook を実行できる。セッション単位の自動化に、後片付けなどのための確実な終了イベントを提供する。詳細: [公式 Hook types](https://kiro.dev/docs/hooks/types/)

**改善（4件）**:
- 🧠 **モデル容量の通知**: V2 が影響を受けたモデル名を示し、容量低下を正確に識別し、最初のリクエストを試行 1 回目として数え、再試行までの待ち時間をカウントダウン表示する。
- 🧠 **モデル拒否の通知**: リクエストを拒否したモデル名を表示する。
- 🎨 **transcript の表示**: 応答中のエージェント・ツール・推論の動作を見分けやすくした。
- ⚡ **セッションダッシュボードの性能**: セッション履歴が大きいワークスペースで V3 の `/sessions` が速く開く。

**バグ修正（8件）**:
- 🔧 Kiro がモデル一覧を取得できない場合にもセッションを開始できるよう修正。
- 🔧 `fs_read` が空のディレクトリを一覧したとき、出力なしではなく `(empty)` と報告するよう修正。
- 🔧 V3 が V2 と classic のセッションを空で開かず、履歴を再生するよう修正。
- 🎨 エスケープしたバッククォートやバックスラッシュの連続を含む行でも Markdown の表が正しい列を保ち、ストリーミング中のインラインコードが安定するよう修正。
- 🔒 V3 がファイルの読み取りと検索でワークスペースの `.kiroignore` ルールに従うよう修正。
- 🔐 ID が変わった後も V3 の認証が一貫するよう修正。
- 🔌 V3 の MCP OAuth が、ドキュメントに記載されたすべての `redirectUri` 形式を受け付けるよう修正。
- 🔒 V3 の `web_fetch` が、別のオリジンまたは HTTP へのリダイレクトをブロックするよう修正。

**📖 詳細解説**: [44. v2.25 新機能](../01_features/44_v225NewFeatures.md)

**出典**: [公式 Changelog v2.25](https://kiro.dev/changelog/cli/2-25/)

---

### v2.24.1 CLI（2026-09-24）

**主要な変更**: [V3] `/sessions` が既定で現在のディレクトリのセッションを表示するようになり、[V3] 引数なしの `/effort` も V2 と同じく `/model` の Effort 設定を開くようになった。

**変更（2件）**:
- ⚠️ 📋 **[V3] `/sessions` の既定を現在のディレクトリに**: V3 の `/sessions` が現在のディレクトリのセッションで開く。すべてのディレクトリを一覧するには `current workspace only` フィルタを外す（Kiro はその選択を記憶する）。公式 Settings リファレンスの対応キーは `chat.sessionDashboard.scope`（`current` / `all`、既定 `current`）。
- ⚙️ **[V3] 引数なしの `/effort` が `/model` の Effort 設定を開く**: V2 と同じ挙動になった。`/effort <level>` は引き続きレベルを直接設定する。

**バグ修正（9件）**:
- 🧠 V3 の `/clear` が保存済みの既定値に戻さず、現在のモデルと effort を保つよう修正。
- 🧠 V3 の `/chat new` が現在のモデルを保ち、effort は保存済みの値に戻すよう修正。`--model` と `--effort` は Kiro が起動時に開始するセッションにだけ適用される。
- 🎨 ステータスラインが、thinking が off または既定のときではなく、on のときだけ `thinking` を表示するよう修正。
- ☁️ Windows でも macOS・Linux と同じく、`kiro-cli --cloud` と `--repo` が `chat` サブコマンドなしで動作するよう修正。
- 🤖 V2 で `kiro_default` など組み込みエージェント名を使うカスタムエージェント設定が、無視されず再び読み込まれるよう修正。
- 🔧 連続した steering メッセージが前のメッセージを待たずにすぐエージェントへ届き、会話の compaction 中に送ったメッセージは compaction 完了までキューに入るよう修正。
- 🖱️ 応答のストリーミング中に fullscreen のスクロールがマウスホイール入力を取りこぼさないよう修正。
- 🎨 リンクの下線が周囲のテキストや表の罫線にはみ出さないよう修正。
- 🎨 transcript の完了した推論行が、ツールのステータスマーカーではなくエージェント応答のマーカーを使うよう修正（ASCII モードではプレーンな文字を使う）。

**出典**: [公式 Changelog v2.24.1](https://kiro.dev/changelog/cli/2-24/#patch-2-24-1)

---

### v2.24.0 CLI（2026-09-23）

**主要な変更**: [V3] セッション全体のツール自動承認（`/tools trust-all`）と `/sessions` のフィルタ組み合わせを追加。⚠️ プロジェクトの `.env` ファイルを chat・MCP サーバー・ツールへ自動で読み込まなくなった。

**機能追加（3件）**:
- 🔓 **[V3] セッション全体のツール承認**: `/tools trust-all` を実行すると、現在の V3 セッションの残りのツール呼び出しを自動承認する。既定では安全上の警告を表示し、有効化前に確認を求める。信頼できる環境でのみ有効にすること。詳細: [公式 Permissions](https://kiro.dev/docs/permissions/)
- 📋 **[V3] セッションダッシュボードの操作**: `/sessions` で Filter・Sort・Group の各操作を開くと選択肢がその場に表示される。`current workspace`・`main sessions`・`bookmarked` のフィルタを組み合わせられ、`includes empty` で既定では非表示の空セッションを表示する。詳細: [公式 Session management](https://kiro.dev/docs/cli/chat/session-management/)
- 🖼️ **[V2] 画像処理の回復力向上**: V2 が対応サイズを超える画像を縦横比を保って縮小し、セッションの読み込み時には保存済み履歴内の大きすぎる画像も縮小する。それでもモデルプロバイダーが画像を拒否した場合は自動で再試行し、拒否された画像をプレースホルダーに置き換えて通知を表示し、会話を続けられるようにする。詳細: [公式 Images](https://kiro.dev/docs/cli/chat/images/)

**変更（1件）**:
- ⚠️ 🔐 **環境の分離（`.env` の自動読み込み廃止）**: プロジェクトの `.env` ファイルを chat セッション・MCP サーバー・ツールへ自動で読み込まなくなった。Kiro はターミナルから引き継いだ環境で起動する。プロジェクトの `.env` の変数に依存している場合は、Kiro の起動前にシェルで export する。MCP サーバーでは、export した値をサーバー設定で参照する。詳細: [公式 MCP configuration](https://kiro.dev/docs/mcp/configuration/#environment-variables)

**改善（2件）**:
- ⚡ **ターミナルの描画**: 再描画時のレイアウトとテキストの処理の重複を減らし、リサイズしたターミナルを新しい幅で 1 回だけ描画する。
- 🖱️ **fullscreen のスクロール**: マウスホイール 1 ノッチで transcript を 1 行動かし、細かく操作できるようにした（※v2.25.0 で 1・2・3 行から選べるようになり、既定は 2 行）。

**バグ修正（11件）**:
- 🧠 アカウントで利用可能なモデルを判定できない場合、古い選択を表示せずに表示中のモデルをクリアするよう修正。
- 🎨 ツールの詳細がペインの幅を使い、展開用のヒントを 1 つだけ表示するよう修正。
- 🧠 新しい非対話 V3 セッションで、モデルを明示しない場合に `chat.defaultModel` に従うよう修正。
- ⚙️ `kiro-cli settings` が、対話の `/settings` メニューで使う設定を認識するよう修正。
- 🎨 `Ctrl+L` で画面をクリアするよう修正。それまでの出力は、inline モードではターミナルのスクロールバックに残り、fullscreen では `Page Up` で参照できる。
- 🧠 V3 の `/effort` が、モデルの組み込みレベルではなく、`chat.modelDefaults` に保存した effort レベルに `[default]` を付けるよう修正。
- 📦 macOS で、Homebrew で管理されているインストールを Kiro の内蔵アップデーターが更新せず、Homebrew に任せるよう修正。
- 💬 エージェントの作業中も、キューに入った steering メッセージがアクティビティトレイに表示され続けるよう修正。
- 🔧 長い会話で、`/transcript` と `/rewind` から全履歴を参照できる場合に、履歴アーカイブの通知を表示しないよう修正。
- 🔧 同じツールセクションの別の設定が不正でも、安全な場合はエージェント設定のアップグレードが単独で有効な権限ルールを保つよう修正。
- 🔧 V3 の `/upgrade-agent` が、レガシーおよびカスタムのエージェントディレクトリにある設定を見つけ、シンボリックリンクを置き換えずにリンク先を更新するよう修正。

**📖 詳細解説**: [43. v2.24 新機能](../01_features/43_v224NewFeatures.md)

**出典**: [公式 Changelog v2.24](https://kiro.dev/changelog/cli/2-24/)

---

### v2.23.1 CLI（2026-09-23）

**主要な変更**: `/sessions` をメインセッションに絞り込めるようになり、環境変数プレフィックス付きコマンドの承認、extended thinking、classic の `--resume-id` を修正。

**機能追加（1件）**:
- 📋 **`/sessions` のメインセッション絞り込み**: Tangent・rewind・サブエージェントなどの派生した子セッションを隠し、メインセッションだけを表示できる。

**バグ修正（4件）**:
- 🔒 環境変数のプレフィックスが付いた許可済みコマンドが、実行のたびに確認を求めないよう修正。
- 🧠 Tool Search がツールを読み込んだ後、応答に複数の thinking ブロックが含まれる場合、および classic セッションが別のツール一覧で記録された履歴を再生する場合に、extended thinking のチャットが続行できるよう修正。
- 🔧 classic の `--resume-id` が、存在しない・読めない・空・V2 専用のセッションに対してエラーを報告し、新しい会話を始めないよう修正。
- 🧹 どのエンジンでセッションを開始しても、展開済みの古い V3 エンジンのバージョンを削除するよう修正。

**出典**: [公式 Changelog v2.23.1](https://kiro.dev/changelog/cli/2-23/#patch-2-23-1)

---

### v2.23.0 CLI（2026-09-21）

**主要な変更**: thinking と effort を `/model` で設定できるようになり（V2 の引数なし `/effort` はレガシー扱い）、[V3] リポジトリを接続する前にクラウドセッションを開始できるようになった。

**機能追加（2件）**:
- 🧠 **`/model` の推論設定**: `/model` を開くと、モデルの切り替えと、選んだモデルの thinking・effort の設定を 1 か所で行える。パネルにはそのモデルが対応するオプションだけが表示され、thinking・effort の選択は今後のセッションのために保存される（モデル自体の選択の扱いは公式 Slash commands の `/model` の項を参照）。`/model` が推論設定の主なインターフェースになった。詳細: [公式 Effort](https://kiro.dev/docs/models/effort/)
- ☁️ **[V3] リポジトリ接続前のクラウドセッション**: リポジトリを接続する前にクラウドセッションを開始でき、準備ができたら `/repo` で紐付ける。ソースプロバイダーが未接続の場合は接続画面が開き、リポジトリは任意と表示される。詳細: [公式 Cloud sessions](https://kiro.dev/docs/cloud-sessions/)

**変更（1件）**:
- ⚠️ ⚙️ **V2 の引数なし `/effort` はレガシー**: V2 で引数なしの `/effort` を実行すると非推奨の警告を表示し、`/model` の Effort 設定を開く。`/effort <level>` は引き続き使える。V3 の `/effort` は独自のピッカーを開く（※v2.24.1 で V3 も `/model` の Effort 設定を開くよう統一）。本項は公式の「Reasoning controls in `/model`」節の記述を分けて掲載しています。

**改善（8件）**:
- ⏱️ **作業の進捗表示**: Kiro が作業している時間を表示し、承認や回答を待っている間はタイマーを止める。`chat.terminalTitle` を有効にすると、タイトルバーのアニメーションスピナーが動作状況を示す。
- ⚡ **ターミナルの性能**: 長い会話でストリーミング応答の描画が滑らかになり CPU 使用量が減り、fullscreen のホイールスクロールの応答も効率化。
- 🖥️ **ConEmu 対応**: ANSI 処理が有効な場合に進捗表示が動作する。
- 📦 **インストールサイズの削減**: 同梱ランタイムを圧縮し、Kiro CLI のインストールサイズを減らした。
- ⚡ **セッションダッシュボードの高速化（V3）**: 特にセッション履歴が大きい場合に `/sessions` が速く開く。
- 💬 **ツール拒否時のフィードバック（V3）**: ツール呼び出しを拒否するときに入力したフィードバックをモデルへ送り、次の動作を調整できるようにする。
- 🏷️ **応答の出典区別（V3）**: サーバーが提供した内容をモデル自身の応答と分けて保持し、出所を明確にする。
- 👻 **`/kiro` のアニメーション**: イースターエッグに、動き回るゴーストのアニメーションが加わった。

**バグ修正（16件）**:
- 🔐 ホストがシステムの CA 証明書バンドルを提供しない環境でも Kiro CLI が起動するよう修正。
- ⚙️ `settings open` が、`emacs -nw` のように引数を含む `$VISUAL` と `$EDITOR` の値を扱えるよう修正。
- 💾 `/chat load` が拡張子なしの名前を受け付け、`/chat save` が作った `.json` ファイルを読み込むよう修正。
- 🔧 V2 で読み込んだ V1 の旧会話のツール呼び出しが、cancelled ではなく記録時のステータスで再生されるよう修正。
- 🔧 ツールの使用に成功した後に終わるターンが、エラーを報告せず正常に完了するよう修正。
- 🔧 非対話実行が、汎用の内部エラーではなく失敗の理由とエラーコードを表示するよう修正。
- 🎨 再試行・停止のステータスメッセージが、想定外の制御文字でターミナルに影響しないよう修正。
- 🧠 サービスが既定のモデルを示さない場合も `/model` が利用可能なモデルを一覧するよう修正。
- 🪝 再開した V3 セッションで、`/config` と `/hooks` が表示するステータス（無効化した Hooks を含む）を保つよう修正。
- 🔧 V3 の `str_replace` が、改行コードが混在するファイルのテキストに一致するよう修正。
- 🤖 セッションのモードを再適用したとき、V3 がカスタムエージェントを保持するよう修正。
- 🔧 V3 が、セッションの読み込み直前に記録されたセッションカードを再生するよう修正。
- 🤖 V3 の非対話実行が `chat.defaultAgent` に従い、設定したエージェントが古い場合はエラーを報告するよう修正。
- 🎨 自動 compaction の後もターミナルの進捗表示が残り、ターンのキャンセル中はアイドルになるよう修正。
- 🤖 表示名で V3 のエージェントを切り替えたとき、古いフォールバック警告が残らないよう修正。
- 🖱️ fullscreen のスクロールが、トラックパッドの斜めのジェスチャーの水平成分を無視するよう修正。

**📖 詳細解説**: [42. v2.23 新機能](../01_features/42_v223NewFeatures.md)

**出典**: [公式 Changelog v2.23](https://kiro.dev/changelog/cli/2-23/)

---

### v2.22.1 CLI（2026-09-17）

**主要な変更**: ターン途中でモデルが切り替わったときの通知を追加し、[V3] のクラウドセッション・compaction・MCP 接続、Windows の終了処理、Markdown の描画を修正。

**改善（3件）**:
- 🧠 ターンが別のモデルへ移ったとき、モデル名と理由を transcript に通知する。
- 🧠 V3 の容量エラーが、影響を受けたモデルを示す。
- 💡 V3 の shell ツールカードが、コマンドの説明を平易な言葉で表示する。

**バグ修正（8件）**:
- 🔧 V3 のバックグラウンドプロセスの出力が `get_process_output` のツールカードに表示されるよう修正。
- ☁️ V3 のクラウドセッションが、ターン途中の接続リセットから回復するよう修正。
- 🔧 V3 の compaction が、不完全なコンテキストを保持せず、途中で切れた要約を再試行するよう修正。
- 🔌 `offline_access` を拒否する認可サーバーでも V3 の MCP 接続が動作するよう修正。
- 🖥️ Windows で `Ctrl+Break` を押したとき、またはコンソールウィンドウを閉じたときに Kiro CLI が正常に終了するよう修正。
- 🎨 応答内の Markdown で、入れ子のリスト・表・脚注・HTML エンティティが正しく描画されるよう修正。
- 🎨 応答とツール出力がはみ出さず、利用可能なパネル幅で折り返すよう修正。
- 💡 `Ctrl+O to toggle` などの展開ヒントが、切り替えが実際に動作する場所にだけ表示されるよう修正。

**出典**: [公式 Changelog v2.22.1](https://kiro.dev/changelog/cli/2-22/#patch-2-22-1)

---

### v2.22.0 CLI（2026-09-16）

**主要な変更**: 会話を専用のターミナル画面へ広げる `/fullscreen`（V2・V3）を追加し、[V3] セッションダッシュボードを再設計。長時間の作業の安定性も改善。

**機能追加（2件）**:
- 🖥️ **`/fullscreen`**: 現在の会話を、シェル履歴から独立したスクロール可能な専用のターミナル画面へ移す。もう一度 `/fullscreen` を実行すると inline に戻る。V2 と V3 の両方で、対話の TUI と Lite のセッションで使える。マウス・タッチパッド・キーボードでスクロールでき、クリック＆ドラッグで選択したテキストをコピーできる。今後の対話 TUI セッションを fullscreen で開始するには、`/settings` → **Display** で **Start fullscreen** を on にする（v2.25.0 以降は Display → **Full Screen** 画面に配置。実機 2.27.1 の設定キーは `chat.startFullscreen`。公式 Settings リファレンス未掲載）。詳細: [公式 Fullscreen](https://kiro.dev/docs/cli/fullscreen/)
- 📋 **[V3] セッションダッシュボードの再設計**: `/sessions` の検索・フィルタ・ソート・グルーピングの操作がセッション一覧から分離された。最終使用順のフラットな一覧で開き、最終使用・セッション名・メッセージ数でソートでき、選択を記憶する（実機 2.27.1 の設定キーは `chat.sessionDashboard.sortBy`。公式 Settings リファレンス未掲載）。`Tab` で操作部と結果の間を移動する。詳細: [公式 Session management](https://kiro.dev/docs/cli/chat/session-management/)

**改善（4件）**:
- 🔄 **compaction 中の継続性**: 自動 compaction の実行中も進行中の応答と Thinking 表示が見えたままで、キューに入れたプロンプトは compaction 後に続行する。
- 📦 **大きなツール結果（V3）**: 大きな結果をセッションとともに保存し、モデルには短いプレビューを渡す。完全な出力を失わずにコンテキスト使用量を減らす。
- 📌 **固定パスのインストール**: インストールしたバイナリが固定のパスに残るストレージ制約のある環境では、`KIRO_SKIP_BINARY_PINNING=1` を設定できる。セッション中にインストーラーがバイナリを置き換えたり削除したりする可能性がある場合は使わないこと。
- ⚡ **長時間のセッション**: サブエージェントの動作が多いときの TUI のメモリ使用量を減らした。

**バグ修正（12件）**:
- 🚦 `--require-mcp-startup` が、非対話の V3 実行の開始前に設定済みの MCP サーバーの起動を待ち、起動に失敗した場合は終了コード 3 で終了するよう修正。
- 🔧 モデルの応答が停止する直前に完全なツール呼び出しが届いた場合、V3 がターンを続行するよう修正。
- 🌐 設定したプロキシが認証情報を要求する場合、V3 がプロキシ認証の失敗を直接報告するよう修正。
- ☁️ Configuration Sync のカードが同期の有効時にだけ表示され、V3 セッションを再開したときに前のターンと分かれて表示されるよう修正。
- 🤖 シンボリックリンクの V3 エージェント設定が、相対パスの `file://` プロンプトを設定ファイルの場所から解決するよう修正。
- 📎 V3 の `/context` が、frontmatter のないグローバル・ワークスペースの Steering ファイルも含めるよう修正。
- 🤖 V3 のカスタムエージェントが、Git の working tree 内のコマンドで正しい作業ディレクトリを使うよう修正。
- ⚙️ `/settings` の画面から戻ると前の行が復元され、Status line で Esc を押すと Display に戻るよう修正。
- 🎨 再生・再開した transcript で、ターンの区切りが余分な空行なしで配置されるよう修正。
- 🎨 Thinking の後にツール呼び出しが続くとき、空のアシスタント応答マーカーなしで描画されるよう修正。
- 💡 長い shell コマンドで、コマンド本文とメタデータに対する `Ctrl+O` のヒントを 1 つだけ表示するよう修正。
- 🖼️ 画像の添付で、ファイルの拡張子が正しくない場合に検出した形式を使うよう修正。

**📖 詳細解説**: [41. v2.22 新機能](../01_features/41_v222NewFeatures.md)

**出典**: [公式 Changelog v2.22](https://kiro.dev/changelog/cli/2-22/)

---

### v2.21.4 CLI（2026-09-11）

**主要な変更**: [V3] セッション検索の対象範囲を選択可能にし、単一実行で V2 エージェントハーネスを選ぶ `--v2` フラグを追加。あわせて全設定メニューのキーボード操作を統一。

**機能追加（2件）**:
- 📋 **[V3] セッション検索の範囲選択**: `/sessions` の検索がセッションタイトル・自分のプロンプト・エージェント応答をインデックスするようになり、「Kiro が何と答えたか」からセッションを探せる。`/settings` の **Session search** で **Prompts only** と **Prompts and agent responses** を切替。**ツール出力はどちらのモードでもインデックスされない**。ローカルインデックスが prompts only の場合、`/sessions` が再構築前に一度確認する。
  - 実機 2.21.4 の対応設定キーは `chat.sessionDashboard.indexResponses`。詳細: [公式 Session management](https://kiro.dev/docs/cli/chat/session-management/)
- ⚙️ **`--v2` フラグ**: 1 回の実行を V2 エージェントハーネスで走らせる。`kiro-cli` と `kiro-cli chat` の両方で機能し、保存済みの既定値を上書きしないため既定設定は維持される。
  - 公式は「保存された `chat.agentEngine` 値より優先される」と説明しますが、**実機 2.21.4 に `chat.agentEngine` という設定キーは存在しません**。エンジン選択の実機経路は `--agent-engine v1|v2|v3`・`--v2`／`--v3`・環境変数 `KIRO_AGENT_ENGINE` です。詳細: [公式 CLI commands](https://kiro.dev/docs/reference/cli-commands/)

**変更（3件）**:
- ⚙️ **設定メニューのキーボード操作を統一**: 全設定メニューが同一のキー割り当てに従う。`Up`／`Down` で行移動、`Right` または `Enter` で値変更・オプション選択・サブメニュー展開、`Left` で逆方向の値変更、`Esc` で戻る。対象は `/settings`・Display・Status line・Theme・`/verbosity`。
- 🎨 **Response indicator の導入（左ステータスレールの撤去）**: 左側のステータスレールを廃止し、エージェント色の小さなドットで各エージェント応答を示す方式に置き換え。
- 💡 **`/verbosity` プレビューのキー変更**: `/verbosity` 内で `Ctrl+X` がプレビューを hidden / mini / expanded と循環（`Ctrl+P` も当面は機能します）。

**バグ修正（2件）**:
- 🔧 ターンが失敗した際に、保留中の承認・質問プロンプトを自ら解除してツールカードを cancelled 扱いにするよう修正（応答不能なモーダルに取り残されない）。ただし crew セッションや実行中の spec タスクが所有するプロンプトは開いたまま維持されます。
- 🔧 [V3] `--resume-id`・`/chat`・セッションピッカーで tangent セッションを再開したとき、ステータスラインに `↯ tangent-N` チップが表示されるよう修正。

**📖 詳細解説**: [40. v2.21 新機能](../01_features/40_v221NewFeatures.md)

**出典**: [公式 Changelog v2.21.4](https://kiro.dev/changelog/cli/2-21-4/)、`kiro-cli version --changelog=2.21.4`

---

### v2.21.3 CLI（2026-09-10）

**主要な変更**: [V3] インストール済み Powers が `/` コマンドピッカーに表示されるようになり、V3 のセッション一覧・モデル選択・MCP ツール一覧・コードナビゲーションを中心に修正。

**機能追加（1件）**:
- 🔌 **[V3] Powers を `/` コマンドピッカーに表示**: インストール済みの Powers が `/` のコマンドピッカーに現れる。Powers 自体は v2.16.2 で V3 セッションへの Agent Plugin 形式の読込に対応済み、v2.20.1 で確認用の `/powers` が追加されており、本版は呼び出し経路の拡張です。

**バグ修正（9件）**:
- 🔧 [V3] 即時再起動後もモデル・モード・effort の選択が維持されるよう修正。
- 🔧 [V3] 完了したツールカードに `code` ツールの結果が含まれるよう修正。
- 🔧 [V3] session-list リクエストの直前に作成されたセッションが一覧から欠落しないよう修正。
- 🔧 [V3] エージェント設定の `model:` 指定が、セッションで提供されるモデル一覧に対して解決されるよう修正。
- 🔧 [V3] 失敗したツール呼び出しが生の JSON ではなく平易なエラーメッセージを表示するよう修正。
- 🔧 [V3] コードナビゲーションで外部ライブラリの JAR 内にある Java 定義を読めるよう修正。
- 🔌 [V3] セッション中に MCP を無効化した際、利用可能な MCP ツール一覧が更新されるよう修正。
- 🔒 [V3] `logbash` / `logzsh` 経由で実行される shell コマンドにも承認ルールが適用されるよう修正（常に承認を求める挙動の解消）。
- 📊 `/usage` の非対話出力が、1 行要約ではなくプラン・上限・使用率の全内訳を再び表示するよう修正。

**出典**: [公式 Changelog v2.21.3](https://kiro.dev/changelog/cli/2-21/#patch-2-21-3)、`kiro-cli version --changelog=2.21.3`

---

### v2.21.2 CLI（2026-09-08）

**主要な変更**: ⚠️ [V3] が再描画をまたいで端末履歴を既定で保持するようになり（`chat.preserveScrollback` の既定値変更）、起動速度と `/settings` の操作説明も改善。

**変更（1件）**:
- ⚠️ 🎨 **[V3] 端末履歴の保持が既定に（`chat.preserveScrollback` の既定値変更）**: V3 が再描画をまたいで端末履歴を既定で保持するようになった。従来の clear-and-repaint 動作に戻すには `chat.preserveScrollback` を `false` に設定する。
  - 実機 2.21.4 で本キーの既定値が `true` であることを確認しました（v2.20.0 で `/settings display` にトグルが追加された時点の既定は `false`）。詳細: [04_reference/01_settings](../04_reference/01_settings.md)

**バグ修正（6件）**:
- 🔧 [V3] shell ツールの出力が、部分行を複数エントリに分けず同じ行を更新するよう修正。
- ⚡ Kiro CLI が入力プロンプトに到達するまでの時間を短縮。
- 💡 `/settings` の全フッターが、選択中の行で `Enter` が何をするかを説明するよう改善。
- 🎨 入力中やターン実行中にプロンプトのフッターヒントが消えても、チャットが跳ねないよう修正。
- 🎨 agent monitor やセッションダッシュボードから抜けた際に会話を再出力しないよう修正。
- 💡 agent swap が通知と挨拶を即座に表示するよう修正。

**出典**: [公式 Changelog v2.21.2](https://kiro.dev/changelog/cli/2-21/#patch-2-21-2)

**注記**: 本版は CLI 内蔵 changelog（`kiro-cli version --changelog=all`）に含まれておらず、公式 Changelog ページの Patches セクションを一次情報としています。

---

### v2.21.1 CLI（2026-09-03）

**主要な変更**: ビジー表示（スピナー）の文言をカスタマイズできる設定が追加され、ターミナル UI におけるワークスペース設定の優先順位が是正。

**機能追加（1件）**:
- 🔧 **スピナー文言のカスタマイズ（`chat.enableCustomSpinnerVerbs` / `chat.spinnerVerbs`）**: 待機中に表示されるビジーインジケーターの動詞を自分の文言に差し替えられる。詳細: [04_reference/01_settings](../04_reference/01_settings.md)

**変更（1件）**:
- ⚙️ **ワークスペース `cli.json` の優先順位を是正**: ターミナル UI で、ワークスペースの `cli.json` 設定がグローバル設定より優先されるようになった。

**バグ修正（4件）**:
- 🔧 [V3] 非対話実行がクリーンに終了し、再開した会話を出力に繰り返さず、中断時に起動済みプロセスを停止するよう修正。
- 🔧 [V3] 中断された `--output-format stream-json` 実行が、終了前にエラーを報告するよう修正。
- 🔧 [V3] モデルを設定していないエージェントが、保存済みのモデルおよび effort の既定値を使用するよう修正。
- 🔧 [V3] SessionStart Hook の内容が全ターンで利用可能なまま維持され、Steering / Skill ファイルの変更時に重複通知を送らないよう修正。

**出典**: [公式 Changelog v2.21.1](https://kiro.dev/changelog/cli/2-21/#patch-2-21-1)

**注記**: 本版は CLI 内蔵 changelog（`kiro-cli version --changelog=all`）に含まれておらず、公式 Changelog ページの Patches セクションを一次情報としています。

---

### v2.21.0 CLI（2026-09-01）

**主要な変更**: [V3] セッションダッシュボード（`/sessions`）と設定パネル（`/config`）を追加し、Kiro Web にアップロードしたクラウド設定を新規ローカル V3 セッションへ適用できるようになった。

**機能追加（3件）**:
- 📋 **[V3] セッションダッシュボード**: `/sessions` を開く、または `kiro-cli chat --sessions` を実行すると、ローカルまたはクラウドに保存された過去セッションを閲覧・検索・再開・整理できる。**V3（KAS）エンジン限定**で、V2 では利用できません。詳細: [公式 Session management](https://kiro.dev/docs/cli/chat/session-management/)
  - ※v2.22.0 で再設計（操作部と一覧の分離・ソートの記憶）、v2.24.0 で Filter/Sort/Group のインライン表示とフィルタの組み合わせ、v2.24.1 で既定の表示範囲が現在のディレクトリに変更されました（→ [v2.22.0](#v2220-cli2026-09-16)・[v2.24.0](#v2240-cli2026-09-23)・[v2.24.1](#v2241-cli2026-09-24)）。
- 🔧 **[V3] 設定パネル**: ローカルまたはクラウドの V3 セッションで `/config` を実行すると、設定済みの agents・MCP servers・Powers・Steering・Skills・Hooks を 1 画面で確認できる。ソース情報が利用可能な場合、各項目を local / cloud / both として識別表示する。詳細: [公式 Configuration](https://kiro.dev/docs/configuration/)
- ☁️ **[V3] ローカルセッションへのクラウド設定適用**: Kiro Web の Configuration Sync で個人の `.kiro` 設定をアップロードする。クラウドセッションはアップロード済み設定を自動で使用し、**Apply your cloud configuration to local sessions** を有効化すると、ローカルの `.kiro` ディレクトリにファイルを書き込まずに、新規ローカル CLI セッションでクラウドの Steering・カスタムエージェント・Skills・Powers・Hooks を読み込む。詳細: [公式 Cloud configuration](https://kiro.dev/docs/web/cloud-configuration/)

**バグ修正（7件）**:
- 🎨 Preserve scrollback 有効時に、完了したターンが viewport を移動させたり端末履歴を再生したりせずにプロンプトとツール出力を表示し続けるよう修正（iTerm を含む）。
- 💡 エージェント名を指定せずに `/agent swap` を実行するとエージェントピッカーが開くよう変更。
- 📋 [V3] 実行終了時に完了したタスクリストの状態を表示し続け、新しいプロンプトを送信した時点でクリアするよう修正。
- 🔧 V2 の Java ナビゲーションが、外部ライブラリのシンボルで逆コンパイルされたソースを開くよう修正。
- 🎨 [V3] 各ターンのエラーを 1 回だけ表示し、アクセントバーとステータスドットの色を一致させるよう修正。
- 🔌 [V3] MCP ツールカードが、表示タイトルが異なる場合でも正しい発信元サーバーを表示するよう修正。
- 🔧 [V3] セッションの作成・再開時に、session-start ツールカードが誤った cancelled ステータスなしで表示されるよう修正。

**📖 詳細解説**: [40. v2.21 新機能](../01_features/40_v221NewFeatures.md)

**出典**: [公式 Changelog v2.21](https://kiro.dev/changelog/cli/2-21/)

**注記**: 本版は CLI 内蔵 changelog（`kiro-cli version --changelog=all`）に含まれておらず、公式 Changelog ページを一次情報としています。実機 2.21.4 の内蔵 changelog は v2.21.4 と v2.21.3 の 2 件のみを保持します。

---

### v2.20.2 CLI（2026-08-31）

**項目（2件）**:
- 🔧 Kiro がアンケートの履歴を保存できないとき（読み取り専用の環境を含む）に、フィードバックのアンケートが毎セッション表示される問題を修正。
- 🔧 [V3] 再開したチャットが、read・edit・shell・process の各ツールの結果の元の内容と書式を保持するよう修正。

**出典**: [公式 Changelog v2.20（Patches 節）](https://kiro.dev/changelog/cli/2-20/)

**注記**: 公式の Patches 節は、v2.20.2 の 2 項目を、分類を付けずに掲載しています（専用ページ `https://kiro.dev/changelog/cli/2-20-2/` は 404）。実機 2.37.1 は v2.20.2 の CLI 内蔵 changelog を保持しないため、公式のみを出典としています。前回までの反映では、この版が漏れていました。

---

### v2.20.1 CLI（2026-08-27）

**主要な変更**: [V3] `/powers` によるインストール済み Powers の表示を追加し、Windows の自動更新、長時間セッションの認証、V3 のセッション・認証・subagent 回復を含む安定性を改善。

**機能追加（1件）**:
- 🔌 **[V3] `/powers`**: インストール済みの Powers を表示。Powers 自体は v2.16.2 で V3 セッションへの Agent Plugin 形式の読込に対応済みであり、本版はその確認用コマンドを追加したものです。

**バグ修正（12件）**:
- 🔧 `app.disableAutoupdates` が Windows の更新ダウンロードを停止し、installer が temp ディレクトリに蓄積しないよう修正。
- 🎨 agent monitor 出力ペインでキーを押し続けて高速スクロールしても停止・スキップしないよう修正。
- ⚡ 冗長な認証・プロフィール呼び出しを削除し、チャット起動レイテンシを削減。
- 🔐 長時間セッション中のバックグラウンド CLI 更新後に発生する認証失敗を修正。
- 🔧 tools / hooks の表示が、切り詰め・失敗・実行中 subagent の出力を正確に報告するよう修正。
- 🔧 次のプロンプト読込に失敗したチャットが無限に再試行せず、エラーでセッションを終了するよう修正。
- 🔧 [V3] `/chat load` / `/chat save` が `~` で始まるパスを受け付けるよう修正。
- 🔧 [V3] リモート `$schema` 参照を含む JSON ファイルを書き込めるよう修正。
- 🔐 [V3] リクエスト中に期限切れとなった資格情報を、ターンを終了せず更新するよう修正。
- 🔧 [V3] 停止したモデル応答がハングせず自動回復するよう修正。
- 🔧 [V3] 停止した subagent が親ターンをブロックせずタイムアウトするよう修正。
- 🔧 `chat.historyMode` が TUI により書き込まれていても `kiro-cli settings` で無効な設定として拒否される問題を修正。

**出典**: `kiro-cli version --changelog=2.20.1`、[公式 Changelog v2.20.1](https://kiro.dev/changelog/cli/2-20/#patch-2-20-1)

**注記**: 公式 Changelog はパッチ日（2026-08-27）を掲載しますが、個別パッチの詳細本文は掲載していません。上記の追加1件・修正12件の詳細は CLI 内蔵 changelog を一次情報として採用しています。

---

### v2.20.0 CLI（2026-08-26）

**主要な変更**: [V3] `/spec run` の全画面タスク実行ビューと、`/settings display` の Preserve scrollback トグルを追加。会話再開・大容量出力・認証・MCP の安定性も改善。

**機能追加（2件）**:
- 📋 **[V3] 全画面 Spec タスク実行**: `/spec run <name>` で専用の全画面タスク実行ビューを開く。リアルタイム進捗を追跡し、実行開始前にタスクスコープを選択できる。
- 🎨 **Preserve scrollback**: `/settings display` に、overflow とリサイズ時の再描画をまたいで端末履歴を保持するトグルを追加。現行設定キー `chat.preserveScrollback` の初出バージョンは今回の一次情報から断定しない。
  - ※**v2.21.2 で [V3] の既定が保持側（`true`）へ変更**されました。本版追加時点の既定は `false` です。

**バグ修正（9件）**:
- 🔧 読み込んだチャットが完全なターン、中断されたツール、ツール出力を保持するよう修正。
- 🔧 過大なリクエストで会話圧縮とリトライを自動実行し、単一メッセージが収まらない場合のエラーを明確化。
- 🔧 [V3] 大きな shell 出力を完全に保存し、再開したチャットの速度を低下させないよう修正。
- 🔧 [V3] Web 検索・取得ページ・プロセス出力が再開したチャットで正しく再生されるよう修正。
- 🔐 [V3] サインインエラーで汎用メッセージでなく根本原因を表示するよう修正。
- 🔧 [V3] チャットの開始・再開時に hook status を正しく表示するよう修正。
- 🔐 [V3] MCP OAuth サインインが再接続後も安定して継続するよう修正。
- 🔐 [V3] レジストリから追加した MCP サーバーが設定済み資格情報を失わないよう修正。
- 🔧 [V3] チャット再開時に MCP tool result が正しく再生されるよう修正。

**📖 詳細解説**: [39. v2.20 新機能](../01_features/39_v220NewFeatures.md)

**出典**: [公式 Changelog v2.20](https://kiro.dev/changelog/cli/2-20/)、`kiro-cli version --changelog=2.20.0`

---

### v2.19.2 CLI（2026-08-25）

**項目（22件）**:
- 📡 非対話モードで、`--output-format stream-json` が実行イベントを JSON Lines として stdout に出力し、プログラムから使える（V2 と V3）。
- 🖼 プロンプトで参照した画像のパスが、ローカルセッションで画像を添付する。
- 🔌 [V3] MCP OAuth が、セットアップの詳細を URL で提供するサーバーを認証できる。
- 🔄 [V3] エージェント設定を V3 形式へ自動でアップグレードするかを、V3 が尋ねるようになった。
- 🧭 [V3] spec モードは、プロンプトの言い回しから推測せず、明示的な選択を必要とする。
- 🤖 サブエージェントが、承認を求めずに、親セッションの `/tools trust-all` を継承する。
- 📊 Classic CLI の `/usage` が、現在の使用量とプランの上限との比較を表示する。
- 🐚 shell ツールが、コマンドが失敗したとき、エラーメッセージとともにコマンドの出力を表示する。
- 🪟 ツールの詳細が、Windows や区切り文字が混在するパスのファイル名を正しく表示し、タイムアウトの詳細を汎用のメッセージに置き換えずに保つ。
- 🔍 [V3] `grep_search` と `file_search` が、ファイルの読み取り権限を明示していないセッションでも結果を返す。
- 🔍 [V3] `grep_search` が、パス区切りを含む include パターンに一致する。
- 📝 コードブロックで終わるストリーム応答が、ブロックを正しく閉じる。
- 🖥 ツールと shell の出力に含まれる端末のエスケープシーケンスが、V2 と V3 のセッションの TUI で表示の乱れを起こさない。
- 🗜 [V3] 自動のコンテキスト compaction を無効にする設定が、正しく効く。
- 🪝 [V3] 無効な hook のマッチャーが、hooks の読み込み時に分かりやすい警告を表示する。
- 🔌 [V3] MCP OAuth のサインインが、登録済みのコールバック URL を要求するサーバーで動く。
- 🔌 [V3] セッションの開始が、利用できない MCP サーバーを無期限に待たない。
- 🔌 [V3] MCP ツールが、サーバーが構造化された結果を返すときに正しく動く。
- 🔁 [V3] ツールの再試行が、引数の型の不一致で失敗しない。
- 📡 [V3] チャットが、一時的なセキュア接続の失敗から回復する。
- ⏹ [V3] 中断されたツール呼び出しが、止まった理由を説明する。
- 🔒 [V3] Windows の `cmd` コマンドの解析が fail closed になり、引用符でエスケープした 2 つ目のコマンドで承認を回避できない。

**出典**: [公式 Changelog v2.19（Patches 節）](https://kiro.dev/changelog/cli/2-19/)

**注記**: 公式の Patches 節は、v2.19.2 の 22 項目を、分類を付けずに掲載しています（専用ページ `https://kiro.dev/changelog/cli/2-19-2/` は 404）。実機 2.37.1 は v2.19.2 の CLI 内蔵 changelog を保持しないため、公式のみを出典としています。前回までの反映では、この版が漏れていました。公式が `[V3]`・`V2 and V3`・`V3` と明記している項目はそのとおりに示し、次の項目は V2 専用か両対応かが公式に記載されていないため**未確認**です: 画像のパス、サブエージェントの `/tools trust-all` の継承、shell ツールの出力、ツールの詳細のファイル名、コードブロックで終わるストリーム応答。最後の項目（Windows の `cmd` の解析）は、公式が「V3 Windows `cmd`」と書いています。

---

### v2.19.1 CLI（2026-08-21）

**主要な変更**: tmux 3.7 より前の環境での再描画、`/knowledge` のサブコマンドの自動補完、シェル承認の「Always allow」の提示条件などの修正と、V3 のファイル検索が `.kiroignore` で拒否されたパスを返さないようにする修正が中心。

**バグ修正（7件）**:
- 📡 tmux 3.7 より前や、同期出力に対応しない端末で、長い会話の確定時にコンテンツを段階的に再描画しないよう修正。
- 🔧 [V3] `/knowledge` の自動補完が、対応する 6 つのサブコマンドを一覧し、`rm` が `remove` の別名として動作するよう修正。
- 🎨 TUI を終了したとき、端末の書式がリセットされ、下線などの属性が親シェルへ持ち越されないよう修正。
- 🔧 [V3] シェルの承認で、Kiro が決定を保存できるときだけ **Always allow** を選べるよう修正。
- 📡 [V3] リクエストの送信中に接続が閉じたとき、ターンを再試行するよう修正。
- 🔧 [V3] ファイル以外のツールの出力が上限を超えたとき、同じ呼び出しを繰り返さず、そのツールに合わせた回復の選択肢を示すよう修正。
- ⚡ [V3] セッションの開始が速くなるよう修正。

**セキュリティ（1件）**:
- 🔒 **[V3] `grep_search`/`file_search` の `.kiroignore` 漏出防止**: V3 のファイル検索が `.kiroignore` を尊重し、無視されたパスを結果に含めない。

**出典**: [公式 Changelog v2.19（Patches 節）](https://kiro.dev/changelog/cli/2-19/)、`kiro-cli version --changelog=2.19.1`

**注記**: 公式の Patches 節は、v2.19.1 の 8 項目を、分類を付けずに掲載しています（専用ページ `https://kiro.dev/changelog/cli/2-19-1/` は 404）。本節の分類（バグ修正・セキュリティ）は、以前に CLI 内蔵 changelog を出典としていたときのものを引き継いでいます。件数は公式の 8 項目と一致し、文言は公式の記述に合わせました。以前の記述は「公式には日付のみ掲載」としていましたが、現在の公式は本文を掲載しています。`[V3]` の表記は公式の記述によるもので、公式が「V3」と明記していない項目（tmux・端末の書式の 2 件）の V2／V3 の適用範囲は**未確認**です。
---

### v2.19.0 CLI（2026-08-19）

**主要な変更**: サブエージェントのアイドルタイムアウト設定（`api.subagentTimeout`）と spec review 画面へのマウス対応の追加、およびストリーム安定性・認証周りの多数のバグ修正が中心。

**機能追加（4件）**:
- 🔧 **サブエージェントのアイドルタイムアウト（`api.subagentTimeout`）**: 停止したサブエージェントが親ターンをハングさせなくなり、子エージェントごとにアイドル期限（既定 3600秒）が設定可能に。詳細: [02. Subagents](../01_features/02_Subagents.md)
- 🎨 **Spec review screen のマウス対応**: スクロールでのナビゲーションとクリックでのカーソル位置指定に対応、`m` キーでトグル。詳細: [18. Terminal UI](../01_features/18_TerminalUI.md)
- 📋 **[V3] セッション再開ピッカーのAI生成タイトル**: session resume ピッカーに最初のプロンプトを要約した短いAI生成タイトルが表示され、似たセッションを識別しやすくなった。詳細: [09_v3/](../09_v3/README.md)
- 🔌 **[V3] MCP protocol revision 2026-07-28 対応**: このprotocol revisionを要求するMCPサーバーが接続可能に。詳細: [09_v3/](../09_v3/README.md)

**変更（2件）**:
- ⚙️ エージェント実行中に入力したスラッシュコマンドが自動実行されるように変更: 読み取り専用コマンドは即時、それ以外はターン終了時に実行。
- ⚙️ 利用不可なツールへの呼び出しが、ターン終了まで持ち越されず即時に失敗するよう変更。

**バグ修正（25件）**:
- 📡 応答ストリームが停止したままターンがハングしないよう、アイドル監視（60秒で警告、300秒でキャンセル）を追加。`api.streamIdleSoftTimeout`/`api.streamIdleHardTimeout` で調整可能。
- 📡 スロットリング・5xx・接続切断（ストリーム中の切断含む）を自動的にバックオフ付きでリトライし、リトライバナーに表示。
- 📡 ストリーミング応答の既定タイムアウトを、より短いリクエストタイムアウトではなく 3600秒（60分）の壁時計タイムアウトに変更（長い応答が途中で切られなくなった）。`api.timeout` で上書き可能（より短い値への変更含む）。
- 🔧 コンテキストウィンドウのオーバーフローでリトライループに陥らず、自動圧縮が発火するよう修正。
- 🔧 圧縮自体がオーバーフローした場合でも、最も古い履歴を破棄してコンテキストオーバーフローから復帰できるよう修正。
- 🔐 ターン中の認証期限切れでターンが終了せず、トークンを更新してリトライするよう修正（V2/V3）。
- 🔐 更新でバイナリの実行位置が変わった後も認証リフレッシュとセッションコマンドが動作するよう修正。
- ⚙️ `/goal` が一時的なエラーをバックオフ付きでリトライするよう修正（停止しない）。
- 💡 goal 実行中の `Ctrl+C` がCLI全体を終了せず、goal をキャンセルするよう修正。
- 🔧 認識されないスラッシュコマンドが、モデルへのチャットとして送信されず拒否されるよう修正。
- 💡 サブエージェントの承認待ち中にアクティブなツールを表示するよう修正。
- 🎤 音声入力ヘルパーの失敗が「No speech detected」と誤表示されないよう修正。
- 🔧 `/context clear` で削除したエントリが、agent設定の再読み込み時に再表示されないよう修正。
- 🔧 agent設定で以前削除したリソースを再宣言すると再アタッチされるよう修正。
- 🔧 キャンセルされたhookが、同じhookの後続実行に影響しないよう修正。
- 🔧 `fileMatch`・`manual` inclusionのsteeringファイルが、globマッチで自動注入されないよう修正。
- 🔐 レジストリMCPサーバーが既定のOAuthスコープを注入しないよう修正（Atlassian authv2認証の修正）。
- 🔧 終了時に余分な文字がシェルへリークしないよう修正。
- 🔧 [V3] 確認・エラーメッセージが次の入力まで表示され続けるよう修正。
- 🔧 [V3] `/model` で利用不可なモデルを選んだ際、アクティブなモデルが保持されるよう修正。
- 🔒 [V3] ファイルシステム権限ルールがディレクトリルートに正しくマッチするよう修正。
- 🔧 [V3] JSON agentプロファイルの任意文字列フィールドで `null` が受け付けられるよう修正。
- 🔌 [V3] セルフホストMCPレジストリのカタログ取得が403を返さないよう修正。
- 🔧 [V3] steering文書とスラッシュコマンドがセッション間でリークしないよう修正。
- 💡 [V3] 起動直後、モデルロード未完了時にモデル一覧が空にならないよう修正。

**出典**: `kiro-cli version --changelog=all`（`kiro-cli version --changelog=2.19.0`）、[公式Atomフィード](https://kiro.dev/changelog/feed.atom)、[公式Changelog v2.19](https://kiro.dev/changelog/cli/2-19/)

**注記**: CLI内蔵changelogの日付は2026-08-18ですが、公式サイト表示日（2026-08-19）を採用しています（1日差異）。

---

### v2.18.1 CLI（2026-08-14）

**主要な変更**: [V3] の `/spec view` が、要約の項目から完全な文書を開き、文書ごとのコメントを保持してレビューの修正依頼として送れるようになったことと、`tar` の危険なフラグが信頼済みの `tar` でも承認を必要とするようになったことが中心。

**変更（1件）**:
- ⚙ **[V3] `/spec view` のインラインレビュー**: 要約の項目から完全な文書を開く。文書を切り替えても、各文書のコメントはステージされたまま残り、現在の文書のコメントを修正依頼として送れる。

**セキュリティ（1件）**:
- 🔒 **`tar` の危険なフラグに承認が必要**: 基本の `tar` コマンドが信頼済みでも、`tar --use-compress-program` と `tar --to-command` は承認が必要になる。

**バグ修正（7件）**:
- 🔧 完了したタスクが、アクティビティトレイの両方のレイアウトで `[done]` を含み、アイコンが無効でもスクリーンリーダーが状態を識別できるよう修正。
- 🎨 ライブの thinking インジケーターが、推論テキストが届く前に、アクティブなエージェントのバーの色を使い、なければブランドカラーを使うよう修正。
- 🔧 Display Settings で `Enter` を押したとき、パネルを閉じる前にフォーカス行をもう一度トグルしないよう修正。
- 🔧 V2 のサブエージェントが、設定されたステージごとのモデル上書きを尊重するよう修正。
- 🔧 セッション中にエージェントや MCP の設定ファイルが変わっても、`/context` のエントリが消えないよう修正。
- 🔧 `/goal --max N <description>` が、オプションを説明の一部として扱わず、指定した反復回数の上限を適用するよう修正。
- 🔧 クリップボードへのコピーに失敗したとき、MCP OAuth が認可 URL を選択可能なテキストとして表示するよう修正。

**出典**: [公式 Changelog v2.18（Patches 節）](https://kiro.dev/changelog/cli/2-18/)、`kiro-cli version --changelog=2.18.1`

**注記**: 公式の Patches 節は、v2.18.1 の 9 項目を、分類を付けずに掲載しています（専用ページ `https://kiro.dev/changelog/cli/2-18-1/` は 404）。以前は公式未掲載としていましたが、現在は掲載されています。本節の分類（変更・セキュリティ・バグ修正）は、以前に CLI 内蔵 changelog を出典としていたときのものを引き継いでいます。以前の記述は `tar` の 2 フラグを「ブロック」としていましたが、公式は「信頼済みの `tar` でも承認が必要」と書いているため、公式の記述に改めました。`[V3]` の表記がない項目（`[done]` の表示・thinking インジケーター・Display Settings・`/context`・`/goal --max`・MCP OAuth の認可 URL）の V2／V3 の適用範囲は**未確認**です。
---

### v2.18.0 CLI（2026-08-12）

**主要な変更**: オンデバイス音声入力 **`/voice`** の追加と、**Cloud Sessions の既定オプトイン化（破壊的変更）**、**Spec review screen**、**Nested AGENTS.md steering** が中心。

**機能追加（4件）**:
- 🎤 **`/voice`（オンデバイス音声入力）**: `/voice`・`Ctrl+O`・`Space` 長押しで録音開始、発話中は部分テキストがストリーム表示、`Enter` または無音自動停止で確定。既定で Whisper によるオンデバイス文字起こし（音声はマシン外に送信されずクラウド API キー不要）。モデルは初回利用時に明示確認の上1回だけダウンロード。`--continuous` でハンズフリー連続対話。詳細: [37. Voice Mode](../01_features/37_VoiceMode.md)
  - 詳細: [Voice mode（公式）](https://kiro.dev/docs/cli/voice/)
- 🔧 **[V3] Spec review screen**: spec フェーズのチェックポイントで `Ctrl+X` を押すとフェーズ文書をその場で読み、変更したい箇所に行コメントをステージング可能。チェックポイント質問への回答時に全ステージ済みコメントが1件の修正依頼としてまとめてエージェントへ送信される。
- 🔧 **[V3] Nested `AGENTS.md` steering**: `AGENTS.md` がワークスペースツリー内の任意の場所（ワークスペースルート・`~/.kiro/steering/` に限らず）で steering コンテキストとして読み込まれるようになった。コードの隣に配置すれば他の steering ファイルと共にエージェントが認識。詳細: [23. Agent Steering](../01_features/23_Steering.md)
- 📋 **[V3] セッション履歴の CLI・IDE 間共有**: 同一フォルダを含む CLI と IDE ワークスペース間でセッション履歴が共有されるようになった。

**変更（2件）**:
- ⚠️ **Cloud Sessions が既定オプトインへ変更（破壊的変更）**: 管理者が Kiro コンソールで Cloud Sessions を明示的に有効化しない限り無効。未設定のトグルは「無効」に解決されるため、これまで未設定の組織は管理者オプトインまで利用不可。詳細: [36. Cloud Sessions](../01_features/36_CloudSessions.md)
- 🧠 **Extended thinking がモデル Auto 設定でも動作**: モデルが Auto 設定の場合でも extended thinking が機能するよう変更。

**バグ修正（8件）**:
- 📡 長時間実行ツール呼び出し後の最初のリクエストで発生する「dispatch failure」ネットワークエラーを修正。
- 🔧 [V3] Sub-agent の行が、インライン表示と `Ctrl+G` モニターの両方で実行中ツール名を表示するよう修正。
- 🔧 [V3] 無効化されたレジストリ MCP サーバーが `/mcp` レジストリモードで非表示にならず表示され続けるよう修正。
- 🔧 [V3] spec 実行の design フェーズで、説明なく即座に失敗した sub-agent が表示される問題を修正。
- 🔧 [V3] Windows シェルコマンドの既定が COMSPEC でなく PowerShell になるよう修正。
- 🔧 [V3] リモートセッション・cloud config が `HTTP_PROXY` 環境設定を尊重するよう修正。
- 🔧 [V3] MCP サーバーが起動時の失敗リトライループで固着しないよう修正。
- 🔧 [V3] skill が自前の `node_modules` をベンダリングしている場合のファイル監視によるファイル記述子枯渇（`git` 等のコマンド失敗を招く）を修正。

**出典**: `kiro-cli version --changelog=all`、[公式Atomフィード](https://kiro.dev/changelog/feed.atom)（published 2026-08-12T21:00:00.000Z）、[公式Changelog v2.18](https://kiro.dev/changelog/cli/2-18/)、[Voice mode（公式）](https://kiro.dev/docs/cli/voice/)

**注記**: 公式Webの見出しは「Cloud sessions are now opt-in, so organizations that never set the toggle will find them disabled」（既定無効化という破壊的変更を明示）。CLI内蔵changelogは「Cloud sessions now support enterprise governance controls」という別表現で破壊性が明示されないため、**利用者影響の大きい公式Web側の表現を採用**しています。内蔵changelogは本体14項目（機能追加4／変更2／修正8）ですが、公式Webは主要機能4件として提示しており粒度が異なります。

---

### v2.17.0 CLI（2026-08-11）

**主要な変更**: マネージドクラウドサンドボックスでセッションを実行する **Cloud Sessions（プレビュー）** の追加が中心。

**機能追加（1件）**:
- ☁️ **Cloud Sessions（プレビュー）**: `kiro-cli --cloud`（または `kiro-cli chat --cloud`）でマネージドクラウドサンドボックス上でセッションを実行。`--repo` または `/repo` ピッカーでリポジトリを紐付け。切断してもエージェントは作業を継続し、`--resume-id` で別マシンから再開可能。クラウド・ローカルセッションはセッションピッカーに共に表示される。IAM Identity Center 利用組織向けには、管理者が **Cloud Sessions (Preview)** 設定で管理（旧称 **Kiro Web (Preview)**）。既存有効化組織は継続有効、新規組織は要オプトイン。詳細: [36. Cloud Sessions](../01_features/36_CloudSessions.md)
  - 詳細: [Cloud sessions（公式）](https://kiro.dev/docs/cloud-sessions/)
  - ※v2.32.0 で、V3 の非対話実行が `--cloud` と `--repo` に対応し、プレーンテキスト出力にクラウドセッション ID が出力されるようになった（→ [v2.32.0](#v2320-cli2026-10-15)）

**改善（3件）**:
- 💡 スラッシュコマンドメニューが部分文字列一致に対応（`/pact` で `/compact` を検出）、前方一致を優先ランク付け。
- ⚡ TUI での高速入力時のタイピング応答性向上。
- 📋 Subagent モニターのリストナビゲーションが `Ctrl+D`（下）・`Ctrl+U`（上）でラップアラウンド。

**バグ修正（3件）**:
- 🔧 tmux・Zellij での spec・ワークフローのフリーテキスト入力でテキストカーソルが消える問題を修正。
- 💡 使用不可なリクエスト済み agent について、「見つからない」ではなく理由を説明するよう修正。
- 🎨 プロンプトバーのファイル・ペーストチップが全テーマで判読可能な高コントラスト表示になるよう修正。

**出典**: [公式Changelog v2.17](https://kiro.dev/changelog/cli/2-17/)、[公式Atomフィード](https://kiro.dev/changelog/feed.atom)（published 2026-08-11T21:00:00.000Z）

**注記**: ローカルCLIの内蔵changelogには本バージョンが含まれないため、公式ページを一次情報としています（内蔵changelogの疎密問題）。

---

### v2.16.2 CLI（2026-08-06）

**主要な変更**: バグ修正・運用向け改善のみ（パッチ）。Agent Plugin 形式 Powers 対応と「Open with Kiro CLI」対応（Cloud Sessions の前段機能 → [v2.17.0](#v2170-cli2026-08-11)）が中心。

**改善（8件）**:
- 🔧 オープンな Agent Plugin 形式に準拠した Powers が V3 セッションで読み込み可能（skill と MCP をバンドルするプラグイン対応）。**v2.20.1 では、インストール済み Powers を確認する V3 `/powers` が追加**（→ [v2.20.1](#v2201-cli2026-08-27)）。
- 🔧 V3 spec セッションが破損した spec ファイルを自動修復。
- ⚙️ V3 `/effort` ピッカーが現在レベルに `[default]` を表示し、effort レベルを小文字表記に統一。
- 🔧 MCP ツール出力が `/verbosity -mcp` フィルタを、bare 名で登録されたツールでも尊重するよう修正。
- 🎨 幅広い単一行ツール結果（minified MCP JSON 等）がターミナルをオーバーフローしない。
- 💡 サブコマンドメニューがコマンド名の繰り返しでなく実際の説明を表示。
- 💡 検索可能メニュー（`/prompts`、`/model`、`/agent`）が名前一致を説明のみ一致より上位表示。
- 💡 `Ctrl+O` が展開済みツール出力を、展開可能コンテンツが消えた後でも折りたたむ。

**出典**: [公式Changelog v2.16](https://kiro.dev/changelog/cli/2-16/)（`#patch-2-16-2`）

**注記**: ローカルCLIの内蔵changelogには本バージョンが含まれないため、公式ページを一次情報としています。「Open with Kiro CLI」は Cloud Sessions（v2.17.0）の前段機能です。

---

### v2.16.1 CLI（2026-08-04）

**主要な変更**: `kiro-cli crew` によるKiro Crew統合と、ステータスラインのカスタマイズが中心。

**改善（4件）**:
- 🔧 **`kiro-cli crew` で Kiro Crew を起動**: macOS/Linux は未インストール時に自動導入、`--yes`/`-y` でプロンプトスキップ、`crew` 以降の引数は Crew へ転送。Windows は別途インストールが必要。詳細: [03. CLI Commands](../04_reference/03_cli-commands.md)
- 🎨 `/settings` でステータスラインをカスタマイズ可能（日付・時刻・使用率・残クレジット表示、即時反映・セッション間永続化）。
- ⚡ V2 で macOS の長い応答・大きいプロンプト時のタイピング速度向上。
- 🔧 `kiro-cli --v3` のローカルセッションで `/agent create` が既定で AI 支援生成、`--manual` でエディタを開く、`/agent edit` も設定済みエディタで開く。

**バグ修正（4件）**:
- 🔧 V3 `/context show` が「Your prompts」カテゴリでの過剰カウント・内訳不整合を修正。
- 🔧 V3セッションが中断されたツール呼び出しや不整合なツール呼び出し記録後に継続失敗する問題を修正。
- 🔧 レガシー agent プロファイル（object 形式 hooks）が V3 `/agent` ピッカーに表示されない問題を修正。
- 🔧 macOS の iTerm2 でターミナルリサイズ後に Kiro CLI 終了してもキーボード入力状態が異常なままになる問題を修正。

**出典**: [公式Changelog v2.16](https://kiro.dev/changelog/cli/2-16/)（`#patch-2-16-1`）

**注記**: ローカルCLIの内蔵changelogには本バージョンが含まれないため、公式ページを一次情報としています。`Kiro Crew` は本サイトの対象範囲外（Kiro CLI の姉妹製品）のため、`kiro-cli crew` サブコマンド自体の起動方法のみ扱います。

---

### v2.16.0 CLI（2026-07-31）

**主要な変更**: [V3] 名前付き・ネスト可能な側枝会話 **`/tangent`** の追加（既存 classic/experimental 版の`/tangent`とは別仕様）と、`/context` のツール別トークン内訳表示が中心。

**機能追加（1件）**:
- 🔧 **[V3] `/tangent`（名前付き側枝会話）**: 会話履歴を継承したまま脇道の会話へ分岐し、後で元の位置へ戻れる機能。`/tangent`（ルートでは自動命名`tangent-N`へ分岐）、`/tangent <name>`（名前付き分岐・切替）、`/tangent ls`（会話木のビジュアルピッカー）、`/tangent root`（メイン会話へ直接復帰）。ネスト可能。**V3モード（`kiro-cli --v3`）限定**。
  - ⚠️ **既存（V2 / classic、実験的機能）の`/tangent`とは仕様が異なる別機能**（トグル切替・単一チェックポイント・ネスト不可）。公式も「earlier experimental tangent mode behaves differently」と明記。詳細比較・使用例は → [35. v2.16 Tangent（V3側枝会話）](../01_features/35_v216Tangent.md)、既存版は → [04_reference/02_slash-commands.md](../04_reference/02_slash-commands.md#tangent)
  - 詳細: [Tangent（公式 v3）](https://kiro.dev/docs/cli/chat/tangent/)

**改善（1件）**:
- 📋 **`/context` のツール別トークン内訳**: `/context` が、ソース（built-in / MCPサーバー / agent）別にグループ化した**ツール単位のトークン内訳**を表示するように変更。

**バグ修正（1件）**:
- 🔧 `/model` でモデルを切り替えた際に、**コンテキスト使用率（%）が再計算される**よう修正。

**出典**: [公式Changelog v2.16](https://kiro.dev/changelog/cli/2-16/)、[公式Atomフィード](https://kiro.dev/changelog/feed.atom)（published 2026-07-31T01:00:00.000Z）、[Tangent（公式v3）](https://kiro.dev/docs/cli/chat/tangent/)

**注記**: CLI内蔵の日付（2026-07-30）と公式サイト表示（2026-07-31、Atom publishedより）に差異あり。公式サイト表示日付を採用。

---

### v2.15.2 CLI（2026-07-29）

**主要な変更**: バグ修正・運用向け改善のみ（パッチ）。IT管理者向けのアップデート先リダイレクトと、サインアウト時の`KIRO_API_KEY`案内。

**改善（2件）**:
- 🔐 **`update.baseUrl`管理ポリシー**: IT管理者が、macOS MDMプロファイルまたはWindows Group Policy経由のマネージドポリシーで、アップデート取得先を自社サーバーへリダイレクトできるようになった。
- 💡 **`login`・`logout`のKIRO_API_KEY案内**: `login`・`logout`が、サインアウトには`KIRO_API_KEY`環境変数のunsetが必要であることを説明するようになった。

**出典**: [公式Changelog v2.15](https://kiro.dev/changelog/cli/2-15/)（`#patch-2-15-2`）、`kiro-cli version --changelog=all`（日付一致）

**注記**: CLI内蔵日付と公式表示日は2026-07-29で一致（差異なし）。

---

### v2.15.1 CLI（2026-07-28）

**主要な変更**: [V3]限定のバグ修正のみ（パッチ）。

**バグ修正（5件、すべて[V3]）**:
- 🔧 Hooksが`confirmCommand`をサポート（動的な確認オプション）。
- 🔧 GPTモデルが`todo_list`配列パラメータ使用時に`invalid_union`エラーを出す問題を修正。
- 🔧 Workspace-scopeのpolicyルールが、異なるパス形式間で正しく永続化されない問題を修正。
- 🔧 `/tools`一覧が、tool discovery完了後にリフレッシュされ、発見済みツールが隠れたままにならないよう修正。
- 🔒 policy engineが`.kiroignore`へのagent書き込みを、深さに関わらずブロックするよう修正。

**出典**: [公式Changelog v2.15](https://kiro.dev/changelog/cli/2-15/)（`#patch-2-15-1`）

**注記**: ローカルCLIの内蔵changelogには本バージョンが含まれないため、公式ページを一次情報としています。

---

### v2.15.0 CLI（2026-07-27）

**主要な変更**: [V3] `/spec new`のガイド付き説明ステップ追加と、Plan mode承認後の自動実行が中心。

**機能追加（2件、いずれも[V3]）**:
- 🔧 **[V3] `/spec new`ガイド付き説明ステップ**: `/spec new`が、spec名だけでなく事前に「何をカバーするspecか」を尋ねるステップを追加。ユーザーの説明を要件生成のground truthとして使用。詳細: [Specs（公式v3）](https://kiro.dev/docs/specs)
- 🔧 **[V3] Plan mode自動実行**: Plan modeで計画を承認すると、手動でモード切り替えせずに自動的に実行が開始されるよう変更。詳細: [Planning agent（公式）](https://kiro.dev/docs/custom-agents/built-in)

**改善（1件）**:
- 💡 **`chat.showThinkingTips`設定**: 新設定で、thinking indicator下に表示される機能ヒントを非表示にできるようになった（→ [04_reference/01_settings.md](../04_reference/01_settings.md)）。

**バグ修正（2件）**:
- 🔧 `@prompt`参照が、参照先のprompt fileをロードせず平テキストとして送信されることがある問題を修正。
- 🔒 classicモード（`--classic`）でのtrust promptにおけるpermission-override警告が、新たに信頼したツールのみでなく、以前から信頼済みの全ツールに適用されてしまう問題を修正。

**出典**: [公式Changelog v2.15](https://kiro.dev/changelog/cli/2-15/)、[公式Atomフィード](https://kiro.dev/changelog/feed.atom)（published 2026-07-27T23:00:00.000Z）

---

### v2.14.2 CLI（2026-07-24）

**主要な変更**: EU ユーザーのテレメトリ送信先のリージョンローカル化と、モデル拒否メッセージの具体化。

**改善（2件）**:
- 🔐 **EU ユーザーのテレメトリをリージョンローカルへ**: テレメトリデータが、EU ユーザー向けのリージョンローカルのエンドポイントへ送られる。
- 💡 **モデル拒否メッセージの具体化**: モデルがリクエストを拒否したときのメッセージが、一般的な案内ではなく、具体的なコマンド（`/model`・`/rewind`・`/chat new`）を提示する。

**バグ修正（2件）**:
- 🎨 色コードに対応しない端末で、ツールの出力に色コードが表示されないよう修正。
- 🔧 kitty プロトコル互換の一部の端末で、終了後に起きる問題を修正。

**出典**: [公式 Changelog v2.14（Patches 節）](https://kiro.dev/changelog/cli/2-14/)、`kiro-cli version --changelog=2.14.2`

**注記**: 公式の Patches 節は、v2.14.2 の 4 項目を、分類を付けずに掲載しています（専用ページ `https://kiro.dev/changelog/cli/2-14-2/` は 404）。以前は公式未掲載としていましたが、現在は掲載されています。本節の分類（改善・バグ修正）は、以前に CLI 内蔵 changelog を出典としていたときのものを引き継いでいます。「色コード」の項目は、以前の記述が「TUI が色検出を強制する場合」としていましたが、公式は「色コードに対応しない端末」と書いているため、公式の記述に改めました。
---

### v2.14.1 CLI（2026-07-23）

**主要な変更**: `/model`・`/effort` の選択が**セッション限定**に戻り、既定として保存するには `set-current-as-default` を使う方式へ変更（v2.12.3 の sticky default 化の方針転換）。

**機能追加（2件）**:
- ⚙️ **`/effort set-current-as-default`**: 現在の effort レベルを、**現行モデルの既定**として保存するサブコマンドを追加（保存先はモデル単位の `chat.modelDefaults` → [04_reference/01_settings.md](../04_reference/01_settings.md)）。
  - ※**v2.23.0（2026-09-21）以降は `/model` が推論設定（thinking・effort）の主なインターフェース**で、`/model` パネルで選んだ thinking・effort の設定は今後のセッションのために保存されます（→ [v2.23.0](#v2230-cli2026-09-21)）。
- 💡 **起動スピナー**: CLI 起動中にターミナルが空白のままにならないよう、起動スピナーを表示。

**改善（1件）**:
- ⚙️ **`/model`・`/effort` の選択がセッション限定に**: 選択は**現在のセッションにのみ適用**され、既定として保存するには `set-current-as-default` を実行する方式へ変更。v2.6.0 の自動永続化・v2.12.3 の sticky default 化からの**方針転換**です（→ [v2.6.0](#v260-cli2026-06-05) / [v2.12.3](#v2123-cli2026-07-15)）。
  - v2.12.3 のオプトアウト設定 `chat.disableAutoDefaultModel` / `chat.disableAutoDefaultEffort` は、**v2.14.2 実機では設定キーとして存在しません**（`kiro-cli settings <key>` が `is not a valid setting` を返す。有効だが未設定のキーは `No value associated with` となるため区別可能）。削除された正確なバージョンは公式に記載がありません。

**バグ修正（2件）**:
- 🔧 MCP サーバーが `structuredContent` を返す場合に、ツール呼び出しが `Improperly formed request` で失敗する問題を修正。
- 🔧 ターミナルモード（focus reporting・bracketed paste）が `/quit`・`/exit`・Ctrl-C 2 回を含む**すべての終了経路で正しく復元**されるよう修正。

**出典**: `kiro-cli version --changelog=all`、[公式Atomフィード](https://kiro.dev/changelog/feed.atom)、[公式Changelog v2.14](https://kiro.dev/changelog/cli/2-14/)（`#patch-2-14-1`）

**注記**: CLI内蔵日付と公式表示日は 2026-07-23 で一致（差異なし）。⚠️ 公式リファレンス [Effort](https://kiro.dev/docs/models/effort/)（公式ページ最終更新 2026-07-21）と [In-session settings](https://kiro.dev/docs/cli/chat/settings/)（同 2026-06-12）は「選択は自動的に永続化され `set-current-as-default` は不要」と記述したままで、本変更が未反映です。本サイトは新しい一次情報である公式 Changelog を採用しています。

---

### v2.14.0 CLI（2026-07-22）

**主要な変更**: V2 のカスタムエージェント設定を V2/V3 双方で動作する universal 形式へ移行する **`/upgrade-agent`（V3）** の追加が中心。

**機能追加（1件）**:
- 🔧 **[V3] `/upgrade-agent`（V2 → V3 エージェント設定移行）**: V2 のエージェント設定ファイルを、**V2 と V3 の両方で動作する universal 形式**へその場で変換する。V3 セッション（`kiro-cli --v3`）内で実行し、既存の設定を読み取って両モード互換のファイルを生成する。
  - サブコマンド: `/upgrade-agent`（既定 = `run`。`.kiro/agents/` と `~/.kiro/agents/` をスキャンし、スコープ別の選択メニューを表示）／`/upgrade-agent diagnostics`（変換警告の確認）
  - 詳細: [Upgrading agent configs（公式）](https://kiro.dev/docs/cli/v3/upgrade-agent/)
  - ※v2.29.0 で、ディレクトリ内のトップレベルのエージェント JSON ファイルを一括でアップグレードする `kiro-cli agent upgrade <dir>` が追加された。v2.30.0 では、エージェントを V3 へアップグレードしても V2 のワークスペース読み取りアクセスと `fs_read` のスキル信頼を保持するよう修正された（→ [v2.29.0](#v2290-cli2026-10-09)、[v2.30.0](#v2300-cli2026-10-12)）

**改善（3件）**:
- 📡 **[V3] 自動ストリームリトライ**: 空で届いた応答・ストリーム途中で切り詰められた応答を**自動的に再試行**。
- 💡 **待機中の機能ヒント**: 応答待ちの間、thinking インジケータの下に**機能ヒント**を表示し、知らない機能に気づけるようにする。
- ⚙️ **`/model`・`/effort` の確認メッセージ**: 自動保存の挙動を無効化する方法を確認メッセージに表示し、グローバルへ永続化せずセッション単位の設定を保てるようにする（※本挙動は翌日の v2.14.1 でセッション限定へ変更 → [v2.14.1](#v2141-cli2026-07-23)）。

**バグ修正（7件）**:
- 🔧 `Ctrl+Z` でサスペンドしても、親シェルの制御キーが壊れないよう修正。
- 🔧 [V3] カスタムエージェントへ切り替えた後に、model・effort の選択肢が更新されるよう修正。
- 🔧 [V3] `/plan` が、モデルが 2 つ以上の確認質問をした場合にデッドロックしないよう修正。
- 🔧 [V3] アクティブなエージェントが、自身のサブエージェント委譲リストに表示されないよう修正。
- 🔧 [V3] supervised モードでのターン承認が、セッション再開後も維持されるよう修正。
- 📡 [V3] `web_fetch` が一時的な失敗で 2 回リトライしていたのを 1 回に統合。
- 💡 [V3] 不正なツール入力に対し、生のバリデーションエラーではなく明確なエラーメッセージを表示。

**📖 詳細解説**: [34. v2.14 /upgrade-agent（V2 → V3 エージェント設定移行）](../01_features/34_v214UpgradeAgent.md)

**出典**: [公式Changelog v2.14](https://kiro.dev/changelog/cli/2-14/)、[公式Atomフィード](https://kiro.dev/changelog/feed.atom)（published 2026-07-22）、[Upgrading agent configs（公式）](https://kiro.dev/docs/cli/v3/upgrade-agent/)

**注記**: 本バージョンはローカル CLI の内蔵 changelog（`kiro-cli version --changelog=2.14.0`）では取得できず（内蔵は直近 2 バージョンのみ保持）、公式 Changelog ページと Atom フィードを一次情報としています。⚠️ **supervised モードの扱いに公式内で差異**があります: 公式 v3 ドキュメント（[v3 概要](https://kiro.dev/docs/cli/v3/)・[機能比較](https://kiro.dev/docs/cli/v3/)）は Supervised mode を「Removed（`permissions.yaml` で代替）」と記載する一方、本バージョンの修正項目は「[V3] supervised モードのターン承認」に言及しています。本サイトは双方を出典付きで併記し、どちらかを断定しません（→ [09_v3/](../09_v3/README.md)）。

---

### v2.13.1 CLI（2026-07-22）

**主要な変更**: バグ修正のみ（エラーメッセージの区別・`/context` 重複・`/agent generate`・Windows 2 件）。

**バグ修正（5件）**:
- 💡 **モデル過負荷と月次クォータのエラーを区別**: 汎用のスロットル通知ではなく**別個のメッセージ**を表示し、一時的なサービス混雑か月間クォータ超過かを判別できるように（v2.13.0 のレート制限エラー表示改善の続き → [v2.13.0](#v2130-cli2026-07-17)）。
- 🔧 `/context` が、重複するリソース glob やシンボリックリンク経路にマッチした場合に**同一ファイルを複数回列挙しない**よう修正。
- 🔧 `/agent generate` が、モデルが生成した設定を markdown のコードフェンスで囲んだ場合に失敗しないよう修正。
- 🔧 Windows で MCP サーバーが**可視のコンソールウィンドウを生成しない**よう修正。
- 🔧 Group Policy が制限された Windows 環境で、**レジストリアクセスエラーがターミナルを埋め尽くさない**よう修正。

**出典**: [公式Changelog v2.13](https://kiro.dev/changelog/cli/2-13/)（`#patch-2-13-1`）、[公式Atomフィード](https://kiro.dev/changelog/feed.atom)

**注記**: 公式 Changelog では v2.13.0 と同一ページ（`#patch-2-13-1`）に掲載。公式表示日 2026-07-22。ローカル CLI の内蔵 changelog には本バージョンが含まれないため、公式ページを一次情報としています。

---

### v2.13.0 CLI（2026-07-17）

**主要な変更**: [V3] Introspect サブエージェントとグローバル hooks の追加が中心（全ユーザー向けのエラー表示改善を併せて実施）。

**機能追加（2件）**:
- 🔧 **[V3] Introspect サブエージェント**: Kiro の機能に関する質問に答え、カスタムエージェント・hooks・steering の作成を支援する組み込みサブエージェント（→ [09_v3/](../09_v3/README.md)）。
- 🔧 **[V3] グローバル hooks**: `~/.kiro/hooks/` に置いたフックが**全ワークスペースに自動適用**される。従来のワークスペース単位（`.kiro/hooks/`）に加え、ユーザーグローバルの適用先が追加された（→ [09_v3/](../09_v3/README.md)）。

**改善（1件）**:
- 💡 **モデル拒否エラーの表示変更**: モデルがリクエストを拒否した際のエラーが、プロンプトバー上部に**トーストを固定表示しなくなり**、スクロールバック行のみで表示されるように変更（v2.12.1 で追加された「モデル拒否通知」の表示挙動を洗練 → [v2.12.1](#v2121-cli2026-07-09)）。

**バグ修正（3件）**:
- 💡 レート制限エラーが**スクロールバックに残る**よう修正。トーストが消えた後もメッセージが見えるように。
- 🔧 [V3] Always-accept（常に承認）が、**バックスラッシュエスケープを含むシェルコマンド**でループしないよう修正。
- 📡 [V3] バックエンド API 接続で `HTTP_PROXY`・`HTTPS_PROXY` 環境変数が**尊重される**よう修正。

**📖 詳細解説**: [33. v2.13 Introspect サブエージェント・グローバル hooks](../01_features/33_v213IntrospectGlobalHooks.md)

**出典**: `kiro-cli version --changelog=all`、[公式Atomフィード](https://kiro.dev/changelog/feed.atom)、[公式Changelog v2.13](https://kiro.dev/changelog/cli/2-13/)

**注記**: CLI内蔵 changelog 日付（2026-07-16）と公式表示日（2026-07-17）に差異あり。公式表示日を採用。公式 Changelog では後続パッチ v2.13.1 が同一ページ（`#patch-2-13-1`）に掲載されています → [v2.13.1](#v2131-cli2026-07-22)。

---

### v2.12.3 CLI（2026-07-15）

**主要な変更**: `/model`・`/effort` の sticky default 化（オプトアウト設定追加）と MCP OAuth discovery の User-Agent 対応が中心。

**機能追加（1件）**:
- ⚙️ **`/model`・`/effort` の sticky default 化**: 選択したモデル・推論レベルが恒久デフォルトとして保存され、新規セッションへ自動適用される。`chat.disableAutoDefaultModel` / `chat.disableAutoDefaultEffort`（各 Boolean）でオプトアウト可能（v2.6.0 の自動永続化を拡張 → [v2.6.0](#v260-cli2026-06-05)。詳細解説: [28. v2.6新コマンド](../01_features/28_v26NewCommands.md)）。
  - ※**v2.14.1（2026-07-23）で方針転換**: `/model`・`/effort` の選択は**セッション限定**に戻り、既定化には `set-current-as-default` が必要になりました。上記オプトアウト設定 2 件は v2.14.2 実機では設定キーとして存在しません → [v2.14.1](#v2141-cli2026-07-23)

**改善（1件）**:
- 💡 Welcome 画面が静的な挨拶に代わり、ローテーション式の起動 tip を表示。

**バグ修正（4件）**:
- 🔧 [V3] `/chat save`・`/chat load` で、スペースを含む引用符付きファイルパスを正しく復元。
- 🎨 Diff 表示が light/unknown 端末で判読不能な暗い背景を使わず、前景色のみの配色にフォールバック。
- 🔐 MCP OAuth discovery が User-Agent ヘッダを送信し、CloudFront WAF 背後のサーバーでの 403 エラーを解消。
- 🔧 シェルエスケープ（`!`）が全出力をファイルへリダイレクトする際に「Running...」表示が固着する問題を解消。

**出典**: `kiro-cli version --changelog=all`、[公式Atomフィード](https://kiro.dev/changelog/feed.atom)、[公式Changelog v2.12](https://kiro.dev/changelog/cli/2-12/)（`#patch-2-12-3`）

**注記**: CLI内蔵日付と公式表示日は 2026-07-15 で一致（差異なし）。新設定 `chat.disableAutoDefaultModel`/`chat.disableAutoDefaultEffort` は [04_reference/01_settings.md](../04_reference/01_settings.md) に記載（※v2.14.2 実機では両キーが存在しません → [v2.14.1](#v2141-cli2026-07-23)）。MCP OAuth の User-Agent 修正は [32. MCP OAuth 認証管理](../01_features/32_MCPOAuthManagement.md) に関連。

---

### v2.12.2 CLI（2026-07-14）

**主要な変更**: バグ修正のみ（ACP `--agent` の適用範囲・アクティブセッション再読込・非対話 stdin）。

**バグ修正（3件）**:
- 🔧 ACP の `--agent` フラグが、最初のセッションだけでなく**新規セッションごとに適用**されるよう修正。以降のセッションでデフォルトエージェント（および同エージェントの MCP サーバー）へフォールバックする問題を防止。
- 🔧 既にアクティブなセッションを再読込した際に、**以前のインスタンスを終了**するよう修正。MCP サーバープロセスのリーク（残留）を防止。
- 🔧 stdin がパイプ接続または非対話の場合、`chat` が TUI を描画しないよう修正。

**出典**: `kiro-cli version --changelog=all`、[公式Atomフィード](https://kiro.dev/changelog/feed.atom)、[公式Changelog v2.12](https://kiro.dev/changelog/cli/2-12/)

**注記**: CLI内蔵 changelog 日付（2026-07-13）と公式表示日（2026-07-14）に差異あり。公式表示日を採用。公式 Changelog では v2.12.0 と同一ページ（`#patch-2-12-2`）に掲載。

---

### v2.12.1 CLI（2026-07-09）

**主要な変更**: モデル拒否通知の追加。

**機能追加（1件）**:
- 💡 **モデル拒否通知**: モデルがリクエストを拒否した場合に、その理由を説明するエラーアラートを表示。

**出典**: `kiro-cli version --changelog=all`、[公式Atomフィード](https://kiro.dev/changelog/feed.atom)、[公式Changelog v2.12](https://kiro.dev/changelog/cli/2-12/)

**注記**: 公式 Changelog では v2.12.0 と同一ページ（`#patch-2-12-1`）に掲載。公式表示日 2026-07-09。※v2.13.0 で表示方法を変更（プロンプトバー上部のトースト固定を廃止し、スクロールバック行のみ表示）→ [v2.13.0](#v2130-cli2026-07-17)。

---

### v2.12.0 CLI（2026-07-09）

**主要な変更**: MCP OAuth の拡張（事前登録アプリ対応）が中心。

**機能追加（1件）**:
- 🔐 **MCP OAuth で `clientSecret` 対応**: トークンエンドポイント認証を要する confidential client 向けに、MCP サーバーの OAuth 設定へ `clientSecret` を追加可能に（Figma 等の事前登録アプリに対応）。
  - 詳細: [MCP OAuth 設定（公式）](https://kiro.dev/docs/mcp/configuration/#oauth-configuration)

**改善（3件）**:
- 🔐 **`redirectUri` のフルURL対応**: カスタムコールバックパス付きの完全な URL（例 `http://localhost:7778/oauth/callback`）を受け付け、loopback（localhost）ホストのみを許可して検証。
- 🔐 **カスタム `clientId` 設定時に DCR をスキップ**: 独自の `clientId` が設定されている場合、Dynamic Client Registration を行わず自身のアプリとして認証。
- 🎨 **ASCIIモードの適用範囲拡大**: すべての TUI グリフ・記号が既存の ASCII モード表示設定（`chat.allowAsciiArt` / `KIRO_ASCII_MODE`）を尊重し、Unicode 非対応端末での互換性が向上。

**バグ修正（1件）**:
- 🔧 MCP OAuth の Dynamic Client Registration が、必要とするサーバー（例 Figma）へ正しい `client_name` を送信するよう修正。

**セキュリティ（1件）**:
- 🔒 シェル権限検出器が、結合ショートオプション（例 `grep -iP`）内の危険なフラグを検出（従来は readonly 分類をすり抜けていた）。承認プロンプトの精度が向上。

**📖 詳細解説**: [32. MCP OAuth 認証管理](../01_features/32_MCPOAuthManagement.md)

**出典**: `kiro-cli version --changelog=all`、[公式Atomフィード](https://kiro.dev/changelog/feed.atom)、[公式Changelog v2.12](https://kiro.dev/changelog/cli/2-12/)

**注記**: CLI内蔵 changelog 日付（2026-07-08）と公式表示日（2026-07-09）に差異あり。公式表示日を採用（v2.12.1 と同一ページに掲載）。MCP OAuth 設定は `~/.kiro/settings/mcp.json` のサーバー OAuth 設定（camelCase）で、v2.3.0 の `oauth.clientId` を拡張するもの（→ [v2.3.0](#v230-cli2026-05-12) を参照）。

---

### v2.11.0 CLI（2026-07-02）

**主要な変更**: リモート MCP サーバーの OAuth 認証管理コマンドの追加が中心。

**機能追加（2件）**:
- 🔐 **MCP 認証管理コマンド（`/mcp auth`・`/mcp cancel-auth`・`/mcp logout`）**: リモート MCP サーバーの OAuth を制御。`/mcp auth`＝トークン失効・無効時に再認証を強制、`/mcp cancel-auth`＝ブラウザ確認待ちで停止した認証フローを中止、`/mcp logout`＝保存済み資格情報を削除。セッション再起動や手動での資格情報削除が不要に。
  - 詳細: [スラッシュコマンド `/mcp auth`（公式）](https://kiro.dev/docs/reference/slash-commands/#mcp-auth)
- 💡 **MCP パネルのキーボードショートカット**: ステータスビューで `^A`＝認証強制、`^X`＝認証中止、`^R`＝資格情報削除。

**改善（1件）**:
- ⚙️ **`/usage` のプリペイド表示**: 従来の post-paid 超過分（overages）セクションに代わり、プリペイドの「Additional credits」パックを表示。使用上限（cap）が無いユーザーではプログレスバーを非表示に。

**バグ修正（6件）**:
- 🔧 `kiro_planner` の再入時、plan-to-execute 引き継ぎ後に存在しない `dummy` ツールで停止する問題を修正。
- 📋 サブエージェントのサマリーツール準拠性を、位置引数の優先度とプロンプト指示の強化で改善。
- 🔧 [V3] エージェントが問い合わせ時に稼働中のモデルを正しく報告。
- 🔧 `--classic`（Classic UI）モードで、未知フィールド（例 `permissions`）を含むエージェント設定がロードに失敗しないよう修正。
- 🔧 エラー終了時のクリーンアップ中にサマリーツールがキャンセルされると、サブエージェント結果が無言で失われる問題を修正。
- 🔧 Windows で MCP stdio サーバーが可視のコンソールウィンドウを表示しないよう修正。

**📖 詳細解説**: [32. MCP OAuth 認証管理](../01_features/32_MCPOAuthManagement.md)

**出典**: `kiro-cli version --changelog=all`、[公式Atomフィード](https://kiro.dev/changelog/feed.atom)、[公式Changelog v2.11](https://kiro.dev/changelog/cli/2-11/)

**注記**: CLI内蔵 changelog 日付（2026-07-01）と公式表示日（2026-07-02）に差異あり。公式表示日を採用。

---

### v2.10.0 CLI（2026-06-26）

**主要な変更**:

**機能追加（2件）**:
- 🔧 **MCP・エージェント設定のホットリロード**: `.kiro/agents`・`mcp.json` の保存変更を file watcher が検知し、追加/削除/編集されたサーバーのみ再起動して差分調整。会話コンテキストは保持され、設定差分は順序非依存（環境変数/キーの並べ替えでは再起動しない）。反映は次のアイドル境界（ターン間）。
  - 詳細: [MCP 設定（Hot-Reload）](https://kiro.dev/docs/mcp/configuration/)
- 🔧 **`chat.disableInheritingDefaultResources` 設定追加**: カスタムエージェントが既定リソース（steering / skills / AGENTS.md）を継承しないようにする（Boolean、既定 false）。v2.7.0 以降の自動継承のオプトアウト手段。組み込みエージェントは常に継承。
  - 詳細: [カスタムエージェント設定リファレンス](https://kiro.dev/docs/custom-agents/configuration-reference/)

**改善（1件）**:
- 💡 スラッシュコマンド・承認メニューに navigate / select / cancel の操作ヒントを表示。

**バグ修正（3件）**:
- 🔧 `/chat` メニューピッカーの各種描画バグを修正。
- 📋 Subagent crew ツールがステージ失敗時に無期限ブロックせず、エラーで即時失敗（fail-fast）。
- 📋 Subagent の耐障害性向上（高負荷時もサマリー結果を確実配信、空応答も graceful に劣化）。

**セキュリティ（1件）**:
- 🔐 Windows のシステムツール解決を untrusted-search-path RCE（CWE-426）に対して堅牢化。

**📖 詳細解説**: [31. v2.10 設定ホットリロード & リソース継承制御](../01_features/31_v210ConfigHotReload.md)

**出典**: `kiro-cli version --changelog=all`、[公式Atomフィード](https://kiro.dev/changelog/feed.atom)、[公式Changelog v2.10](https://kiro.dev/changelog/cli/2-10/)

**注記**: CLI内蔵 changelog 日付（2026-06-25）と公式表示日（2026-06-26）に差異あり。公式表示日を採用。

---

### v2.9.0 CLI（2026-06-24）

**主要な変更**: V3（Early Access）の安定化と Entra ID セッション更新修正が中心。機能追加なし。

**改善（1件）**:
- 📋 [V3] サブエージェントのツールカードが引数全体でなく1行プロンプトプレビューを表示（`ctrl+o` 展開）。

**バグ修正（7件）**:
- 🔐 Entra ID (Azure AD) のセッション期限切れ修正（外部 IdP トークン更新がスコープ再送）。
- 🔧 カスタムエージェントが resources 明示と継承 glob 一致の両方に該当するファイルを二重読込しない。
- 🔧 [V3] ツール承認の編集中、矢印キーが編集をキャンセルせずカーソル移動。
- 🔧 [V3] 左矢印キーで drill-in モードから戻れる。
- 🔧 [V3] エージェントクルーのサブエージェント活動がメイン会話に重複表示されない。
- 🔧 [V3] `/model` ピッカーに credits 列を表示（v2 と一致）。
- 🔧 [V3] 複合シェルコマンド（例 `git status && echo done`）が承認プロンプトでループしない。

**出典**: `kiro-cli version --changelog=all`、[公式Atomフィード](https://kiro.dev/changelog/feed.atom)、[公式Changelog v2.9](https://kiro.dev/changelog/cli/2-9/)

**注記**: CLI内蔵 changelog 日付（2026-06-22）と公式表示日（2026-06-24）に差異あり。公式表示日を採用。

---

### v2.8.1 CLI（2026-06-17）

**主要な変更**:

**改善（2件）**:
- 🔐 MCP OAuth パネルが、認可 URL を**クリップボードにコピーした際に確認表示**するように。
- 💡 Welcome 画面のリンクを **V3 ドキュメント**へ更新。

**バグ修正（2件）**:
- 🔧 V2 モードの MCP OAuth が認可 URL を**クリップボードにコピー**するよう修正（従来は無言で失敗）。
- 🔧 spec ワークフロー中の subagent ツール呼び出し・承認プロンプトが**メインビューに表示**されるよう修正。

**📖 詳細解説**: [30. v2.8 / V3プレビュー](../01_features/30_v28V3Preview.md)（v2.8.1 の MCP OAuth / spec 表示改善も反映済み）

**注記**:
- v2.8.0 と同日（公式表示日 2026-06-17）のパッチ。CLI 内蔵 changelog と公式表示日は一致。
- 「spec ワークフロー中の表示」修正は、V3 の spec 機能が Early Access で実利用され始めていることを裏付けます。

**出典**: `kiro-cli version --changelog=all`、[公式 Changelog v2.8](https://kiro.dev/changelog/cli/2-8/)

---

### v2.8.0 CLI（2026-06-17）

**主要な変更**:

**機能追加（1件）**:
- 🆕 **Kiro CLI V3 Early Access**: `kiro-cli --v3` で V3 エンジンを試用可能（既存 2.x と併存、設定は変更不要）。V3 は **統一エンジン**上に構築され、**仕様駆動開発**・**capability ベース権限（`permissions.yaml`）**・**強化版 hooks（`.kiro/hooks/*.json`）**・**タグベース agent 設定**を導入。
  - 詳細: [09. Kiro CLI v3（Early Access）](../09_v3/README.md)、[30. v2.8 / V3プレビュー](../01_features/30_v28V3Preview.md)、[公式 CLI v3](https://kiro.dev/docs/cli/v3/)

**注記**:
- CLI 内蔵 changelog の日付（2026-06-16）と公式サイト表示日（2026-06-17）に差異あり。**公式サイト表示日を採用**。
- V3 は **Early Access**。Breaking changes（権限・hooks・agent 設定の非互換、`aws_tool` 削除、セッション形式非互換、Supervised mode 削除）と Known gaps（AL2 非対応・非 TUI/Classic モード非対応・V3 セッションは V2 で再開不可）あり。詳細は [09_v3/](../09_v3/README.md) 参照。

**出典**: `kiro-cli version --changelog=all`、[公式 Changelog v2.8](https://kiro.dev/changelog/cli/2-8/)、[公式 CLI v3](https://kiro.dev/docs/cli/v3/)

---

### v2.7.1 CLI（2026-06-16）

**主要な変更**:

**機能追加（1件）**:
- 🔐 管理者が Kiro console で **web ツールを無効化**している場合に**警告通知**を表示。

**バグ修正（3件）**:
- 🔧 エージェントのリソースパスの **glob パターンが Windows マップドライブで一致しない**問題を修正。
- 🔧 `--classic` モードで会話再開時、**前回セッションのモデル**を復元（既定へフォールバックしない）。
- 🔧 ツール拒否時の **drill-in フィードバックが同一ターンでモデルに到達**（消失・別プロンプト不要に）。

**注記**:
- CLI 内蔵 changelog の日付（2026-06-15）と公式サイト表示日（2026-06-16）に差異あり。**公式サイト表示日を採用**。

**出典**: `kiro-cli version --changelog=all`、[公式 Changelog v2.7](https://kiro.dev/changelog/cli/2-7/)

---

### v2.7.0 CLI（2026-06-12）

**主要な変更**:

**機能追加（4件）**:
- ⚙️ **/goal**: 受入基準を満たすまで自己検証を繰り返す goal 駆動の自律ループ
  - 既定で**最大5反復**（`--max <N>` で上限変更）。Plans → Implements → Verifies → 失敗時 corrections → 完了
  - `/goal clear` でアクティブな goal をキャンセル（ファイル変更は VCS で巻き戻し）
  - ループ中の方向修正は Queue Steering（Ctrl+S）で可能
  - 詳細: [29. v27NewCommands](../01_features/29_v27NewCommands.md)、[公式 /goal](https://kiro.dev/docs/cli/chat/goal/)
- 💡 **Queue Steering（メッセージのキューイング/ステアリング）**: ターン実行中のエージェントへ**ツール境界**でメッセージを差し込み、方向修正
  - **Ctrl+S** で steer モード（既定: ツール境界で即時差し込み） ↔ queue モード（ターン終了までバッファ）切替
  - キーバインド設定 `chat.keybindings.toggleInterruptBehavior`（既定 `ctrl+s`）でカスタマイズ可能（[公式 Queue steering](https://kiro.dev/docs/cli/chat/queue-steering/)）
  - 起動時の既定モードは `/settings` → `terminal` → `interrupt behaviour` で変更（CLI 内蔵 changelog では `chat.defaultInterruptBehavior` を `steer`/`queue` 切替設定として言及）
  - メッセージは実行中ツール途中ではなく**ツール境界**で配信される
  - 詳細: [29. v27NewCommands](../01_features/29_v27NewCommands.md)、[公式 Queue steering](https://kiro.dev/docs/cli/chat/queue-steering/)
- 🪟 **`chat.terminalTitle` 設定**: ターミナルタブのセッションタイトル表示/非表示を制御（boolean、既定 `false`）
  - ※v2.6.0時点では `/settings display` でのトグルのみ提供されていたが、v2.7.0で **CLI 設定として正式追加**され、`chat.terminalTitle` 設定でも制御可能に
  - ⚠️ **公式 [Settings リファレンス](https://kiro.dev/docs/reference/settings/)（Page updated 2026-06-05）は v2.7.0 の追加が未反映**。型・既定値は実機 kiro-cli 2.10.0 の `settings list --all` 説明文「Show dynamic title in terminal tab (boolean, default: false)」（2026-07-04 確認）で確定
- 💡 **Enriched /rewind preview**: `/rewind` のターンピッカーが各ターンの**ツール呼び出し詳細**と**コンテキスト使用量**を表示し、分岐ポイントを特定しやすく
  - 詳細: [公式 /rewind](https://kiro.dev/docs/checkpoints/)

**改善（2件）**:
- 🎨 `/settings` および全サブコマンドが**統一された overlay frame、footer hints、ESC で戻るナビゲーション**を採用
- 🎨 `/settings theme Custom` が**ステップ式ウィザード**化、ライブプレビューが実会話レンダリングに整合

**バグ修正（2件）**:
- 🔧 カスタムエージェントが組み込みエージェントと同様にデフォルトリソース（steering、skills、AGENTS.md）を継承（※v2.10.0 で `chat.disableInheritingDefaultResources` 設定によるオプトアウトが追加）
- 🔧 Windows: `bun` および `node` の実行パスに `.exe` 拡張子を付与

**注記**:
- CLI 内蔵 changelog の日付（2026-06-11）と公式サイト表示日（2026-06-12）に差異あり。**公式サイト表示日を採用**。
- 公式 v2.7.0 changelog ページの見出しに「enriched **/review** preview」と表記揺れ（本文では `/rewind` を扱っており、CLI 内蔵 changelog でも `/rewind` 表記）。本サイトは CLI 内蔵 changelog の `/rewind` を採用。
- Ctrl+S の機能について公式に矛盾あり: [Slash commands リファレンス](https://kiro.dev/docs/reference/slash-commands/)（Page updated 2026-06-12）の Keyboard shortcuts 表は「Fuzzy search commands and context files」と既存記述のまま、[Queue Steering ページ](https://kiro.dev/docs/cli/chat/queue-steering/)（同 2026-06-12）は「toggle between modes」と記述。同日更新だが両者の整合は未確認。本サイトは両機能を併記。

**出典**: ユーザー提供 CLI 内蔵 changelog（`/changelog` 出力）、[公式 Changelog v2.7](https://kiro.dev/changelog/cli/2-7/)、[公式 /goal](https://kiro.dev/docs/cli/chat/goal/)、[公式 Queue steering](https://kiro.dev/docs/cli/chat/queue-steering/)

---

### v2.6.1 CLI（2026-06-08）

**主要な変更**:

**バグ修正（1件）**:
- 🔧 **Linux: `libasound.so.2` 起動時依存を除去** — Linux ビルドが起動時に `libasound.so.2` を要求しなくなり、オーディオ依存パッケージのインストールが不要に

**影響対象**: Linux 環境

**注記**:
- 公式 [Changelog v2.6 ページ](https://kiro.dev/changelog/cli/2-6/) の `#patch-2-6-1` セクションは本文未公開（2026-06-21 取得時点、タブ切替式表示）。本文は CLI 内蔵 changelog の v2.6.1 エントリを一次情報として採用。

**出典**: CLI 内蔵 changelog（v2.6.1 エントリ）、[公式 Changelog v2.6](https://kiro.dev/changelog/cli/2-6/)（`#patch-2-6-1`、本文未公開）

---

### v2.6.0 CLI（2026-06-05）

**主要な変更**:

**機能追加（4件）**:
- 📋 **/transcript save**: 会話を Markdown / プレーンテキスト / JSON でエクスポート
  - `/transcript save conversation.md`（既定 Markdown）、`--plain`（テキスト）、`--json`（JSON）
  - `--plain`/`--json` はページャ内の表示形式もインライン切替。形式はファイル拡張子ではなくフラグで決定
  - 詳細: [公式スラッシュコマンドリファレンス](https://kiro.dev/docs/reference/slash-commands/#transcript)
- 🪟 **/title**: ターミナルウィンドウタイトルの設定・クリア・表示（表示形式 `kiro: <text>`）
  - セッショントピックまたはワークスペースパスから自動導出。手動設定は sticky（`--clear` まで保持）。60文字で truncate
  - 有効化: `/settings display` → Terminal title（OSC 0 使用。tmux は `set-titles on` が必要）
  - 詳細: [公式スラッシュコマンドリファレンス](https://kiro.dev/docs/reference/slash-commands/#title)
- 🧠 **--effort フラグ**: `kiro-cli chat` 起動時に初期 effort レベル（low/medium/high/xhigh/max）を指定
- 🔧 **/knowledge update（引数なし）**: 全ナレッジベースを一括再インデックス（従来の `/knowledge update <path>` は単一エントリ）

**改善（4件）**:
- ⚙️ **/model・/effort の自動永続化**: 選択が自動保存され、`/model set-current-as-default` が不要に（[永続化の詳細](https://kiro.dev/docs/cli/chat/settings/#persistence)）。※v2.12.3 で sticky default 化・オプトアウト設定 `chat.disableAutoDefaultModel`/`chat.disableAutoDefaultEffort` を追加 → [v2.12.3](#v2123-cli2026-07-15)。※**v2.14.1 でセッション限定に変更**され、`set-current-as-default`（`/model`・`/effort` 各々）が再び必要になりました → [v2.14.1](#v2141-cli2026-07-23)
- 💡 URL をハイパーリンク化し、行折返しをまたいでもクリック可能に
- 🎨 `/settings display` パネルが Enter で完全に閉じる、フッターヒント更新
- 💡 `/transcript` がページャを最下部で開き、最新メッセージを先頭表示

**バグ修正（10件、主なもの）**:
- 🔧 `/code init` が必須言語サーバーの PATH 不在を警告
- 🔧 V2 agent のディレクトリ一覧が `.git`/`node_modules`/build ディレクトリを既定除外
- 🔒 `toolsSettings.web_fetch.trusted`/`.blocked` の URL パターンが V2 モードで適用
- 🧠 `/effort`・`--effort` が `reasoning.effort` 配下のモデルに適用
- 💡 Markdown のコードブロック・blockquote が設定 wrap モードを尊重
- 🔧 `mcp.json` の env/header/timeout オーバーライドが registry 型 MCP に反映
- 🔧 `mcp.json` 定義の MCP サーバーが registry 有効時に registry 管理サーバーと併存ロード
- 💡 プロンプト起動後の Tab パス補完が機能
- 🎨 tmux/zellij でオートコンプリートメニュー表示時の二重カーソルを修正
- 🔧 リトライ後の空レスポンスをエラーとして表示

**📖 詳細解説**: [28. v2.6新コマンド（/transcript save, /title, --effort）](../01_features/28_v26NewCommands.md)

**注記**:
- CLI内蔵changelogの日付（2026-06-04）と公式サイト表示日（2026-06-05）に差異あり。公式サイト表示日を採用。
- CLI内蔵changelogは `/title` 有効化に `chat.terminalTitle` 設定を挙げているが、公式設定リファレンス（更新 2026-06-05）は「terminal title は `/settings display` → Terminal title でトグルし、CLI 設定としては提供されない」と明記。本サイトは公式リファレンスに従う。
- ※**v2.7.0 で `chat.terminalTitle` が CLI 設定として正式追加され、本不一致は解消されました**（本ページ「最新バージョン」の v2.7.0 を参照）。

**出典**: `kiro-cli version --changelog=all`、[公式Changelog v2.6](https://kiro.dev/changelog/cli/2-6/)、[公式Atomフィード](https://kiro.dev/changelog/feed.atom)

---

### v2.5.1 CLI（2026-06-01）

**主要な変更**:

**改善（1件）**:
- 📡 **APIエンドポイントを `*.kiro.dev` へ移行**: アウトバウンド通信を制限している環境では、許可リストに必要なドメインを追加する必要があります（[ファイアウォール設定ガイド](https://kiro.dev/docs/privacy-and-security/firewalls/)）

**影響対象**: アウトバウンド通信（ファイアウォール／プロキシ）を制限している環境

**出典**: `kiro-cli version --changelog=all`、[公式Changelog v2.5](https://kiro.dev/changelog/cli/2-5/)（`#patch-2-5-1`）

---

### v2.5.0 CLI（2026-05-29）

**主要な変更**:

**機能追加（4件）**:
- 🧠 **Thinking display（推論のリアルタイム表示）**: エージェントの推論プロセスをリアルタイムで表示。**既定で有効**
  - `/settings` > Display > Show thinking でトグル（変更は次回チャットセッションから反映）
  - 設定キー `chat.showThinking`（boolean、既定 `true`、起動時のみ反映）
  - ※v2.2.0 の Adaptive Thinking（マルチターンでの推論「保持」）とは別機能（こちらは推論の「表示」）
  - 詳細: [27. Thinking Display](../01_features/27_ThinkingDisplay.md)
- 🔄 **Subagent pipelines の review loops**: reviewer ステージが implementer に作業を差し戻し、基準を満たすまで自動でループ。自己修正型のマルチエージェントワークフローを実現
  - 詳細: [02. Subagents](../01_features/02_Subagents.md)
- 📋 **Prompt history がセッション単位に（既定）**: Up/Down 矢印の履歴がセッションごとに分離。`/settings` → history で session/global を切替
  - 設定キー `chat.historyMode`（`session`(既定)/`global`、次セッションから反映）
- 🎨 **/settings display**: animations / ASCII art / icons を即時トグル

**改善（8件、主なもの）**:
- ⚡ ストリーミング中のメッセージ・シェル出力レンダリング高速化（増分更新）
- 🔧 MCP ツールコールサマリーが全パラメータ表示（4個切り詰めを廃止）
- 🔧 メニューのスクリーンリーダー対応（`/model` が現行モデルを `[active]` 表示）
- 💡 What's New ポップアップが既定で新機能のみ表示（ctrl+o で全変更）
- 🔧 ツール信頼時、同一ツールの保留呼び出しを同バッチ内で自動承認
- 🔧 ターミナルフォーカス時の通知抑制
- 🔧 誤サスペンド防止のため Ctrl+Z を2回必須に（LLM ストリーミング中）

**バグ修正（15件、主なもの）**:
- 🔒 シェル出力リダイレクトのパス検証（許可ディレクトリ外への書込み防止）
- 🔐 registry 型 MCP サーバーの OAuth 認証完了
- 🔧 `/rewind` ピッカーの小ペイン適応、`/spawn` 背景セッションの権限ダイアログ表示・起動失敗回復
- 🔧 設定ファイル I/O の NFS4 対応、COLORTERM 未設定時の Truecolor 自動検出、tmux の不可視制御文字混入防止
- 🔧 作業ディレクトリ=ホーム時の steering/skill 二重注入排除、再開セッションは直近10ターンのみ再生
- 🔧 クリップボード履歴・undo スタックの上限化、web_fetch の不正HTML回復、セッション間の設定リーク防止 ほか

**注記**:
- CLI内蔵changelogの日付（2026-05-28）と公式サイト表示日（2026-05-29）に差異あり。公式サイト表示日を採用。

**出典**: `kiro-cli version --changelog=all`、[公式Changelog v2.5](https://kiro.dev/changelog/cli/2-5/)、[公式Atomフィード](https://kiro.dev/changelog/feed.atom)

---

### v2.4.2 CLI（2026-05-26）

**主要な変更**:

**バグ修正（1件）**:
- 🔧 **Windows: 端末入力処理のクラッシュ修正** — koffi/createRequire 起因で Windows 環境で発生していたクラッシュを修正

**影響対象**: Windows 環境（CLI 内蔵 changelog 原文に `on Windows` と明記）

**出典**: `kiro-cli version --changelog=all`、[公式Changelog v2.4](https://kiro.dev/changelog/cli/2-4/)（`#patch-2-4-2`）

---

### v2.4.1 CLI（2026-05-21）

**主要な変更**:

**バグ修正（1件）**:
- 🔧 MCPサーバー設定での`${VAR_NAME}`環境変数展開構文が認識されない問題を修正

**出典**: `kiro-cli version --changelog=all`、[公式Changelog v2.4](https://kiro.dev/changelog/cli/2-4/)

---

### v2.4.0 CLI（2026-05-20）

**主要な変更**:

**機能追加（8件）**:
- ⏪ **/rewind**: 会話の任意のプロンプトに戻り、新セッションで別方向に継続
  - 元のスレッドを失わずに代替アプローチを探索可能
  - 詳細: [公式ドキュメント](https://kiro.dev/docs/checkpoints/)
- 🧠 **/effort**: モデル推論レベル設定（low/medium/high/xhigh/max）
  - ※**v2.23.0（2026-09-21）で V2 の引数なし `/effort` はレガシー扱い**になり、`/model` の Effort 設定を開くようになりました（v2.24.1 で V3 も同様）。`/effort <level>` は引き続き使えます（→ [v2.23.0](#v2230-cli2026-09-21)）。
  - 低レベル: 高速・低コスト（単純なタスク向け）、高レベル: 複雑な問題に深い推論
  - 詳細: [公式ドキュメント](https://kiro.dev/docs/models/effort/)
- 🔧 **/settings統合メニュー**: theme/keybindings/terminal設定を統合管理
  - `/settings theme`: カラーカスタマイズ
  - `/settings keybindings`: ショートカット確認
  - `/settings terminal`: Shift+Enter / Option+Enter でマルチライン入力有効化
  - `/theme` は引き続きショートカットとして動作
  - 詳細: [公式ドキュメント](https://kiro.dev/docs/cli/chat/settings/)
- 📋 **/changelog**: リリースノートをCLI内で直接表示
- 🔧 **KIRO_ACP_RECORD_PATH**: TUI ACP wire trafficをJSONLトレースファイルに記録（デバッグ用環境変数）
- 🔧 **Per-model default settings**: `cli.json`でモデルごとのデフォルト設定を全新規セッションに適用（例: effortレベル）（→ 詳細: [04_reference/01_settings.md](../04_reference/01_settings.md)）
- 💡 **In-session surveys**: Kiro CLI体験、プラン品質、実装品質を評価するオプションアンケート
- 🔧 **Current model in agent context**: 現在のモデル名をエージェントコンテキストに含め、スキルやプロンプトがモデルに応じた動作を可能に

**改善（4件）**:
- ⚡ **Workspace初期化88%高速化**: 652ms → 76ms（ファイル監視セットアップをバックグラウンドに移動）
- 🔧 **Shell escape が $SHELL を使用**: `!` コマンドがハードコードされたbashではなく`$SHELL`のデフォルトシェルを使用（zsh/fishユーザーに恩恵）
- 💡 **モデル利用不可時のエラー改善**: `/model`の使用を提案する明確なエラーメッセージ。不明なモデルIDはサイレントフォールバックせずバックエンドに送信
- 🔧 **MCP無効時のリメディエーション**: プロファイルAPI失敗でMCPが無効化された際に具体的な修正手順を表示

**バグ修正（12件）**:
- MCPサーバー環境変数がシェル環境変数で上書きされる問題を修正
- tree-sitterパーサーの未対応言語でのパニックに対するパターン検索・書き換えの堅牢化
- `/clear`でロードされたスキルがfrontmatter-onlyに戻らない問題を修正
- macOSでのMallocStackLogging警告を修正
- リモートMCPサーバーOAuth discovery失敗時のエラーメッセージ改善
- `@`ファイルピッカーがネストされた`.gitignore`を無視し大規模ディレクトリで遅延する問題を修正
- `--help`出力に`--classic`フラグを表示
- バリデーションエラー（画像サイズ超過等）が生のreasonコードを表示する問題を修正
- ビルトインコマンドをスキルよりスラッシュコマンド補完で優先
- knowledgeBaseリソースが通常コンテキストファイルとしてロードされ重複する問題を修正
- エージェント切替時にknowledge storeが更新されず前エージェントのデータが残る問題を修正
- 引数なしMCPツール呼び出し時の無限リトライループを修正

**📖 詳細解説**: [21. v2.4新コマンド（/rewind, /effort, /settings）](../01_features/21_v24NewCommands.md)

**出典**: `kiro-cli version --changelog=all`、[公式Changelog v2.4](https://kiro.dev/changelog/cli/2-4/)、[公式Atomフィード](https://kiro.dev/changelog/feed.atom)

---

### v2.3.0 CLI（2026-05-12）

**主要な変更**:

**機能追加（8件）**:
- 🔧 **OAuth clientId設定**: DCR（Dynamic Client Registration）非対応のHTTP MCPサーバー（Slack, GitHub, Figma等）に接続するための`oauth.clientId`設定を追加
  - 詳細: [公式Agent設定リファレンス](https://kiro.dev/docs/custom-agents/configuration-reference/#oauth-configuration)
  - ※ v2.12.0 で `clientSecret`（confidential client 対応）・`redirectUri`（カスタムパス付きフルURL）と、`clientId` 設定時の DCR スキップを追加（→ [v2.12.0](#v2120-cli2026-07-09)）
- 🔧 **KIRO_HOME環境変数**: `~/.kiro`ディレクトリの場所をオーバーライドする環境変数を追加。global agents, prompts, skills, steering, settings, sessionsに適用（→ 詳細: [04_reference/01_settings.md](../04_reference/01_settings.md)）
  - 用途: 複数マシン間のdotfiles管理、仕事/個人プロファイル分離、コンテナ環境でのKiro状態隔離
  - 詳細: [公式設定リファレンス](https://kiro.dev/docs/reference/settings/#environment-variables)
  - ※v2.31.0 で、V3 はグローバル設定・サインイン・セッション・エージェントの状態を `KIRO_HOME` 配下に保存するようになった。また、`KIRO_HOME` が相対パス、ファイルシステムのルート、ホームディレクトリ、またはその親ディレクトリの場合に、Kiro が `~/.kiro` にフォールバックするよう修正された（→ [v2.31.0](#v2310-cli2026-10-13)）
- 🔧 **V2 TUIキーバインド設定**: cancel（`chat.keybindings.cancelStream`）、close menu（`chat.keybindings.closeMenu`）、quit（`chat.keybindings.quit`）アクションのキーリマップが可能に
  - 修飾キー: `ctrl+`, `shift+`, `alt+`/`meta+` + 単一キー
  - 詳細: [公式設定リファレンス](https://kiro.dev/docs/reference/settings/#key-bindings-terminal-ui)
  - ※v2.4.0で`/settings keybindings`コマンドから現在のショートカットを確認可能に
- 📡 **Agent Output Side Channels**: シェルコマンド実行時に`$AGENT_DISPLAY_OUT`（TUI表示のみ）と`$AGENT_CONTEXT_OUT`（ツール結果の`agent_notes`に含まれる）の2つのサイドチャネルを追加（→ 詳細: [04_reference/04_built-in-tools.md#side-channelsv230](../04_reference/04_built-in-tools.md#side-channelsv230)）
  - 詳細: [公式ビルトインツールリファレンス](https://kiro.dev/docs/reference/built-in-tools/#side-channels-for-wrapper-scripts)
- ⚙️ **/session-idコマンド**: 現在のチャットセッションIDを表示。`kiro-cli chat --resume-id <ID>`でのセッション再開に使用。終了時にもresume hintを表示
  - 詳細: [公式スラッシュコマンドリファレンス](https://kiro.dev/docs/reference/slash-commands/#session-id)
- 🔧 **LSP file_patterns**: `lsp.json`の言語設定で`file_patterns`グロブマッチングをサポート。標準拡張子を持たないファイル（Dockerfile等）をターゲット可能に
  - 詳細: [公式Code Intelligence](https://kiro.dev/docs/tools/code-intelligence/#custom-language-servers)
- 💡 **ペーストチップ展開**: 折りたたまれたペーストチップ上でTabキーを押すと、インライン編集可能なテキストに展開
- 📋 **サブエージェントセッションID記録**: 永続化されたサブエージェントセッションに親セッションIDを記録

**バグ修正（8件）**:
- HTTP retry警告がサイレントログではなくTUIに表示されるように修正
- Skillスラッシュコマンドで`$ARGUMENTS`や`${N}`プレースホルダーがない場合、末尾テキストをコンテキストとして渡すよう修正
- 複数の折りたたみテキストをペースト後のカーソル位置を修正
- リモートSSHでの描画問題を修正
- MCP registry npm/pypiサーバーでパッケージ識別子にバージョンタグが含まれる場合の動作を修正
- TUI: ツール呼び出し失敗時にツール名、試行した引数、実際の失敗理由を表示するよう修正
- ctrl-Cでターンをキャンセルした後もユーザープロンプトを会話履歴に保持するよう修正
- Registry型MCPサーバーのagent.json環境変数がTUIモードで正しく適用され、/mcp add変更がセッション間で永続化されるよう修正

**出典**: `kiro-cli version --changelog=all`、[公式Changelog v2.3](https://kiro.dev/changelog/cli/2-3/)、[公式Atomフィード](https://kiro.dev/changelog/feed.atom)

**注記**:
- CLI内蔵changelogの日付（2026-05-06）と公式サイト表示日付（2026-05-12、Atomフィード published: 2026-05-12T16:00:00Z = JST 2026-05-13 01:00）に差異あり
- 既存ドキュメントの方針に従い、**公式サイト表示日付を採用**

### v2.2.2 CLI（2026-05-05）

**主要な変更**:

**セキュリティ（1件）**:
- 🔐 **MCPガバナンス強制適用**: V2 TUIモードで、エンタープライズおよびAPI keyユーザー向けに「Kiro console MCP toggle」によるMCPガバナンスを強制適用
  - 関連: [公式MCPガバナンスドキュメント](https://kiro.dev/docs/enterprise/governance/mcp/)

**出典**: `kiro-cli version --changelog=all`
※公式Changelogサイト未掲載。CLI内蔵changelogのみで確認。

---

### v2.2.1 CLI（2026-05-04）

**主要な変更**:

**機能追加（3件）**:
- 🔧 **`chat.disableWrap`設定**: チャット出力のハード改行無効化設定を追加
  - 長い行は端末ソフトラップで視覚的に折り返されるが、論理的には単一行として保持
  - クリーンなコピー&ペースト用途
  - 型: boolean、使用例: `kiro-cli settings chat.disableWrap true`
  - 詳細: [公式設定リファレンス](https://kiro.dev/docs/reference/settings/)

- ⚙️ **`/model set-current-as-default` 保存先の変更**: モデル選択の永続化先パスを変更
  - 変更前（v1.23.0時点）: `~/.kiro/settings.json`
  - 変更後（v2.2.1以降）: `~/.kiro/settings/cli.json`
  - ※本コマンド自体は v1.23.0 で初回導入。v2.2.1で保存先が変更された。
  - ※**v2.6.0で `/model`・`/effort` は選択が自動永続化され、`set-current-as-default` は不要**になりました（→ [v2.6.0](#v260-cli2026-06-05)）。さらに **v2.14.1 でセッション限定へ回帰**し、`set-current-as-default` が再び必要になりました（→ [v2.14.1](#v2141-cli2026-07-23)）。
  - 詳細: [公式スラッシュコマンドリファレンス](https://kiro.dev/docs/reference/slash-commands/#model)

- 💡 **TUI: `/agent swap <name>` オートコンプリート拡張**: シャドウテキスト（ゴーストテキスト）補完に対応
  - 既存の `/agent <name>` と同じ挙動
  - 詳細: [公式スラッシュコマンドリファレンス](https://kiro.dev/docs/reference/slash-commands/#agent)

**セキュリティ（1件）**:
- 🔒 **code tool のワークスペース外読み込み承認必須化**: codeツールがワークスペース外のファイル読み込み時に承認を要求するように

**バグ修正（9件）**:
- 非us-east-1リージョンユーザーでのAPI key認証失敗を修正
- tmux detached セッションアタッチ時の画面フリーズと無制限メモリ増加を修正
- 端末リサイズ信号（tmuxペインフォーカス、attach/detach）での不要な再レンダリング防止（dimension guard追加）
- 非常に小さい端末幅へのリサイズ時のOOMクラッシュを修正
- CRLF（Windows）改行コードを含むファイルでの `fs_write str_replace` 失敗を修正
- TUI: `/Makefile` のような貼り付けファイルパスを「Unknown command」ではなくメッセージとして扱うよう修正
- プロセスがバックグラウンドデーモンをフォーク時のシェルコマンドハングを修正（Linux/macOS）
- `truncate_safe` による UTF-8 安全な文字列切り捨てでマルチバイト文字パニックを防止
- 組み込みbunを 1.3.12 → 1.3.13 へアップデート（端末リサイズ時の黒画面、レイアウト時間改善）

**出典**: `kiro-cli version --changelog=all`、[公式Atomフィード](https://kiro.dev/changelog/feed.atom)、[公式Changelog v2.2](https://kiro.dev/changelog/cli/2-2/)

**注記**:
- CLI内蔵changelogの日付（2026-04-29）と公式サイト表示日付（2026-05-04、Atomフィード published: 2026-05-04T00:00:00Z = JST 2026-05-04 09:00）に差異あり
- 既存ドキュメントの方針に従い、**公式サイト表示日付を採用**
- `/model set-current-as-default` は CLI内蔵changelog では「Added」と記載されているが、実態は保存先パスの変更（v1.23.0で初回導入済み）

---

### v2.2.0 CLI（2026-04-27）

**主要な変更**:
- 🧠 **Adaptive Thinking**: マルチターン会話でモデルの推論を保持し、応答品質を向上

**バグ修正（1件）**:
- サブエージェントのツールディスパッチが、MCPサーバーイベントによるキャッシュ済みツールスペック無効化時にサイレントに失敗する問題を修正

**出典**: `kiro-cli version --changelog=all`、[公式Changelog v2.2](https://kiro.dev/changelog/cli/2-2/)

---

### v2.1.0 CLI（2026-04-24）

**主要な変更**:
- 📡 **Real-Time Shell Output Streaming**: シェルコマンド出力がプロセス完了を待たずリアルタイムで行単位ストリーミング
  - ビルド、テストスイート、デプロイメントの進捗を即座に確認可能

- 🔍 **Tool Search**: MCPツールをオンデマンドでロードし、コンテキストウィンドウ使用量を削減
  - `kiro-cli settings toolSearch.enabled true`で有効化

- ⚡ **Skills as Slash Commands**: `.kiro/skills/`のSkillsを`/skill-name`スラッシュコマンドとして直接呼び出し
  - エージェント切り替えやプロンプトコピー不要

- 🔐 **Device Flow認証**: SSH、コンテナ、クラウドワークスペースからポートフォワーディング不要でGoogle/GitHub認証
  - URLとワンタイムコードをブラウザで入力（Builder ID/IAM Identity Centerと同じフロー）

- 🐧 **RHEL対応**: Red Hat Enterprise Linux上でターミナルUIが動作

**動作変更**:
- シェルコマンドの大量出力時のレンダリングパフォーマンス改善

**バグ修正（9件）**:
- Markdownテーブルレンダリングのワードラップ対応
- denyByDefault設定時の危険なシェルコマンドの承認プロンプト動作修正
- セッションピッカーのタイトル切り詰め修正
- マルチライン入力履歴のセッション間分割修正
- TUIカラーのANSIパレット再マッピング対応（`/theme`ベーステーマ切替、`NO_COLOR`環境変数対応）
- `@`メニューからファイル選択時のプロンプトヒントクリア
- スラッシュプレフィックス入力の切り詰め修正
- シェルエスケープコマンド後のペースト分割修正
- 処理中のキュー済み`!`シェルエスケープコマンドの拒否

**パッチ**:
- v2.1.1（2026-04-24）: パッチ（公式サイトにパッチ表示あり、CLI出力に詳細なし）

**📖 詳細解説**: [19. Tool Search](../01_features/19_ToolSearch.md)、[07. Skills](../01_features/07_Skills.md)（/skill-name 直接呼び出し）、[12. Remote Auth](../01_features/12_RemoteAuth.md)（Device Flow 認証）

**出典**: `kiro-cli version --changelog=all`、[公式Changelog](https://kiro.dev/changelog/cli/2-1/)

---

### v2.0.0 CLI（2026-04-13）

**主要な変更**:
- 🪟 **Windows Support**: Kiro CLIがWindows 11上でネイティブ動作
  - PowerShellからインストール、バックグラウンド自動更新

- 🤖 **Headless Mode**: CI/CDパイプライン、自動化スクリプト向け非インタラクティブモード
  - `KIRO_API_KEY`環境変数でAPI認証
  - `--no-interactive`でプロンプト実行
  - `--trust-all-tools`または`--trust-tools`でツール権限事前付与
  - Pro、Pro+、Power契約者向け

**動作変更**:
- ⚠️ **Terminal UIがデフォルトに**: 新TUIがデフォルトチャットインターフェース
  - `Ctrl+G`: Crew Monitor（サブエージェント活動リアルタイム追跡）
  - `/theme`: カラーカスタマイズ
  - `/copy`: SSH越しクリップボードアクセス
  - `/transcript`: 会話履歴をページャーで表示
  - `/guide`: オンボーディングエージェントに切替
  - `/spawn`: 並列エージェントセッション実行
  - サブエージェントのタスク依存関係サポート
  - `--classic`または`kiro-cli settings chat.ui "classic"`で従来UIに切替可能

**新規設定・環境変数**:
- `KIRO_API_KEY`: Headless Mode用API認証
- `chat.ui`: チャットUIの選択（`"tui"`/`"classic"`）

**パッチ**:
- v2.0.1（2026-04-16）: `--trust-all-tools`が非インタラクティブモードで無視される問題を修正

**📖 詳細解説**: [16. v2.0.0メジャーアップデート](../01_features/16_v2MajorUpdate.md)、[18. Terminal UI](../01_features/18_TerminalUI.md)（デフォルト化）、[20. Kiro guide agent](../01_features/20_GuideAgent.md)（/guide）

**出典**: `kiro-cli version --changelog=all`、[公式Changelog](https://kiro.dev/changelog/cli/2-0/)

---

### v1.29.x CLI（2026-04-01〜04-11）

公式Changelogサイトに独立ページなし。`kiro-cli version --changelog=all`にのみ存在する9バージョン（v1.29.0〜v1.29.8）。TUIのコア機能追加とバグ修正が集中したリリース期間。

**主要な変更**:
- 🖥️ **TUI全コア機能対応**（v1.29.0）: サブエージェント、Code Intelligence、タスク管理がTUIで利用可能に
- 🎨 **`/theme`コマンド**（v1.29.3）: テーマカラーのカスタマイズ、コードdiffカラー設定
- 📋 **`/guide`コマンド**（v1.29.7）: Kiroガイドエージェントへの切替
- 📖 **`/transcript`コマンド**（v1.29.7）: 会話履歴を`$PAGER`で表示（`Ctrl+T`）
- 📎 **`@prompt`構文**（v1.29.6）: TUI/CLI引数でプロンプトをトリガー
- 🔍 **`Ctrl+R`逆インクリメンタル検索**（v1.29.6）: TUIプロンプト入力での履歴検索
- 🔌 **MCP Registry対応**（v1.29.4）: V2 ACPコードパスでのMCPレジストリサポート
- 🛡️ **`--trust-all-tools`確認**（v1.29.8）: 確認プロンプトと警告を追加
- 💬 **`/chat new` in TUI**（v1.29.0）: TUI内でCLI再起動なしに新会話開始
- 🔧 **`/hooks`コマンド**（v1.29.6）: V2 TUIでのフック管理（→ 詳細: [01_features/22_Hooks.md](../01_features/22_Hooks.md)）

**新規設定**:
- `hooks.showStatus`: フックステータスメッセージの抑制（v1.29.0）（→ 詳細: [01_features/22_Hooks.md](../01_features/22_Hooks.md)）

**バグ修正（主要なもの）**:
- YAML frontmatterのCRLF改行対応（v1.29.0）
- 破損した履歴ファイルでのパニック修正（v1.29.0）
- V1サブエージェントのファイル読み取りアクセス修正（v1.29.1）
- ターミナルマルチプレクサでのIME入力修正（v1.29.1）
- セッション注入MCPサーバーのモードスワップ間消失修正（v1.29.2）
- Kittyプロトコルシーケンスリーク修正（v1.29.2）
- tmuxペインタイトルのAPC破損修正（v1.29.3）
- 孤立bunプロセス修正（v1.29.4）
- MCP OAuth再認証・トークン期限検出修正（v1.29.4）
- TUIモードでの入力遅延修正（v1.29.8）
- セッション再開時のツール実行中表示修正（v1.29.8）

**📖 詳細解説**: [20. Kiro guide agent](../01_features/20_GuideAgent.md)（/guide、v1.29.7）、[22. Smart Hooks](../01_features/22_Hooks.md)（/hooks、v1.29.6）

**出典**: `kiro-cli version --changelog=all`
※公式Changelogサイトに独立ページなし

---

### v1.28.0 CLI（2026-03-20）

**主要な変更**:
- 🖥️ **新ターミナルUI（実験的）**: `kiro-cli --tui`フラグで有効化
  - ライブステータスバー、リッチMarkdownレンダリング（構文ハイライト付きコードブロック）
  - インタラクティブパネル（コンテキスト、セッション、ツール管理）
  - コンテキストオーバーレイ（ツール、ヘルプ）
  - `kiro-cli settings chat.ui "tui"`で永続設定可能

- 💬 **`/chat new`コマンド**: CLI再起動なしで新しい会話を開始

- 📋 **`--list-models`フラグ**: 利用可能なモデルを非インタラクティブに一覧表示

**バグ修正（3件）**:
- `--resume-picker`が多数のセッションがあるディレクトリで新チャットにフォールスルーする問題を修正
- `Ctrl+C`が大規模ディレクトリ走査中のglob/grepツールを中断しない問題を修正
- 単一イベントツールコールがサイレントにドロップされることによるthinkingツール無限ループを修正

**パッチ**:
- v1.28.1（2026-03-20）: シェルコマンド信頼パターンの元コマンドパス保持修正、サブエージェントへのプロンプト参照解決修正
- v1.28.2（2026-03-26）: TUI v2拡張（`/code`コマンド、`/agent create & edit`、ファイルシステムパスタブ補完、ターミナル通知、プロンプト毎クレジット/時間表示、OSC 9対応、挨拶設定）、ナレッジベースinclude/excludeパターン修正、`/clear`セッション履歴永続化修正、ACP/TUIでのdisabledTools設定対応、セッション・モデル信頼性修正、TUI非ラテン文字入力・レンダリング修正
- v1.28.3（2026-03-28）: "profileArn is required but no profiles are available"エラー修正

**📖 詳細解説**: [18. Terminal UI](../01_features/18_TerminalUI.md)

**出典**: `kiro-cli version --changelog=all`、[公式Changelog](https://kiro.dev/changelog/cli/1-28/)

---

### v1.27.0 CLI（2026-03-02）

**主要な変更**:
- 🤖 **Simplified Agent Creation**: `/agent create`がAI支援モードをデフォルト化
  - 従来の`/agent generate`ワークフローを統合
  - `--manual`フラグで従来のエディタベース作成も可能
  - 起動時に作成引数を直接指定してインタラクティブメニューをバイパス可能

- 🔒 **Granular Tool Trust**: ツール使用時のインタラクティブピッカーで信頼スコープを選択
  - **shellコマンド**: 完全一致/引数任意/ワイルドカードの段階的スコープ
  - **read/writeツール**: ファイルパス/ディレクトリ/ツール全体でスコープ指定
  - チェーンされたシェルコマンドの自動処理

- ⚙️ **Session Settings Tool**: セッション内で一時的に設定変更可能（→ 詳細: [04_reference/04_built-in-tools.md#sessionsession-settings-tool](../04_reference/04_built-in-tools.md#sessionsession-settings-tool)）
  - モデル選択、機能トグル、動作調整
  - 全セッションオーバーライドはインメモリで、セッション終了時に自動リセット

- 🧠 **Tree-sitter Fallback**: LSPサーバーが`textDocument/documentSymbol`をサポートしない場合のフォールバック

- 🐧 **Linux ARM対応**: aarch64でのembeddings有効化

**動作変更**:
- ⚠️ **`/agent create`と`/agent generate`の統合**: `/agent create`がAI支援モードをデフォルトに（`--manual`で従来動作）
- ツールバリデーションエラーメッセージの改善（必須フィールド表示、内部詳細非表示）

**バグ修正（18件）**:
- エージェントスワップ時のコンテキスト使用率リセット
- MCPトランスポートクローズエラーメッセージの改善
- Unix慣例に従い`$VISUAL`を`$EDITOR`より優先
- LSPクライアントのサーバー機能・動的登録の尊重
- `/agent list`のソースロケーション表示修正
- `--directory`フラグでのエージェント配置修正
- `--from`フラグのパフォーマンス改善
- 非インタラクティブモードでのASCIIバナー・UIノイズ非表示
- エージェント編集コマンドの一時ファイルバリデーション
- AI支援エージェント作成のデフォルトディレクトリ修正
- パイプされたstdioでのrawモードパニック防止
- サブエージェント/ACPエージェント設定のfile:// URI相対解決
- `/model`でのモデル切替時コンテキスト使用率リセット
- `Ctrl+C`の割り込み・プロンプト復帰動作修正
- サブエージェントのmodelフィールド尊重修正
- `Ctrl+C`でのカーソル復元・子プロセス終了
- 不正なPDFファイルのナレッジベースインデックス時クラッシュ修正
- macOSでのTLS証明書キャッシュによる起動時間1-2秒短縮

**パッチ**:
- v1.27.1（2026-03-05）: bashコマンドがターミナルアクセス時にハングする問題を修正（SIGTTIN）
- v1.27.2（2026-03-09）: マルチサブエージェント権限プロンプトでのエージェント名・クエリ表示、シンボリックリンク追跡・エージェント設定重複排除、ナレッジ検索のUTF-8マルチバイト境界パニック修正、ホームディレクトリでの不要なエージェント競合警告防止
- v1.27.3（2026-03-18）: `cleanup.periodDays`設定追加（古い会話/セッション/ナレッジベースの自動削除）、stopフックイベントペイロードにアシスタント応答を含める、同時セッション間でのTODOリスト共有修正、glob展開での読み取り不可ファイルスキップ、CLI履歴の入力毎永続化、信頼シェルコマンドパターンのallowedCommands上書き修正、git/npmコマンドのreadonly判定修正、複数承認待ちサブエージェントのスタック修正、無効なJSON応答リトライ時のツール使用履歴保持、SIGTERM時のMCP子プロセスクリーンアップ

**新規設定**:
- `cleanup.periodDays`: 古い会話/セッション/ナレッジベースの自動削除期間（v1.27.3）

**📖 詳細解説**: [17. Granular Tool Trust](../01_features/17_GranularToolTrust.md)

**出典**: `kiro-cli version --changelog=all`、[公式Changelog](https://kiro.dev/changelog/cli/1-27/)

---

### v1.26.0 CLI（2026-02-12）

**主要な変更**:
- 📎 **@file/@directory展開**: インラインコンテンツ参照の展開機能（→ 詳細: [01_features/24_FileReferences.md](../01_features/24_FileReferences.md)）
  - チャット入力で`@file`、`@directory`を使用してファイル/ディレクトリ内容を直接参照
  
- 🔗 **統合エントリポイント**: `kiro-cli integrations install kiro-command-router`
  - Kiro統合コマンドルーターのインストール
  
- 📚 **Skills自動読み込み**: `.kiro/skills/`と`~/.kiro/skills/`のSkillsがデフォルトエージェントに自動提供（Custom Agents との関係 → [01_features/23_Steering.md](../01_features/23_Steering.md)）
  - Agent設定での明示的な`skill://`指定が不要に
  
- 🔧 **Shell tool working_dirパラメータ**: cdプレフィックス不要でワーキングディレクトリ指定
  
- 📊 **トークン数表示**: `/tools`出力でツールごとの推定トークン数とオリジン別合計を表示
  
- 💡 **UX改善**:
  - Agent名タブ補完（`/agent swap`、`/agent delete`）にゴーストテキストヒント
  - 動的モデルタブ補完（`/model`コマンド、ファジーマッチング・ゴーストテキスト）
  - `/help --legacy <command>`でコマンド固有のレガシーヘルプ
  - `chat.enablePromptHints`設定で起動時ヒント表示制御（デフォルト: true）
  
- 🔌 **ACP強化**: `--agent`フラグ対応、ACP/subagent用`code`ツール追加

**動作変更**:
- ⚠️ **Agent名が位置引数に変更**: `kiro-cli agent create my-agent`（旧: `--name my-agent`）
- ⚠️ **Agent editデフォルト変更**: 引数なしで現在のエージェントを編集
- ツール説明の切り詰め廃止（大きな説明は警告表示に変更）
- introspect検索アルゴリズム改善

**新規設定・環境変数**:
- `KIRO_LOG_NO_COLOR`: カラーログ出力の無効化
- `chat.enablePromptHints`: 起動時ヒント表示制御（デフォルト: true）

**バグ修正（11件）**:
- インタラクティブシェルプロンプトの即時表示（改行待ち不要に）
- Opus 4.6のコンテキストウィンドウオーバーフロー対応
- subagentインジケーターの`--no-interactive`フラグ対応
- `/context show`でglobパターン表示
- subagentツール・ACPでのCompaction失敗修正
- ファイル名とname fieldが異なるエージェントの検索対応
- LSPクライアントのclientInfo報告
- ACPのデフォルトエージェント読み込み修正
- `/clear`コマンドのANSI出力文字化け修正
- ホームディレクトリでのsteering重複排除（`/context show`）
- CLI終了時のMCPサーバープロセス正常終了

**📖 詳細解説**: [24. @file references](../01_features/24_FileReferences.md)、[07. Skills](../01_features/07_Skills.md)（自動読み込み）、[13. ACP](../01_features/13_ACP.md)（--agent フラグ・code ツール）

**出典**: `kiro-cli version --changelog=all`（CLI起動メッセージ）

**パッチ**:
- v1.26.2（2026-02-17）: コンテキストウィンドウオーバーフローエラー時のAuto compaction修正

---

### v1.25.1 CLI（2026-02-12）

**主要な変更**:
- 🔐 **External Identity Provider対応**: Okta/Microsoft Entra IDによるEnterprise SSO
  - IAM Identity Centerと併用可能
  - SCIM自動プロビジョニング
  - IDE/CLI共通設定
  - ブラウザベースOAuthフロー

**📖 詳細解説**: [12. Remote Auth](../01_features/12_RemoteAuth.md)（Okta/Entra ID SSO 対応）

**詳細**: [Kiro CLI v1.25.1 Changelog](https://kiro.dev/changelog/cli/external-identity-provider-support-for-kiro-cli/)

---

### v1.25.0 CLI（2026-02-04）

**主要な変更**:
- 🔌 **Agent Client Protocol (ACP)**: JetBrains IDEs、Zed等のACP対応エディタでKiroをカスタムエージェントとして使用可能
  - `kiro-cli acp`コマンドでJSON-RPC over stdin/stdout通信
  - 標準ACPメソッド + Kiro拡張（スラッシュコマンド、MCPツール、セッション管理）
  - セッション保存: `~/.kiro/sessions/cli/`
  
- 💡 **Help Agent**: Kiro CLIドキュメントを使用した組み込みヘルプエージェント
  - `/help`コマンドで切り替え、`/help <質問>`で直接質問
  - コマンド、ツール、設定、機能について即座に回答
  - `.kiro/`ディレクトリに設定ファイルを作成可能
  
- 🔒 **Enterprise Web Tools Governance**: 組織全体でweb_search/web_fetchツールを無効化可能
  - 管理者がKiroコンソールから設定
  - 無効化時、ユーザーは`/tools`で通知を確認
  
- 🎯 **Subagent Access Control**: サブエージェントの細粒度アクセス制御
  - `availableAgents`: 起動可能なエージェントを制限
  - `trustedAgents`: 承認プロンプトなしで実行可能なエージェントを指定
  - Globパターン（`test-*`等）をサポート
  
- 🚀 **Exit Codes for CI/CD**: 構造化された終了コードで自動化をサポート
  - ※v2.27.1（2026-10-02）で、非対話実行において指定エージェントが利用できない場合の終了コード 4 が追加されました。公式 [Exit codes](https://kiro.dev/docs/reference/exit-codes/) ページに終了コード 4（Requested Agent Not Found）が掲載されています（→ [v2.27.1](#v2271-cli2026-10-02)）。
  - コード0: 成功、コード1: 一般的な失敗、コード3: MCPサーバー起動失敗
  - `--require-mcp-startup`オプションでMCPサーバー必須化

**📖 詳細解説**: [13. ACP](../01_features/13_ACP.md)、[14. Help Agent](../01_features/14_HelpAgent.md)、[15. Exit Codes](../01_features/15_ExitCodes.md)、[11. URL Permissions](../01_features/11_URLPermissions.md)（Enterprise Web Tools Governance）、[02. Subagents](../01_features/02_Subagents.md)（Access Control）

**詳細**: [Kiro CLI v1.25.0 Changelog](https://kiro.dev/changelog/cli/1-25/)

---

### v1.24.0 CLI（2026-01-16）

**主要な変更**:
- 📚 **Skills**: 大規模ドキュメント向けの段階的コンテキストロード機能
  - メタデータのみ起動時ロード、本文はオンデマンド
  - YAMLフロントマター（name、description）必須
  - `skill://` URIスキームでリソース指定
- 🎨 **Custom Diff Tools**: 外部Diffツール統合機能
  - delta、difftastic、VS Code等15種類のツール対応
  - `chat.diffTool`設定で選択可能
  - ターミナルツール8種類、GUIツール7種類をサポート
- 🔍 **AST Pattern Tools**: 構文木ベースのコード検索・変換ツール
  - **pattern-search**: 構文構造を理解した精密な検索
  - **pattern-rewrite**: ASTパターンによる安全なコード変換
  - 文字列リテラル・コメント内の誤検出を排除
- 🧠 **Improved Code Intelligence**: 18言語で組み込みコード理解機能
  - LSPセットアップ不要で即座に利用開始
  - `/code overview`コマンドで完全なワークスペース概要取得
  - `--silent`オプションでクリーンな出力
  - Bash, C, C++, C#, Elixir, Go, Java, JavaScript, Kotlin, Lua, PHP, Python, Ruby, Rust, Scala, Swift, TSX, TypeScript対応
- 📦 **Conversation Compaction**: 会話履歴の圧縮機能
  - `/compact`コマンドで手動実行
  - コンテキストウィンドウオーバーフロー時に自動実行
  - `compaction.excludeMessages`、`compaction.excludeContextWindowPercent`で設定可能
  - 新セッション作成、`/chat resume`で元のセッションに復帰可能
- 🔒 **Granular URL Permissions**: web_fetchツールのURL権限細粒度制御
  - 正規表現パターンで信頼ドメイン自動許可
  - ブロックパターンで特定サイト遮断
  - 信頼パターン外のURLは承認プロンプト表示
- 🌐 **Remote Authentication**: リモートマシンでのGoogle/GitHub認証対応
  - SSH、SSM、コンテナ環境でポートフォワーディング対応
  - Builder ID、IAM Identity Centerはデバイスコード認証標準対応

**📖 詳細解説**: [07. Skills](../01_features/07_Skills.md)、[08. Custom Diff Tools](../01_features/08_CustomDiffTools.md)、[09. AST Pattern Tools](../01_features/09_ASTPatternTools.md)、[01. LSP / Code Intelligence](../01_features/01_LSP.md)（18言語対応・/code overview）、[10. Conversation Compaction](../01_features/10_ConversationCompaction.md)、[11. URL Permissions](../01_features/11_URLPermissions.md)、[12. Remote Auth](../01_features/12_RemoteAuth.md)

**詳細**: [Kiro CLI v1.24.0 Changelog](https://kiro.dev/changelog/cli/1-24/)

**パッチ**:
- v1.24.1（2026-01-25）: プロンプトとツールスペックの更新によるエージェント機能拡張

---

### v1.23.1 CLI（2025-12-23）

**主要な変更**:
- 🔧 **Grep/Glob Tools改善**: 実行詳細情報の追加
- 🛡️ **Subagent Security**: デフォルトエージェントでのsubagentツールを非信頼に変更
- 🐛 **Plan Agent修正**: 書き込みツールアクセスを削除
- 🔧 **コマンド改善**: /save、/loadコマンドの非推奨警告でパラメータ受け入れを修正
- 🐛 **MCP表示修正**: 無効化されたMCPサーバーが初期化中として表示される問題を修正
- 🐛 **MCP Tool名解析**: メインチャットとsubagent間でのMCPツール名解析の不整合を修正

**📖 詳細解説**: [05. Grep/Glob Tools](../01_features/05_GrepGlob.md)、[02. Subagents](../01_features/02_Subagents.md)、[03. Plan Agent](../01_features/03_PlanAgent.md)

**詳細**: [Kiro CLI v1.23.1 Changelog](https://kiro.dev/changelog/)

---

### v1.23.0 CLI（2025-12-18）

**主要な変更**:
- 🎉 **Subagents**: 複雑なタスクを専門エージェントに委譲、ライブ進捗追跡機能
- 🧠 **Plan Agent**: アイデアを構造化された実装計画に変換（Shift + Tab または /plan コマンド）
- 🔍 **Grep/Glob Tools**: 高速ファイル検索ツール（.gitignore対応）
- 💬 **Multi-Session Support**: 複数チャットセッション管理機能
- 🔌 **MCP Registry Support**: MCPツールのガバナンス機能
- 🤖 **Default Agent Prompt**: Kiro CLI機能をハイライトするデフォルトエージェントプロンプト
- ⚙️ **Model Persistence**: /model set-current-as-defaultコマンドでモデル選択を永続化（保存先: `~/.kiro/settings.json`。※v2.2.1で `~/.kiro/settings/cli.json` に変更。※v2.6.0で `/model`・`/effort` は自動永続化され `set-current-as-default` は不要）
- 🚀 **LSP Performance**: Code Intelligenceツールの読み込み時間改善

**📖 詳細解説**: [02. Subagents](../01_features/02_Subagents.md)、[03. Plan Agent](../01_features/03_PlanAgent.md)、[04. Multi-Session](../01_features/04_MultiSession.md)、[05. Grep/Glob Tools](../01_features/05_GrepGlob.md)

**詳細**: [Kiro CLI v1.23.0 Changelog](https://kiro.dev/changelog/subagents-plan-agent-grep-glob-tools-and-mcp-registry/)

---

### v1.22.0 CLI（2025-12-11）

**主要な変更**:
- 🧠 **Code Intelligence**: Language Server Protocol (LSP)統合による高精度コード理解機能
  - **Go-to-definition**: 関数・変数の定義箇所への即座のジャンプ
  - **Find references**: シンボルの使用箇所を全コードベースから検索
  - **Hover情報**: カーソル位置での詳細情報表示
  - **Diagnostics**: リアルタイムエラー・警告検出
  - **Kiro IDEとの統合**: IDEと同等のコード理解機能をCLIで提供
  - **コンテキスト認識**: より正確なコードナビゲーション・リファクタリング提案

- 📚 **Knowledge Index**: Agent設定での知識ベース構成と自動インデックス化
  - **カスタム知識ソース**: Agent設定でドメイン固有の知識源を定義
  - **自動同期**: コードベースとの自動同期でコンテキストを最新状態に維持
  - **ドメイン固有コンテキスト**: プロジェクト特有の知識を自動的に提供
  - **Agent Schema Configuration**: 知識ベースの構造化設定

- 🔧 **Enhanced Auto-compaction**: 長い会話の自動要約機能強化
  - **コンテキスト管理**: 会話履歴の効率的な圧縮
  - **メモリ最適化**: 重要な情報を保持しながら容量削減

- 🛡️ **Improved Guardrails**: ファイル読み取りの安全性向上
  - **アクセス制御**: ファイル操作の権限管理強化
  - **セキュリティ**: 不正なファイルアクセスの防止

**📖 詳細解説**: [01. LSP / Code Intelligence](../01_features/01_LSP.md)

**詳細**: [Code Intelligence and Knowledge Index](https://kiro.dev/changelog/code-intelligence-and-knowledge-index/)

---

### v1.21.0 CLI（2025-11-25）

**主要な変更**:
- 🌐 **Web Search & Fetch**: リアルタイムインターネット情報アクセス機能
  - **Web検索**: 最新ドキュメント・技術情報の即座検索
  - **コンテンツ取得**: URLからの直接コンテンツフェッチ
  - **ライブラリ情報**: 最新バージョン・リリース情報の取得
  - **技術問題解決**: Stack Overflow、GitHub Issues等からの解決策リサーチ
  - **ワークフロー統合**: ブラウザ切り替え不要の開発環境

- 🔧 **Built-in Tools拡張**: Web関連ツールの標準搭載
  - **web_search**: キーワードベースのWeb検索ツール
  - **web_fetch**: URL指定でのコンテンツ取得ツール
  - **開発効率化**: 情報収集からコード実装まで一元化

- 📊 **Real-time Information**: 動的情報への即座アクセス
  - **API仕様**: 最新のAPI仕様・変更点の確認
  - **ベストプラクティス**: 最新の開発手法・パターンの取得
  - **エラー解決**: リアルタイムでのエラー情報・解決策検索

**詳細**: [Web Search and Fetch for Kiro CLI](https://kiro.dev/changelog/web-search-and-fetch-for-kiro-cli/)

---

### v1.20.2 CLI（2025-11-25）

**主要な変更**:
- 🔧 **Context Management改善**: コンテキスト管理機能の向上
  - 会話履歴の効率的な管理
  - プロジェクト固有のコンテキスト保持
- 📝 **TODO Lists強化**: タスク管理機能の改善
  - タスクの構造化
  - 進捗追跡の向上
- 🐛 **バグ修正**: 安定性向上のための修正

**詳細**: [Improvements to Context Management and Todo Lists](https://kiro.dev/changelog/improvements-to-context-management-and-todo-lists/)

---

### v1.20.1 CLI（2025-11-24）

**主要な変更**:
- 🔧 **Agent修正**: Agent機能の安定性向上
  - カスタムエージェントの動作改善
  - エージェント切り替えの安定化
- 🔌 **MCP with Workspaces**: ワークスペース対応MCP機能の修正
  - マルチルートワークスペースでのMCP動作改善
- 🎨 **Code Block Styling**: コードブロック表示の改善
  - 構文ハイライトの向上
  - 表示レイアウトの最適化

**詳細**: [Fixes for Agents, MCP with Workspaces, and Code Block Styling](https://kiro.dev/changelog/fixes-for-agents-mcp-with-workspaces-and-code-block-styling/)

---

### Kiro CLI初回リリース（2025-11-17）

**🎉 Kiro CLI誕生**:
- 🚀 **Amazon Q Developer CLIからの移行**: 既存技術基盤を継承
- 🤖 **Auto Agent**: パフォーマンス・効率・品質のバランス最適化
- 🔐 **Social Login**: ソーシャルログイン対応
- 🧠 **Claude Haiku 4.5**: 新モデル対応
- 🔧 **Agent Mode**: カスタムエージェント機能
- 🔌 **MCP Support**: Model Context Protocol統合
- 📝 **Steering Files**: プロジェクト固有の設定管理（→ 詳細: [01_features/23_Steering.md](../01_features/23_Steering.md)）

**インストール**:
```bash
curl -fsSL https://cli.kiro.dev/install | bash
```

**詳細**: [Introducing Kiro CLI](https://kiro.dev/blog/introducing-kiro-cli/)

---

## 変更カテゴリについて

各バージョンの変更は、次の 4 カテゴリの見出し（例:「機能追加（2件）」）に分類して記載しています。

| カテゴリ | 説明 |
|----------|------|
| **機能追加** | 新しい機能の追加や既存機能の大幅な拡張 |
| **改善** | 既存機能のパフォーマンス向上や使いやすさの改善 |
| **バグ修正** | 不具合の修正 |
| **セキュリティ** | セキュリティ関連の修正や強化 |

**書式の補足**:
- 各項目の先頭絵文字（🔧・💡・🔐 など）はカテゴリを示すものではなく、内容の目印（ハイライト）です。
- 変更が特定の環境・ユーザーに限られる場合は、そのバージョンのエントリに「**影響対象**」欄（例: `Windows 環境`）を付記します。

---

## 移行情報

### Amazon Q Developer CLI → Kiro CLI

#### 移行タイムライン
- **2025-11-17**: Amazon Q Developer CLI v1.19.7（最終版）リリース
- **2025-11-17**: Kiro CLI初回リリース発表
- **継続性**: 既存ワークフロー・購読は継続

#### 主要な変更点

**開発形態**:
- **旧**: オープンソース（MIT License）
- **新**: クローズドソース（AWS Intellectual Property License）

**技術継承**:
- ✅ Agent機能（カスタムエージェント、設定管理）
- ✅ MCP統合（Model Context Protocol）
- ✅ Steering Files（プロジェクト固有設定）
- ✅ 既存のワークフロー・コマンド体系

**新機能追加**:
- 🆕 Auto Agent（最適化されたデフォルトエージェント）
- 🆕 Social Login（ソーシャルログイン）
- 🆕 Claude Haiku 4.5対応
- 🆕 Web Search & Fetch機能
- 🆕 Code Intelligence（LSP統合）
- 🆕 Subagents（並列タスク実行）

#### 移行方法

**既存ユーザー**:
1. Amazon Q Developer CLI v1.19.7は継続利用可能
2. Kiro CLIへの移行は任意
3. 設定・ワークフローは基本的に互換性あり

**新規ユーザー**:
```bash
# Kiro CLI インストール
curl -fsSL https://cli.kiro.dev/install | bash

# 基本的な使用方法は同じ（コマンド名は kiro-cli。
# `kiro` 単体は kiro-cli integrations install kiro-command-router 導入後のみ）
kiro-cli chat "Hello, world!"
```

---

## 📚 関連リンク

- [Kiro CLI公式サイト](https://kiro.dev/cli/) - 最新情報とドキュメント
- [Kiro CLI Changelog](https://kiro.dev/changelog/) - 公式変更履歴
- [GitHub Repository](https://github.com/kirodotdev/Kiro) - Issue報告・機能要望
- [Discord Community](https://discord.gg/kirodotdev) - コミュニティサポート
- [旧Amazon Q Developer CLI](https://github.com/aws/amazon-q-developer-cli) - 旧バージョン（OSS）

---

## 🔄 更新頻度

このChangelogは以下のタイミングで更新されます：
- 新しいバージョンのリリース時
- 重要な機能追加・変更時
- セキュリティアップデートのリリース時
- コミュニティからの重要なフィードバック時

**最終更新**: 2026-12-30（v3.14.0 対応追加。最新掲載範囲を v3.14.0〜v3.11.0 の 6 件（3.11〜3.14 の 4 系列）にし、v3.10.0 をバージョン履歴の先頭へ移動。公式の項目数（v3.14.0=39）に合わせ、CLI 内蔵 changelog は参照していない。v3.10.1〜v3.10.3 は引き続き未反映）／ 前回 2026-12-22（v3.11.0・v3.11.1・v3.12.0・v3.12.1・v3.13.0 対応追加。最新掲載範囲を v3.13.0〜v3.10.0 の 6 件（3.10〜3.13 の 4 系列）にし、v3.9.0〜v3.7.0 の 6 件をバージョン履歴の先頭へ移動。公式の項目数（v3.11.0=13、v3.11.1=8、v3.12.0=28、v3.12.1=1、v3.13.0=20）に合わせ、CLI 内蔵 changelog は利用できない前提で参照していない。v3.10.1〜v3.10.3 は公式にあるが未反映と注記）／ 前回 2026-12-10（v3.8.1・v3.8.2・v3.9.0・v3.10.0 対応追加。最新掲載範囲を v3.10.0〜v3.7.0 の 7 件（3.7〜3.10 の 4 系列）にし、v3.6.2〜v3.4.0 の 5 件をバージョン履歴の先頭へ移動。公式の項目数（v3.8.1=9、v3.8.2=1、v3.9.0=31、v3.10.0=20）に合わせ、内蔵 changelog（v3.9.0・v3.10.0）との件数・分類の差を注記。v3.8.0 の出典を CLI 内蔵 changelog から公式の名前付きページ Memory Across Devices（5 項目）に差し替え。v3.1.0 の compaction Hook と v2.36.0 のアップグレードの警告に相互参照を追加）／ 前回 2026-12-01（v3.4.0・v3.5.0・v3.6.0・v3.6.1・v3.6.2・v3.7.0・v3.7.1・v3.8.0 対応追加。最新掲載範囲を v3.8.0〜v3.4.0 の 8 件にし、v3.3.0〜v3.0.0 の 5 件をバージョン履歴の先頭へ移動。公式の項目数（v3.4.0=35、v3.5.0=35、v3.6.0=21、v3.6.1=1、v3.6.2=13、v3.7.0=41、v3.7.1=7）に合わせ、v3.8.0 は公式未掲載のため CLI 内蔵 changelog（3 項目）のみ）／ 前回 2026-11-17（v3.0.0・v3.1.0・v3.2.0・v3.2.1・v3.3.0 対応追加。最新掲載範囲を v3.3.0〜v3.0.0 の 5 件にし、v2.37.1〜v2.34.1 の 8 件をバージョン履歴の先頭へ移動。公式の項目数（v3.0.0=2、v3.1.0=53、v3.2.0=21、v3.2.1=17、v3.3.0=17）に合わせ、内蔵 changelog（v3.2.1・v3.3.0）との件数・分類の差を注記）／ 前回 2026-10-25（v2.33.1・v2.34.0対応追加、最新掲載範囲を v2.34.0 / v2.33.1 / v2.33.0 / v2.32.0 の 4 件に更新し、v2.31.1・v2.31.0 をバージョン履歴の先頭に移動。v2.33.0 の出典を CLI 内蔵 changelog から公式 Changelog（29 項目）に差し替え、分類・文言を公式に合わせ、V2／V3 の適用範囲の未確認事項を更新。v2.29.0 Memory・v2.32.0 Workflow の計画プレビュー・v2.31.0 Workflows の起動へ相互参照を追加）
