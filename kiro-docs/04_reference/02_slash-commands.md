[ホーム](../../README.md) > [リファレンス](README.md) > Slash Commands

# Kiro CLI Slash Commands リファレンス

**出典**: [Slash commands - Kiro CLI Documentation](https://kiro.dev/docs/reference/slash-commands/)（Page updated: December 8, 2026。見出しの一覧、全節、キーボードショートカットを December 8, 2026 版と照合済み。v3.11.0〜v3.14.0 の反映では公式 Slash commands を再取得していません）

Kiro CLI のインタラクティブチャットセッション内で使用できるすべてのスラッシュコマンドを網羅する辞書的リファレンスです。

> 📌 **V3 コマンドについて**: 本リファレンスは、`### /` 見出しの数をコマンド数の正準値とします（現在 **54**）。V2 でも使えるコマンドに加え、公式 Slash commands に節がある V3 のコマンド 11 件（`/autonomous`・`/config`・`/diagram`・`/permissions`・`/powers`・`/recap`・`/sandbox`・`/sessions`・`/spec`・`/upgrade-agent`・`/workflow`）も本ページに節を持ちます。各節の冒頭に「**V3 のみ**」と導入版を書いています（導入版が公式 Changelog・本サイトの changelog で確認できないコマンドは、その旨を節に書いています）。v3.8.1 で加わった `/review` は、公式 Slash commands が V2／V3 を明記していないため、この 11 件に数えず、節の冒頭に導入版と「公式は V2／V3 を明記していない」を書いています。V3 の追加・変更の一覧は [09_v3/](../09_v3/README.md) を参照してください。
>
> ⚠ **本ページの数に含めないもの**: 公式の Slash commands に見出しがない `/memories`（v2.29.0 追加。公式 [Memory](https://kiro.dev/docs/memory/)（Page updated: December 9, 2026）に記載。v3.8.0 で端末間の同期・取り込み・書き出しと 3 つの選択肢が加わり、v3.9.0 で取り込みと書き出しがすべての利用者に開かれた。→ [48. v2.29 新機能](../01_features/48_v229NewFeatures.md)・[57. v3.4〜v3.8 新機能](../01_features/57_v34NewFeatures.md)）は、本ページの数に含めていません。また、`/feedback`・`/stats`・`/voice`（`/voice` は公式 Voice ページが出典）は、公式の Slash commands に見出しがなく、本サイトだけが節を持ちます（出典は各節の注記）。`/kmux`（kmux を開くスラッシュコマンド）は、公式 Changelog v3.12.1 の Patches 節が「the `/kmux` description」に触れているだけで、公式 Slash commands の節を確認していないため、本ページに節を作らず、数に含めていません（kmux は → [59. v3.11〜v3.13 新機能](../01_features/59_v313NewFeatures.md#kmux--複数のセッションを並べて動かすv3120v3121v3130)）。
>
> 3.0.0 で V3 が対話型の既定になりました。公式 [Slash commands](https://kiro.dev/docs/reference/slash-commands/)（Page updated: December 8, 2026）は V3 のコマンドも同じ一覧に載せています。
---

## 📋 目次

- [概要](#概要)
- [スラッシュコマンド一覧](#スラッシュコマンド一覧)
- [Skill ベースのスラッシュコマンド](#skill-ベースのスラッシュコマンド)
- [キーボードショートカット](#キーボードショートカット)
- [関連リンク](#関連リンク)

---

## 概要

**出典**: [Slash commands - Overview](https://kiro.dev/docs/reference/slash-commands/#overview)

スラッシュコマンドは、インタラクティブチャットセッション内で会話を中断せずにアクションを実行する特殊コマンドです。**フォワードスラッシュ（`/`）で始まり**、よくあるタスクのショートカットを提供します。

### 使用方法

スラッシュコマンドは **インタラクティブチャットモードのみ** で利用可能です：

```bash
kiro-cli chat
> /help
```

---

## スラッシュコマンド一覧

公式ページに記載されているコマンドに加え、`/voice`（v2.18.0+、公式 Voice ページを出典）を掲載しています。**本ページには全 54 コマンドを掲載**しています（`### /` 見出しの数。`/save` / `/load` は 1 見出しに集約。v2.22.0 の `/fullscreen` で 41 → 42、v3.4.0〜v3.8.0 対応で V3 のコマンド 11 件を加えて 42 → 53、v3.8.1〜v3.10.0 対応で `/review` を加えて 53 → 54）。`/review` は `/fullscreen` の後、V3 のコマンド 11 件はその後にまとめています。公式の Slash commands に見出しがない `/memories` は数に含めていません。v2.28.0〜v2.33.0 の changelog に、V2 に適用される新しいスラッシュコマンドはありません（既存コマンドの `/model`・`/knowledge`・`/fullscreen` の記述を更新しました）。

### `/help`

Help Agent に切り替えて Kiro CLI 機能について質問、または classic ヘルプテキストを表示。

```bash
> /help                          # Help Agent に切替
> /help How do I configure MCP?  # 直接質問
> /help --legacy                 # classic ヘルプテキスト
> /help --legacy /context        # 特定コマンドのヘルプ
```

→ 詳細: [14. HelpAgent](../01_features/14_HelpAgent.md)

### `/quit`

インタラクティブチャットセッションを終了。

```bash
> /quit
```

エイリアス: `/exit`、`/q`

### `/clear`

新しいセッションを始めずに、現在の会話の状態をクリア。

```bash
> /clear
```

`/clear` は、同じセッションのまま、現在のセッションの会話履歴を消してコンテキストをリセットします。現在の会話を残して別の会話を始めるには `/chat new` を使います。V3 では、どちらのコマンドも、使用中のモデルが利用できる間はそのモデルを保ちます。`/clear` は effort のレベルを保ち、`/chat new` はそのモデルの保存済みの effort のレベルを読み込みます（公式 [Slash commands](https://kiro.dev/docs/reference/slash-commands/#clear)、Page updated: December 8, 2026）。

### `/context`

コンテキストファイルを管理し、コンテキストウィンドウ使用率を確認。

```bash
> /context show                       # コンテキストルール設定とマッチファイル表示
> /context add src/app.js             # コンテキストルール追加（ファイル）
> /context add "*.py"                 # グロブパターンで追加
> /context add "src/**/*.js"          # 再帰的グロブで追加
> /context remove src/app.js          # 指定ルール削除
> /context clear                      # 全ルール削除
```

**サブコマンド**: `show` / `add` / `remove`

> **注意**: コンテキスト変更はチャットセッション間で **保持されない**。永続化するにはエージェント設定ファイルを編集する必要があります。

### `/model`

セッションの AI モデルを選択。

```bash
> /model                               # 対話的ピッカー
> /model claude-opus-4.8              # 直接指定
> /model clau<Tab>                    # Tab 補完
> /model set-current-as-default       # 現在のモデルを既定として保存（v2.14.1 以降は必須）
> /model fallback                      # 現在のモデルのフォールバックを表示（V1・V2）／フォールバックのピッカーを開く（V3）
> /model fallback <model-id>           # 現在のモデルのフォールバックを 1 つ設定
> /model fallback clear                # 現在のモデルのフォールバックを解除
> /model edit                          # /model のピッカーに表示するモデルを選ぶ（v2.34.0+）
```

> **セッション限定（v2.14.1+）**: `/model` の選択は**現在のセッションにのみ適用**されます。既定として保存するには `/model set-current-as-default` を実行します（保存先は `chat.defaultModel`）。
>
> **推論設定（v2.23.0+）**: `/model` のピッカーで **Thinking**（対応モデルが extended reasoning を使うか）と **Effort**（推論の量）を選べます。表示されるのは選んだモデルが対応する設定と値だけです。`/model` が推論設定の主なインターフェースになり、ここで選んだ Effort は自動的に保存されます（公式 [Reasoning effort](https://kiro.dev/docs/models/effort/)）。推論ブロックを画面に表示するかどうかだけを制御する別の設定は、Kiro CLI 3.2.1 以降は `/settings output-details` の **Thinking**、それより前は `/settings display` の **Show thinking** です（公式 Slash commands）。→ [42. v2.23 新機能](../01_features/42_v223NewFeatures.md)
>
> **モデルフォールバック**: 公式 [Slash commands](https://kiro.dev/docs/reference/slash-commands/#model)（Page updated: December 8, 2026）の「Model fallback」は次のとおりです。
> - V3 のセッション（Kiro CLI 3.2.1 以降）では、`/model fallback` が現在のモデルのフォールバックのピッカーを開く。モデルを選ぶか、**Use default** を選んで選択を解除する。Kiro は選択を設定に保存する
> - V2 のセッションでは、`/model fallback` は Kiro CLI 2.27.1 から使える
> - `/model` の設定ペインの **Fallback** 行に、保存した選択が表示される
> - モデル自身をフォールバックにはできない
> - サブエージェントは、自分のモデルのフォールバックの設定を使う。サブエージェントのモデルの切り替えは、親セッションのモデルを変えない。V2 のサブエージェントのフォールバックには Kiro CLI 2.32.0 以降が要る
> - フォールバックを設定していない場合、Kiro は拒否に対してだけベンダーが推奨するフォールバックを使える。モデルが利用できないときは、ターンがエラーで終わる
> - API キーのセッションでは、フォールバックを設定できない
>
> 利用できないモデルや拒否のときの動作は、公式 [Model fallback](https://kiro.dev/docs/models/#model-fallback-notices) にあります。
>
> ※以前の公式（2026-10-24 版）は、V2 のピッカーの **None**（このマシンとプロファイルでフォールバックを無効にする）、1 ターンでモデルが切り替わるのは最大 3 回、V2 のセッションから起動したサブエージェントはそのセッションのフォールバックの設定に従う、V3 は v2.33.0 から設定を保存する、と説明していました。現行の公式にはこれらの記載がなく、本節は現行の公式の記述に合わせています。導入の経緯は → [46. v2.27 新機能](../01_features/46_v227NewFeatures.md)・[51. v2.32 新機能](../01_features/51_v232NewFeatures.md)・[49. v2.30 新機能](../01_features/49_v230NewFeatures.md)・[52. v2.33 新機能](../01_features/52_v233NewFeatures.md)
>
> **`/model edit`（v2.34.0+）**: `/model` のピッカーに表示するモデルを選びます。Space または Enter で、モデル・プロバイダー・すべてのモデルのどれかを切り替えます。隠したモデルも、`/model <model-id>`・`--model`・エージェント設定・フォールバック設定では引き続き使えます（公式 [Slash commands](https://kiro.dev/docs/reference/slash-commands/#model)）。実機 2.34.0 では、選択が設定キー `chat.modelPicker.hiddenModels` に保存されます（→ [設定リファレンス](01_settings.md)）。changelog に `[V3]` の表記はなく、公式にも V2／V3 の記載がないため、V2 でも使えるかは**未確認**です。→ [53. v2.34 新機能](../01_features/53_v234NewFeatures.md)
>
> **ピッカーの再設計（v3.9.0+）**: ピッカーで左右の矢印キーを押すと、検索・並べ替え・編集を切り替えます。`/model edit` は表示するモデルと隠すモデルを分けて示し、**Auto** と使用中のモデルは常に表示します（公式 Slash commands、Page updated: December 8, 2026。公式 [Changelog v3.9](https://kiro.dev/changelog/cli/3-9/) の Improvements「Redesigned `/model` picker」）。→ [58. v3.8.1〜v3.10 新機能](../01_features/58_v310NewFeatures.md)
>
> **作業中のピッカー（v2.28.0+）と Tab 補完（v2.33.0+）**: Kiro の作業中でも `/model` と `/effort` のピッカーが開き、選択は現在のターンが終わった後に適用されます（公式 Changelog v2.28。公式 Slash commands には記載がなく、V2／V3 の区別は changelog にないため**未確認**）。`/model ` の後に Tab を押すと、`set-current-as-default` をモデルとして一覧せず、サブコマンドとして表示します（v2.33.0。出典: [公式 Changelog v2.33](https://kiro.dev/changelog/cli/2-33/)。公式 Changelog にも V2／V3 の記載がなく、適用範囲は**未確認**）。
>
> 変遷: v2.6.0 で自動永続化（`set-current-as-default` 不要）→ v2.12.3 で sticky default 化 → **v2.14.1 でセッション限定へ回帰**。出典: [公式 Changelog v2.14](https://kiro.dev/changelog/cli/2-14/)（`#patch-2-14-1`）。公式 [In-session settings](https://kiro.dev/docs/cli/chat/settings/#persistence)（Page updated: December 8, 2026）も、`/model` の選択は現在のセッションにのみ適用されると説明しています。

**特徴**:
- Tab 補完（API から取得した利用可能モデル）
- ゴーストテキストヒント（マッチするモデル名を表示）
- ファジーマッチング
- 大文字小文字を区別しないマッチング

**v3.14.0 の変更**: モデルのフォールバックがモデルの一覧にもうないとき、`/model` が警告します。編集のページまたはフォールバックの選択を開いた直後に押したキーが、捨てられず、そのページに届きます（公式 Changelog [v3.14](https://kiro.dev/changelog/cli/3-14/) の Fixes）。

### `/agent`

エージェントの管理と切替。

```bash
> /agent list                         # 全エージェント一覧
> /agent create my-agent              # AI 支援で新規作成
> /agent create my-agent -D "説明" -m code-analysis   # 説明と MCP サーバー指定
> /agent create my-agent --manual     # エディタモードで作成
> /agent edit                         # 現在のエージェント編集
> /agent edit my-agent                # 名前指定で編集
> /agent schema                       # エージェント設定スキーマ表示
> /agent set-default my-agent         # デフォルトエージェント設定
> /agent swap code-reviewer           # 実行時にエージェント切替
```

**サブコマンド**: `list` / `create` / `edit` / `generate`（create のエイリアス） / `schema` / `set-default` / `swap`

> **エージェント保存場所**:
> - グローバル: `~/.kiro/agents/`
> - ワークスペース: `.kiro/agents/`
>
> **編集中の安全性**: 一時ファイルで編集 → 検証 → 失敗時に再編集を促す。元のファイルは失敗時に上書きされない。

**v3.14.0 の変更**: `~/.kiro/agents/` の下に置いたスキルが、`/agent` と `/agent swap` にエージェントとして出なくなりました（公式 Changelog [v3.14](https://kiro.dev/changelog/cli/3-14/) の Fixes）。

### `/spawn`

> **V2 TUI で追加**: このコマンドは V2 TUI モード（v2.0.0+ デフォルト）で追加されました。macOS・Windows（PowerShell）・Linux で動作します。Legacy UI（`--classic`）では利用できません。

メインの会話と並行してタスクを実行する新しいエージェントセッションを起動。

```bash
> /spawn Analyze the test coverage in src/utils
> /spawn --name test-analysis Review all failing tests
```

**特徴**:
- メイン会話をブロックせずに並列実行
- `Ctrl+G` でクルーモニターを開いて状態を監視
- タスク説明は **必須**

→ Subagents との違い: subagents はタスクグラフ内で agent が委任、`/spawn` はユーザー駆動で長時間セッションを起動

詳細: [02. Subagents](../01_features/02_Subagents.md)

### `/chat`

チャットセッションの管理（保存/読込/切替）。Kiro CLI は会話の各ターンで自動保存。

```bash
> /chat new                          # 新規会話開始
> /chat new how do I set up React    # 初期プロンプト付き
> /chat resume                       # セッションピッカーで再開
> /chat save /path/to/session.json   # 現在のセッションを保存（V2: JSON）
> /chat save /myproject/codereview.zip     # V3: zip アーカイブ
> /chat save -f /myproject/codereview.zip  # V3: 既存のアーカイブを上書き（--force も可）
> /chat load /path/to/session.json   # セッション読込
> /chat save-via-script ./save.sh    # カスタムスクリプト保存
> /chat load-via-script ./load.sh    # カスタムスクリプト読込
```

**カスタムセッションストレージ**: バージョン管理、クラウド、データベース等、任意の場所に保存可能。

**V3 と V2 の違い（`save`・`load`）**: `save` は V3 では zip アーカイブを、CLI 2.x では JSON を書きます。V3 では `--force` またはその短縮形 `-f` で、その場所の既存のアーカイブを上書きできます。引用符で囲んだパスの中の `-f` の形のトークン（例: `"a -f b".zip`）は、フラグではなくパスの一部として扱われます。`load` は V3 では zip アーカイブを読み、CLI 2.x は JSON ファイルを受け付けて、省略した `.json` 拡張子を補います（公式 Slash commands、Page updated: December 8, 2026。これらの記述に導入版は書かれていない）。

詳細: [04. MultiSession](../01_features/04_MultiSession.md)

### `/session-id`

> **V2 TUI で追加**: このコマンドは V2 TUI モード（v2.0.0+ デフォルト）で追加されました。macOS・Windows（PowerShell）・Linux で動作します。Legacy UI（`--classic`）では利用できません。

現在のチャットセッション ID を表示。

```bash
> /session-id
```

→ `kiro-cli chat --resume-id <ID>` で正確に再開可能。

### `/save` / `/load`

> **⚠️ deprecated（v2.4.1）**: 実機では `⚠ The /save command is deprecated. Use /chat save instead.` / `⚠ The /load command is deprecated. Use /chat load instead.` と警告が表示されます。`/chat save` / `/chat load` を使用してください。

### `/editor`

デフォルトエディタを開いて長文プロンプトを作成。

```bash
> /editor
```

`$EDITOR`（既定: vi）を起動。マルチラインメッセージ作成に有用。

### `/reply`

直前のアシスタント応答を引用してエディタで返信を作成。

```bash
> /reply
```

### `/checkpoint`

ワークスペースのチェックポイント管理（ファイル変更追跡と復元）。

```bash
> /checkpoint init                    # 新規チェックポイント作成
> /checkpoint list                    # 一覧
> /checkpoint restore                 # 対話的ピッカーで復元
> /checkpoint restore 2               # 特定チェックポイント復元
> /checkpoint restore 2 --hard        # 完全一致モード（新ファイルも削除）
> /checkpoint expand 1                # 詳細表示
> /checkpoint diff 1 2                # チェックポイント間差分
> /checkpoint clean                   # データクリーンアップ
```

**仕組み**:
- シャドウ bare git リポジトリでファイル変更を追跡
- 会話ターンごとにチェックポイント作成
- ツール使用ごとにサブチェックポイント
- 復元時に会話履歴も巻き戻し
- git リポジトリでは自動有効（エフェメラルモード）

> **実験的機能**: `kiro-cli settings chat.enableCheckpoint true` で有効化

### `/plan`

複雑なアイデアを実装計画に分解する Plan Agent に切替。

```bash
> /plan
> /plan Build a REST API for user management
```

`Shift+Tab` で前のエージェントに戻る。

詳細: [03. PlanAgent](../01_features/03_PlanAgent.md)

### `/guide`

> **V2 TUI で追加**: このコマンドは V2 TUI モード（v2.0.0+ デフォルト）で追加されました。macOS・Windows（PowerShell）・Linux で動作します。Legacy UI（`--classic`）では利用できません。

ドキュメントベースのヘルプとオンボーディング向け Guide Agent に切替。

```bash
> /guide
```

> **注**: `/guide` は **TUI のみ**。classic では `/help` を使用。

詳細: [20. GuideAgent](../01_features/20_GuideAgent.md)

### `/knowledge`

ナレッジベース管理（ファイル/ディレクトリへのセマンティック検索）。

```bash
> /knowledge show
> /knowledge add --name my-docs --path ./docs
> /knowledge add --name src --path ./src --include "*.ts" --exclude "*.test.ts"
> /knowledge add --name api --path ./api --index-type Best
> /knowledge search "authentication flow"
> /knowledge remove ./docs
> /knowledge update ./docs            # 単一エントリを再インデックス
> /knowledge update                   # 全ナレッジベースを一括再インデックス（v2.6.0+）
> /knowledge clear
> /knowledge cancel
```

**サブコマンド**: `show` / `add` / `search` / `remove`（`rm` 別名） / `update` / `clear` / `cancel` / `fix`

**add オプション**: `--name, -n`（必須）/ `--path, -p`（必須） / `--include` / `--exclude` / `--index-type`（Fast/Best）

> **v2.6.0+**: `update` を引数なしで実行すると、全ナレッジベースを一括で再インデックスします。

> **実機追加確認（v2.4.1）**: `fix` サブコマンド — エージェントファイルパス変更後のナレッジベースディレクトリ名を修正

> **実験的機能（V1・V2）**: `kiro-cli settings chat.enableKnowledge true` で有効化。公式 Slash commands（Page updated: December 8, 2026）の Note によると、**V3 では knowledge が既定で有効**で、無効にするには `chat.enableKnowledge false` を設定します。

> **Classic・V2 の Knowledge 検索の修正**: v2.29.0 で、全ナレッジベースにわたる検索結果が 1 つの結果セットにまとまり、ページネーションを共有し、指定した上限とファイル種別が検索全体に適用されるようになりました。v2.30.0 で、小さなナレッジベースの chunk が黙って失われる問題が修正されました（公式 Changelog [v2.29](https://kiro.dev/changelog/cli/2-29/)・[v2.30](https://kiro.dev/changelog/cli/2-30/)。公式 Knowledge Management ページにこれらの動作の記載は確認できず、**未確認**）。→ [48. v2.29 新機能](../01_features/48_v229NewFeatures.md)・[49. v2.30 新機能](../01_features/49_v230NewFeatures.md)

### `/compact`

会話を要約してコンテキスト空間を解放。

```bash
> /compact
> /compact Keep the migration decisions and remaining validation steps   # [V3] 要約に残す内容を指示（v3.6.0+）
```

**[V3] 指示つきの `/compact`（v3.6.0+）**: V3 のセッションで `/compact` の後に最大 4,000 文字の指示を付けると、その 1 回の手動の圧縮の要約に使われます。指示は、そのコマンドが求めた要約にだけ適用されます。自動の圧縮と、指示なしの次の `/compact` は標準の要約を使います。V2 のセッションは `/compact` の後のテキストを無視し、標準の圧縮を実行します（公式 [Compaction](https://kiro.dev/docs/compaction/)（Page updated: December 8, 2026）と公式 Changelog v3.6.0）。

**手動の `/compact` と Hook（v3.9.0+）**: 手動の `/compact` で動くコマンドの Hook（`PreCompact`・`PostCompact`）は、設定した `timeout` を使います。`PreCompact`・`PostCompact` の `matcher` は compaction の理由を選び、`/compact` は `manual` です（公式 Compaction、公式 [Hook types](https://kiro.dev/docs/hooks/types/#pre-compaction)、Page updated: December 8, 2026。→ [22. Hooks](../01_features/22_Hooks.md)）。

→ 詳細: [10. Conversation Compaction](../01_features/10_ConversationCompaction.md)

### `/paste`

クリップボードから画像を会話に貼り付け（PNG/JPEG 等）。

```bash
> /paste
```

### `/tools`

ツールと権限を表示・管理。

```bash
> /tools                              # 全ツール、トークン数、権限
> /tools schema                       # 入力スキーマ
> /tools trust write                  # セッション中信頼
> /tools untrust write                # リクエストごと確認に戻す
> /tools trust-all                    # 全ツール信頼（ターミナル UI では確認の警告あり）
> /tools reset                        # 全権限デフォルトリセット
```

**出力カラム**:
- `~Tokens` — 各ツールスキーマの推定トークン数（1000+ は `k`）
- `Permission` — 現在の権限状態（Trusted / Ask / Allowed）
- `Total` — オリジン別トークン合計

> **`/tools trust-all` の確認（公式 [Permissions](https://kiro.dev/docs/permissions/)）**: ターミナル UI では `--trust-all-tools` と `/tools trust-all` のどちらも、アクセスを許可する前に確認の警告を表示し、リスクを了承しないと進めません。v2.24.0 で V3 にもセッション全体の自動承認として `/tools trust-all` が追加されました（→ [43. v2.24 新機能](../01_features/43_v224NewFeatures.md)）。

詳細: [17. Granular Tool Trust](../01_features/17_GranularToolTrust.md)

### `/prompts`

プロンプトの表示・取得（再利用可能なテンプレート）。

```bash
> /prompts list                       # 全プロンプト一覧
> /prompts details code-review        # 詳細情報
> /prompts get code-review [arg]      # 取得
> /code-review [arg]                  # V3: プロンプト名をスラッシュコマンドとして直接呼び出す
> @code-review [arg]                  # V3 以外のハーネス: @ プレフィックス
> /prompts create my-prompt           # 新規作成
> /prompts edit my-prompt             # 編集
> /prompts remove my-prompt           # 削除
```

**サブコマンド**: `list` / `details` / `get` / `create` / `edit` / `remove`

V3 では、ワークスペース・グローバル・MCP のプロンプトが、引数のヒントつきのスラッシュコマンドとしても出ます。`/` を入力して保存済みのプロンプトと MCP のプロンプトを探し、`/<prompt-name> [arguments]` で呼び出します。ほかの CLI のハーネスは、引き続き `@<prompt-name> [arguments]` に対応しています（公式 [Slash commands](https://kiro.dev/docs/reference/slash-commands/#prompts)、Page updated: December 8, 2026）。

詳細: [24. File References](../01_features/24_FileReferences.md)（解決順序を参照）

### `/hooks`

コンテキストフックを表示。

```bash
> /hooks
```

→ 詳細: [22. Hooks](../01_features/22_Hooks.md)（v1.29.6+ で追加）

### `/usage`

請求とクレジット情報を表示。

```bash
> /usage
```

> **v2.11.0+**: プリペイドの「Additional credits」パックを表示（旧 post-paid 超過分に代替）。使用上限（cap）が無いユーザーではプログレスバーを非表示。
>
> **v3.1.0+**: 現在のセッションがここまでに使ったクレジットも表示します。非対話の実行では、1 行の要約ではなく使用量の内訳全体を表示します（公式 Slash commands の `/usage`）。

→ 詳細: [06. Usage Command](../01_features/06_UsageCommand.md)

### `/mcp`

MCP サーバーとレジストリ状態を表示・管理。

```bash
> /mcp                                # デフォルト: サーバー一覧表示
> /mcp list                           # 全 MCP サーバー一覧
> /mcp add                            # レジストリからサーバー追加（管理者設定時のみ）
> /mcp remove                         # 有効なサーバーを削除（管理者設定時のみ）
> /mcp auth                           # OAuth 再認証を強制（v2.11.0+）
> /mcp cancel-auth                    # 保留中の認証フローを中止（v2.11.0+）
> /mcp logout                         # 保存済み OAuth 資格情報を削除（v2.11.0+）
```

**サブコマンド**（実機検証済み）:
- `list` — 全 MCP サーバー一覧（レジストリ設定時はレジストリサーバー、それ以外はローカル設定サーバー）
- `add` — レジストリからサーバー追加（管理者がレジストリ設定済みの場合のみ利用可能）
- `remove` — 有効なサーバーを削除（管理者がレジストリ設定済みの場合のみ利用可能）
- `auth` — リモート MCP サーバーの OAuth 再認証を強制（トークン失効・無効時）（**v2.11.0+**）
- `cancel-auth` — ブラウザ確認待ちで停止した認証フローを中止（**v2.11.0+**）
- `logout` — 保存済み OAuth 資格情報を削除（**v2.11.0+**）

> **MCP パネルのショートカット（v2.11.0+）**: ステータスビューで `^A`＝認証強制、`^X`＝認証中止、`^R`＝資格情報削除。
> **MCP ガバナンス**: 組織管理者が無効化している場合、メッセージが表示される（IAM Identity Center および API key ユーザーに適用）。
> **公式**: [`/mcp auth`（スラッシュコマンドリファレンス）](https://kiro.dev/docs/reference/slash-commands/#mcp-auth)

**組織のサインイン（v3.5.0+）**: `kiro-cli mcp idp setup` で組織のサインインを設定すると、V3 のセッションの MCP パネルの先頭に `org sign-in` の行が出ます。行にはプロバイダー名が表示され、サインイン後はかっこ内にアカウントが表示されます。サインイン前は `not signed in`・`session expired`・`signing in` のいずれかです。行を選んでいる間、サインアウトまたは期限切れのときは `Enter to sign in` が加わります。`Enter` でサインインし（Kiro がサインインの URL を表示してクリップボードにコピーする）、`^R` でサインアウトします（サインインの途中ではキャンセル）。サインアウトすると、それを使ったすべてのサーバーが再接続してもう一度サインインを求めます。`oauth.mode` が `enterprise` または `auto` のサーバーは、サーバーの状態の文言（`via <provider>`・`Needs organization sign-in`・`Organization sign-in expired`・`Not granted by your organization`・`Does not accept organization sign-in`・`Organization sign-in failed` など）で、組織のサインインをどう使っているかを示します。設定しただけでは何も接続されず、`enterprise` または `auto` のサーバーは、ここでサインインするまで切断されたままです（公式 Slash commands の `/mcp` の節、Page updated: December 8, 2026。設定の手順は [CLI コマンド `mcp idp`](03_cli-commands.md)、→ [32. MCP OAuth 管理](../01_features/32_MCPOAuthManagement.md)）。

**v3.14.0 の変更**: `/mcp` のサインインが、サーバーが接続した後またはサインインが終わった後に、「Starting OAuth」を画面に残さなくなりました。Microsoft Entra ID の背後の MCP サーバーは、`oauthScopes` だけでサインインできます（公式 Changelog [v3.14](https://kiro.dev/changelog/cli/3-14/) の Fixes）。

### `/theme`

> **V2 TUI で追加**: このコマンドは V2 TUI モード（v2.0.0+ デフォルト）で追加されました。macOS・Windows（PowerShell）・Linux で動作します。Legacy UI（`--classic`）では利用できません。

プロンプトと応答テキストのテーマカラーを上書き。

```bash
> /theme
> /theme auto     # v3.7.1+: テーマを直接適用（auto・dark・light）
> /theme dark
> /theme light
```

v3.7.1 で、`/theme` がオートコンプリートに出るようになり、`/theme auto`・`/theme dark`・`/theme light` がそのテーマを直接適用するようになりました（公式 Changelog v3.7.1、Patches 節）。公式 Slash commands の `/theme` の節（Page updated: December 8, 2026）に、この引数の記載はありません。

**v3.12.0 の変更**: `/theme` で、フルターミナル UI の Default または Classic の見た目を選び、カラーパレットと組み合わせられます。自分の色と見た目の選択のためのテーマファイルを作ること、有効なテーマや外観の設定を Kiro に頼んで変えることもできます（公式 Changelog [v3.12](https://kiro.dev/changelog/cli/3-12/)。公式 [Terminal UI テーマ](https://kiro.dev/docs/cli/terminal-ui/themes/)）。`/theme` の引数と上の `auto`・`dark`・`light` の関係、Default と Classic の選び方は、公式 Changelog に書かれておらず、本サイトでは未確認です。→ [18. Terminal UI](../01_features/18_TerminalUI.md)

**v3.14.0 の変更**: 12 月に `/theme` で `christmas` テーマを選ぶと、赤と緑の見た目になります（公式 Changelog [v3.14](https://kiro.dev/changelog/cli/3-14/)。公式 [Terminal UI テーマ](https://kiro.dev/docs/cli/terminal-ui/themes/#use-the-seasonal-christmas-theme)）。12 月以外の挙動は公式 Changelog に書かれておらず、本サイトでは未確認です。

### `/copy`

> **V2 TUI で追加**: このコマンドは V2 TUI モード（v2.0.0+ デフォルト）で追加されました。macOS・Windows（PowerShell）・Linux で動作します。Legacy UI（`--classic`）では利用できません。

直前のアシスタント応答をクリップボードにコピー。

```bash
> /copy          # 最新の回答
> /copy 2        # 2 番目に新しい回答（v3.3.0+。`/copy` と `/copy 1` は同じ）
> /copy last 3   # 直近 3 件のメッセージ（古い順。プロンプトは **You:**、回答は **Kiro:** のラベル。v3.3.0+）
```

3.3.0 以降、`/copy N` は N 番目に新しい回答、`/copy last N` は直近 N 件のメッセージ（プロンプトも回答も）をコピーします。ツール呼び出しをはさんだ 1 つの回答は 1 件と数えます。会話の全体は `/transcript` を使います（公式 [`/copy`](https://kiro.dev/docs/reference/slash-commands/#copy)、Page updated: December 8, 2026。→ [56](../01_features/56_v33NewFeatures.md)）。

まずシステムのクリップボードのツールを使います。macOS と Linux では、OSC 52 のエスケープシーケンスに切り替えて、SSH 越しや端末マルチプレクサ（tmux、Zellij）でもコピーできます。この切り替えでは、100,000 バイトを超えるテキストはコピーしません（公式 Slash commands）。

### `/title`

> **追加バージョン**: v2.6.0。ターミナルタイトル機能が有効な場合に利用可能。

ターミナルウィンドウタイトルを設定・クリア・表示（v2.6.0+）。タイトルは `kiro: <text>` の形式で表示される。

```bash
> /title                              # 現在のタイトルを表示
> /title weekly standup notes         # カスタムタイトルを設定（sticky）
> /title --clear                      # カスタムタイトルをクリア
```

**特徴**:
- タイトルを設定していないときは、セッションのタイトルを表示し、セッションにタイトルがないときはワークスペースのフォルダ名を表示する。V3 のセッションは、Kiro CLI 2.33 以降はセッションのタイトルを表示する（2.33 より前はワークスペースのフォルダ名）（公式 Slash commands）
- 手動設定したタイトルは sticky（`--clear` まで保持）
- 60 文字で truncate。OSC 0 エスケープシーケンスを使用（無視する端末あり）。tmux は `set-titles on` が必要
- **有効化**: `/settings display` → Terminal title、または `kiro-cli settings chat.terminalTitle true`（v2.7.0+。無効時は `/title` が有効化方法を案内）。v3.12.0 以降は既定でオンで、ウィンドウとタブのタイトルがセッション名を示す。端末自身のタイトルを保つには、`/settings` の Appearance の Terminal title をオフにする（公式 Changelog [v3.12](https://kiro.dev/changelog/cli/3-12/)）

> **注**: v2.6.0 時点ではターミナルタイトルは `/settings display` でトグルする機能のみで CLI 設定としては提供されていませんでしたが、**v2.7.0 で `chat.terminalTitle` 設定が追加**されました（boolean、既定 `false`。実機 kiro-cli 2.10.0 の `kiro-cli settings list --all` で確認）。→ [01_settings.md](01_settings.md)、[29. v2.7 新コマンド](../01_features/29_v27NewCommands.md)

### `/transcript`

> **V2 TUI で追加**: このコマンドは V2 TUI モード（v2.0.0+ デフォルト）で追加されました。macOS・Windows（PowerShell）・Linux で動作します。Legacy UI（`--classic`）では利用できません。

会話のトランスクリプトをページャで開く、またはファイルへエクスポート（`save` は v2.6.0+）。

```bash
> /transcript                         # ページャで開く
> /transcript --plain                 # プレーンテキストでレンダリング
> /transcript --json                  # JSON でレンダリング
> /transcript save conversation.md    # ファイルへエクスポート（既定: Markdown）
> /transcript save conversation.txt --plain   # プレーンテキストでエクスポート
> /transcript save conversation.json --json   # JSON でエクスポート
```

`$PAGER`（既定: `less`、Windows: `notepad`）で開く。`q` で終了。`Ctrl+T` でも起動可能。v2.6.0以降はページャを最下部で開き、最新メッセージを先頭表示。

**サブコマンド**:
- `save` — 会話を Markdown（既定）/ プレーンテキスト / JSON でファイルにエクスポート（v2.6.0+）

**フォーマットフラグ**: `--plain`（プレーンテキスト）/ `--json`（JSON）。形式はファイル拡張子ではなくフラグで決定。

→ 詳細: [28. v26NewCommands](../01_features/28_v26NewCommands.md)

### `/code`

コードインテリジェンスの設定とフィードバック管理。

```bash
> /code init                          # LSP 初期化
> /code init -f                       # 強制再初期化
> /code overview                      # ワークスペース全体把握
> /code overview --silent             # 簡潔出力
> /code status                        # ワークスペース・LSP 状態
> /code logs                          # 直近20件のERRORログ
> /code logs -l INFO                  # INFO レベル以上
> /code logs -n 50                    # 直近50件
> /code logs -p ./lsp-logs.json       # JSON ファイルに出力
```

**サブコマンド**: `init` / `overview` / `status` / `logs` / `summary`

> **実機追加確認（v2.4.1）**: `summary` — エージェント分析による包括的なコードベースドキュメント生成

詳細: [01. LSP](../01_features/01_LSP.md)

### `/experiment`

実験的機能の有効/無効を切替。

```bash
> /experiment
```

### `/tangent`

> ⚠️ **V2 / classic、実験的機能の解説です。** v2.16.0でV3に別仕様の`/tangent`（名前付き・ネスト可能な側枝会話）が追加されました。V3版は次節（本節直後）を参照してください。公式ドキュメントも「the earlier experimental tangent mode behaves differently」と両者を明確に区別しています（出典: [Tangent（公式v3）](https://kiro.dev/docs/cli/chat/tangent/)）。

会話チェックポイントを作成して脇道のトピックを探求。

```bash
> /tangent                            # tangent モード切替（入る/出る）
> /tangent tail                       # tangent を抜けつつ最後の会話エントリを保持
> /tangent forget                     # 直近 N 件の会話エントリを履歴から削除
```

`Ctrl+T` でも切替可能（有効化時）。

**サブコマンド**（実機検証済み）:
- `tail` — tangent モードを終了し、最後の会話エントリ（質問 + 応答）を保持
- `forget` — 直近 N 件の会話エントリを履歴から削除（公式 [experimental Tangent mode](https://kiro.dev/docs/cli/experimental/tangent-mode/) には `tail` のみ記載があり、`forget` の記載はありません。実機検証済みの本サイト独自記述です）

**制限**（公式 [experimental Tangent mode](https://kiro.dev/docs/cli/experimental/tangent-mode/) より）: ネストされたtangentは非対応（1階層のみ）。実験的機能のため将来変更・削除の可能性あり。

#### `/tangent`（V3限定。安定版コマンド数には含めない）

> **V3限定機能**（`kiro-cli --v3`）。名前付き・ネスト可能な側枝会話。v2.16.0で追加。既存のV2 classic版`/tangent`（前節）とはコマンド名は同じですが、動作が異なる別機能です。詳細は [35. v2.16 Tangent（V3側枝会話）](../01_features/35_v216Tangent.md) を参照。

```bash
> /tangent                            # ルートでは新規side-conversationへ分岐（自動命名 tangent-N）
> /tangent <name>                     # 名前付きside-conversationへ分岐・切替
> /tangent ls                         # 会話木全体を表示するビジュアルピッカーを開く
> /tangent root                       # どの深さからでも直接メイン会話へ戻る
> /tangent merge                      # tangent の要約を親セッションへ取り込む（v2.27.1+）
> /tangent merge root                 # メイン会話へ取り込む
> /tangent merge <name>               # 名前を指定したセッションへ取り込む
```

`/tangent merge [dest]` は、宛先（指定なしは親、`root`、名前）のセッションへ**短い要約**を送ります。元の tangent は残り、セッションは新規に作られません。公式 [Slash commands](https://kiro.dev/docs/reference/slash-commands/#tangent)（Page updated: December 8, 2026）と公式 [Tangent](https://kiro.dev/docs/cli/chat/tangent/#merging-a-tangent-back)（Page updated: November 3, 2026。「Merge never creates a session」）に記載があります（→ [35. v2.16 Tangent](../01_features/35_v216Tangent.md)）。

**V2 classic版との違い**:

| 項目 | V2 / classic（前節） | V3 |
|------|---------------------|-----|
| 命名 | 不可（単一チェックポイント） | 可能（名前付き） |
| ネスト | 不可（1階層のみ） | 可能 |
| 切替方法 | トグル（`/tangent`・`Ctrl+T`） | ビジュアルピッカー（`/tangent ls`） |
| 状態表示 | なし | フッターに `↯ name` チップ |

**出典**: [Tangent（公式v3）](https://kiro.dev/docs/cli/chat/tangent/)、[公式Changelog v2.16](https://kiro.dev/changelog/cli/2-16/)

### `/todos`

> **出典**: 実機 kiro-cli 2.4.1（2026-05-24 検証）、公式 [Slash commands の `/todos`](https://kiro.dev/docs/reference/slash-commands/#todos)（Page updated: December 8, 2026）

To-do リストの表示・管理・再開。

> ⚠ **公式の記述に食い違いがあります。** 公式 Slash commands の `/todos` の節は、説明を「View, manage, and resume to-do lists」とし、コマンド例として `/todo`（表示）・`/todo add "Fix authentication bug"`・`/todo complete 1` を挙げています。一方、下の実機 2.4.1 の検証では `/todos` のサブコマンドは `clear-finished`・`resume`・`view`・`delete` で、項目の追加と完了はスラッシュコマンドではなく AI ツール経由でした。公式の例（`/todo add`・`/todo complete`）が現行の V2 で動くかは、実機 2.35.1 で確認しておらず**未確認**です。

```bash
> /todos clear-finished               # 完了済みリストを削除
> /todos resume                       # 選択したリストを再開
> /todos view                         # リストを表示
> /todos delete                       # リストを削除
```

**サブコマンド**（実機検証済み）:
- `clear-finished` — 完了済み to-do リストを削除
- `resume` — 選択した to-do リストを再開
- `view` — to-do リストを表示
- `delete` — to-do リストを削除

> **注**: to-do リストへの項目追加（`add`）や完了マーク（`complete`）は、スラッシュコマンドではなく **AI ツール（`todo_list`）** 経由で行われます。エージェントがタスク管理時に自動的に使用します。
>
> ⚠️ **V3 では `todo_list` ツールが提供されません（v2.27.0）**。V3 では `chat.enableTodoList` も効果を持ちません。V2 の挙動は公式 changelog に変更の記載がないため、本節の内容（実機 2.4.1 検証）を維持しています。→ [46. v2.27 新機能](../01_features/46_v227NewFeatures.md)

### `/issue`

新しい GitHub issue または機能リクエストを作成。

```bash
> /issue
```

### `/logdump`

ログを zip にしてサポート調査用に作成。

```bash
> /logdump                            # チャットログのみ
> /logdump --mcp                      # MCP サーバーログ含む
```

**出力**: `q-logs-YYYY-MM-DDTHH-MM-SSZ.zip` を現在のディレクトリに作成。

### `/settings`

> **V2 TUI で追加**: このコマンドは v2.4.0 で追加されました。TUI モード（デフォルト）で利用可能です。Legacy UI（`--classic`）では利用できません。

テーマ、キーバインド、ターミナル入力、表示設定をインタラクティブに変更（v2.4.0+）。

```bash
> /settings                           # メインメニュー
> /settings theme                     # テーマ色
> /settings keybindings               # キーボードショートカット
> /settings terminal                  # マルチライン入力
> /settings display                   # 表示オプション
> /settings output-details            # ツール呼び出しの詳細度（v3.2.1+）
> /settings features                  # アカウントで使える機能の切替
> /settings history                   # プロンプト履歴のスコープ（v2.5.0+）
```

**サブコマンド**:
- `theme` — プロンプトと応答色を live preview でカスタマイズ
- `keybindings` — 設定可能なキーボードショートカットを表示（読み取り専用）
- `terminal` — `Shift+Enter`/`Option+Enter` のマルチライン入力（VS Code、Alacritty、Zed、Apple Terminal 等を自動設定）
- `display` — アニメーション、ASCII アート、アイコン表示、ステータスラインの項目（日付・時刻・現在の使用率・残りのクレジット。既定は非表示）、V3 の **Output style** の行、Terminal title（端末タイトル、v2.6.0+）、**Preserve scrollback（v2.20.0+）**を切替。フルのターミナル UI では **Screen reader** でスクリーンリーダー対応を `auto`・`on`・`off` から選ぶ。**Show thinking（推論のリアルタイム表示、v2.5.0+）**は Kiro CLI 3.2.1 より前はここにあった（3.2.1 以降は `output-details`）（公式 Slash commands）
- `output-details` — **（v3.2.1+）** ツール呼び出しの詳細度を選ぶ。`collapsed`・`lean`・`default`・`full` のプリセットを選ぶか、ツールの引数・推論・サブエージェントの詳細・thinking の表示・出力フィルター・切り詰めを 1 つずつ設定する。`/settings verbosity` も同じメニューを開く（公式 [Output details](https://kiro.dev/docs/cli/chat/settings/#settings-output-details)）。3.2.1 より前は、thinking の表示（`Show thinking`）は `display` にあった
- `features` — アカウントで使える機能を有効にする。宣言的な Workflows を有効にすると `chat.enableWorkflows` に書き込まれ、反映には Kiro CLI の再起動が必要
- `history` — プロンプト履歴のスコープを `session`（既定）/ `global` で切替（v2.5.0+、設定キー `chat.historyMode`）

> `terminal` サブコマンドはターミナル設定ファイル変更前に `.bak` を作成。
> アニメーション/ASCII/アイコンとステータスラインの変更は即時反映。history は次回セッションから反映。Show thinking は、3.2.1 より前は次回セッションから反映。tmux で `Shift+Enter` を使うには `tmux.conf` に `set -s extended-keys on` が必要（公式 Slash commands、Page updated: December 8, 2026）。
>
> **`/settings` のメニュー（v3.3.0〜v3.6.0 で追加）**: `/settings` を開くと、**Compaction**（`compaction.autoCompactionThreshold`、v3.3.0+）と **Notifications**（通知のオン・オフ、**Method** の `auto`・`bell`・`OSC 9`、**Sound**。v3.6 以降。`chat.enableNotifications`・`chat.notificationMethod`・`chat.notificationSound` に書き込む）の項目があります（公式 [In-session settings](https://kiro.dev/docs/cli/chat/settings/)、Page updated: December 8, 2026。`/settings notifications` というサブコマンドは公式に記載がありません）。

> **v2.7.0 での進化**:
> - 全サブコマンド（theme/keybindings/terminal/display/history）で**統一された overlay frame、footer hints、ESC で戻るナビゲーション**を採用
> - `theme Custom` が**ステップ式ウィザード**化。ライブプレビューが実会話レンダリングに整合
> - `terminal` → `interrupt behaviour` で Queue Steering の起動時既定モード（`steer`/`queue`）を変更可能

→ 詳細: [21. v24NewCommands](../01_features/21_v24NewCommands.md)、[27. Thinking Display](../01_features/27_ThinkingDisplay.md)、[29. v27NewCommands](../01_features/29_v27NewCommands.md)

### `/effort`

> **V2 TUI で追加**: このコマンドは v2.4.0 で追加されました。TUI モード（デフォルト）で利用可能です。Legacy UI（`--classic`）では利用できません。

セッションのモデル推論エフォートレベルを設定（v2.4.0+）。

> ⚠️ **現行仕様（v2.23.0+）**: `/model` が推論設定の主なインターフェースです。V2 で引数なしの `/effort` を実行すると非推奨の警告を表示し、`/model` の Effort 設定を開きます（v2.24.1 で V3 も同じ挙動）。`/effort <level>` は V2・V3 とも引き続き使えます。`/effort <level>` は現在のセッションだけを変え、`/model` で選んだレベルは自動的に保存されます（公式 [Slash commands](https://kiro.dev/docs/reference/slash-commands/)・[Reasoning effort](https://kiro.dev/docs/models/effort/)）。→ [42. v2.23 新機能](../01_features/42_v223NewFeatures.md)

```bash
> /effort                             # /model の Effort 設定を開く（v2.23.0+。V3 は v2.24.1+）
> /effort high                        # 高
> /effort max                         # 最大
> /effort set-current-as-default      # 現在の effort を「現行モデルの既定」として保存（v2.14.1+）
```

**レベル**: `low` / `medium` / `high` / `xhigh` / `max`

利用可能レベルはアクティブモデルに依存。高いレベルほどトークン消費は増えますが、複雑なタスクへの応答は徹底的になります。

> **起動時指定（v2.6.0+）**: `kiro-cli chat --effort <level>` でセッション起動時に初期 effort レベルを指定できます。
>
> **セッション限定（v2.14.1+）**: `/effort <level>` で選んだレベルは**現在のセッションにのみ適用**されます。既定として保存するには **`/effort set-current-as-default`**（v2.14.1 で追加）を実行します。保存先はモデル単位の `chat.modelDefaults` です。v2.23.0 以降、`/model` のピッカーで選んだ effort はそのモデルに対して自動的に保存されます。
>
> 変遷: v2.6.0 で自動永続化 → v2.12.3 で sticky default 化 → **v2.14.1 でセッション限定へ回帰**。出典: [公式 Changelog v2.14](https://kiro.dev/changelog/cli/2-14/)（`#patch-2-14-1`）、公式 [Reasoning effort](https://kiro.dev/docs/models/effort/)（Page updated: November 11, 2026）。

**永続的なデフォルト設定**（モデル系列で構造が異なります）:
```json
{
  "chat.modelDefaults": {
    "claude-sonnet-4.6": { "output_config": { "effort": "high" } },
    "claude-opus-4.7": { "output_config": { "effort": "max" } },
    "gpt-5.6-sol": { "reasoning": { "effort": "max" } },
    "gpt-5.6-terra": { "reasoning": { "effort": "low" } }
  }
}
```

出典: [公式 Effort ドキュメント（Persistent defaults）](https://kiro.dev/docs/models/effort/#persistent-defaults-cli)

Claude のモデルは `output_config.effort`、GPT-5.6 のモデルは `reasoning.effort` を使います。

**優先順位**: セッションでの指定（`/model` の Effort、`/effort <level>`、`--effort`。V3 では `/clear` はこの値を保ち、`/chat new` は下の保存済みの既定から始める）> ワークスペースの既定（`.kiro/settings/cli.json` の `chat.modelDefaults`）> ユーザーの既定（`~/.kiro/settings/cli.json` の `chat.modelDefaults`）> モデルの組み込みの既定（公式 [Reasoning effort の Precedence](https://kiro.dev/docs/models/effort/#precedence)、Page updated: November 11, 2026）

→ 詳細: [21. v24NewCommands](../01_features/21_v24NewCommands.md)

### `/rewind`

> **V2 TUI で追加**: このコマンドは v2.4.0 で追加されました。TUI モード（デフォルト）で利用可能です。Legacy UI（`--classic`）では利用できません。

会話を過去のターンで分岐し別のパスを探求（v2.4.0+）。

```bash
> /rewind                             # 対話的ターンピッカー
> /rewind 4                           # インデックス指定
```

**特徴**:
- 元のセッションは保持される（破壊的書換ではない）
- `/chat load` または `/chat resume` で元に戻れる
- 各ターンのプロンプトプレビューとコンテキスト使用率を表示
- **v2.7.0**: ターンピッカーが各ターンの**ツール呼び出し詳細**、**ファイル変更**、**実行コマンド**、**コンテキスト使用量**を併記表示し、分岐ポイントを特定しやすく（Enriched preview）
- **v3.10.0**: compaction が要約したターンにも戻れるようになった（公式 [Changelog v3.10](https://kiro.dev/changelog/cli/3-10/) の Fixes。公式 Slash commands の `/rewind` には記載がない）

→ 詳細: [21. v24NewCommands](../01_features/21_v24NewCommands.md)、[29. v27NewCommands](../01_features/29_v27NewCommands.md)

### `/goal`

> **V2 TUI で追加**: このコマンドは v2.7.0 で追加されました。TUI モード（デフォルト）で利用可能です。

受入基準を満たすまで自己検証を繰り返す goal 駆動の自律ループを起動（v2.7.0+）。

```bash
> /goal refactor the auth module to use JWT tokens and ensure all tests pass
> /goal --max 10 migrate the entire test suite from Jest to Vitest
> /goal clear                         # アクティブな goal をキャンセル
```

**動作**:
- Plans → Implements → Verifies → 失敗時 corrections → 完了 のサイクル
- 既定で**最大5反復**（`--max <number>` で上限変更）
- 受入基準は goal 文から推論されるため、「all tests pass」「no TypeScript errors」など**完了条件を明示**するのが効果的

**サブコマンド**:
- `clear` — アクティブな goal ループをキャンセル（ファイル変更は VCS で巻き戻し）

**オプション**:
- `--max <number>` — 最大反復数（既定: 5）

**ループ中の方向修正**:
- **Queue Steering（Ctrl+S）** で goal をキャンセルせずに mid-loop で指示を追加可能

→ 詳細: [29. v27NewCommands](../01_features/29_v27NewCommands.md)、[公式 /goal](https://kiro.dev/docs/cli/chat/goal/)

### `/changelog`

最近のリリースノートを CLI 内でインライン表示。

```bash
> /changelog
```

### `/feedback`

> **V2 TUI で追加**: このコマンドは V2 TUI モード（v2.0.0+ デフォルト）で追加されました。macOS・Windows（PowerShell）・Linux で動作します。Legacy UI（`--classic`）では利用できません。

> **出典**: introspect 組み込みドキュメント（2026-04-08 検証）。公式ページ（kiro.dev/docs/cli/、2026-05-19）には記載なし。

フィードバック送信、機能リクエスト、Issue 報告。

```bash
> /feedback
```

### `/stats`

> **V2 TUI で追加**: このコマンドは V2 TUI モード（v2.0.0+ デフォルト）で追加されました。macOS・Windows（PowerShell）・Linux で動作します。Legacy UI（`--classic`）では利用できません。

> **出典**: introspect 組み込みドキュメント（2026-05-05 検証）。公式ページ（kiro.dev/docs/cli/、2026-05-19）には記載なし。

リクエスト ID とタイミング情報を表示（デバッグ用）。

```bash
> /stats
```

### `/voice`

> ⚠️ **出典に関する注記**: `/voice` は公式 [Slash commands リファレンス](https://kiro.dev/docs/reference/slash-commands/)（Page updated: December 8, 2026）に**見出しがありません**。本サイトは一次情報として公式 [Voice mode ページ](https://kiro.dev/docs/cli/voice/)（Page updated: 2026-08-14。現在の HTML には Page updated の表示がありません）と CLI 内蔵 changelog v2.18.0 を採用しています。

オンデバイス音声認識（Whisper）によるプロンプトの音声入力を開始（**v2.18.0+**）。

```bash
> /voice                # 録音開始（Enter または無音で確定）
> /voice --continuous    # ハンズフリーの連続対話モード
```

キーボードショートカット `Ctrl+O` または `Space` の長押しでも起動可能。

→ 詳細: [37. Voice Mode](../01_features/37_VoiceMode.md)

---

### `/fullscreen`

> **出典**: [Slash commands](https://kiro.dev/docs/reference/slash-commands/)、[Fullscreen mode](https://kiro.dev/docs/cli/fullscreen/)（v2.22.0+）

現在の対話セッションを inline 表示と fullscreen 表示の間で切り替え（v2.22.0+）。

```bash
> /fullscreen                         # fullscreen に入る / inline に戻る
```

fullscreen は会話専用のターミナル画面（alternate screen）で、マウス・タッチパッド・キーボードでスクロールできます。もう一度 `/fullscreen` を実行すると inline に戻ります。**V2 と V3 の両方で、TUI と Lite で使えます。非対話セッションでは使えません。**

- モード切替のキーボードショートカットはありません
- 切り替えても会話はリセットされず、新しいセッションも始まりません
- 今後の対話 TUI セッションを fullscreen で始めるには、`/settings` → **Display** → **Full Screen** → **Start fullscreen** を on にします（設定キー `chat.startFullscreen`。公式 Settings リファレンス（Page updated: December 8, 2026）に掲載済み。既定 `false`、グローバルのみ）。**3.6 以降は、`/fullscreen` でモードを切り替えるたびに、この設定が保存されます**。保存できないときは、変更が現在のセッションだけに効くという警告が出ます（公式 [Fullscreen mode](https://kiro.dev/docs/cli/fullscreen/)（Page updated: December 8, 2026））
- **Scroll speed**（v2.25.0+）でマウスホイール 1 回あたり 1・2・3 行を選べます（既定 2、実機 2.27.1 の設定キー `chat.fullscreenWheelRows`。公式 Settings リファレンス未掲載）
- **Copy on select**（v2.28.0+）を off にすると、fullscreen モードがテキスト選択を取り込まなくなり、コピーを端末や tmux に任せられます（実機 2.33.0 の設定キー `chat.fullscreenCopyOnSelect`、既定 `true`。公式 Settings リファレンス・公式 Fullscreen mode 未掲載）
- **Mouse**（v3.10.0+）を `off` にすると（設定キー `chat.mouseCapture`、既定 `on`）、新しいセッションでは Kiro のどの画面でもマウスを取らず、クリック・ドラッグ・マウスホイールを端末または tmux が扱います。fullscreen で Kiro がマウスを持つときは、ダブルクリックでポインタの下の単語・ファイルパス・URL を、トリプルクリックで行全体をコピーします。環境変数 `KIRO_MOUSE_CAPTURE` を `on` または `off` にしている間は環境変数が優先し、**Mouse** 行は読み取り専用になります。tmux の中では、fullscreen の通知が、端末でテキストを選ぶ方法を示します（公式 [Fullscreen mode](https://kiro.dev/docs/cli/fullscreen/#mouse-selection)・公式 [Settings](https://kiro.dev/docs/reference/settings/)、Page updated: December 8, 2026。公式 Changelog v3.10）。Copy on select と Mouse の関係は**公式に記載がありません**

→ 詳細: [41. v2.22 新機能](../01_features/41_v222NewFeatures.md)

### `/review`

> **導入版: v3.8.1**（公式 Slash commands の記載「needs Kiro CLI 3.8.1 or later」、公式 [Changelog v3.8.1](https://kiro.dev/changelog/cli/3-8-1/)）。**Preview**。公式 Slash commands は、`/review` を V2 と V3 のどちらで使えるかを明記していません（本ページの「V3 のコマンド 11 件」には数えていません）。

pull request を開く前に、ブランチの変更を Kiro にレビューさせます（公式 [Slash commands](https://kiro.dev/docs/reference/slash-commands/#review)、Page updated: December 8, 2026）。

```bash
> /review              # 変更をレビューする、または前回のレビューを開き直す
> /review new main     # ベースブランチを指定して新しいレビューを始める
```

**サブコマンド**: `new [base branch]` — 前回のレビューを開き直さず、新しいレビューを始める。

- Kiro reviewer は Preview で、Kiro CLI 3.8.1 以降が要り、有料の Kiro プランだけで使える。まだ使えない利用者もいる
- 使う前に、`/settings` の Features で **Kiro reviewer (Preview)** をオンにし（Kiro CLI 3.9.0 より前の名前は **Kiro Review (Preview)**）、Kiro CLI を再起動してから、git リポジトリで `/review` を実行する
- `/review` は、まず送る内容（リポジトリ、ベースブランチと比べたブランチ、含めるファイル）を示す。`S` で送ると、重大度と対象の行が付いた指摘が一覧になる
- ローカルのセッションの既定のエージェントで動き、クラウドセッション・プランモード・カスタムエージェントでは使えない
- v3.10.0 以降、`/review` の間は、リポジトリの git の設定が指定するファイル監視のプログラムとコミット署名の確認を Kiro が実行しない（公式 [Changelog v3.10](https://kiro.dev/changelog/cli/3-10/) の Improvements）

制限、提供範囲、指摘の扱い方は公式 [Introducing Kiro reviewer (Preview) in Kiro CLI](https://kiro.dev/changelog/cli/introducing-kiro-reviewer-preview-cli/) にあります。実機 3.10.0 の `kiro-cli settings list --all` には `chat.enableCodeReview`（説明「Kiro reviewer and /review on the KAS engine where the rollout reaches; off by default, set true to turn it on; takes effect the next time Kiro starts」）がありますが、このキーと画面の **Kiro reviewer (Preview)** の対応は公式に記載がなく**未確認**です（→ [設定リファレンス](01_settings.md)）。→ [58. v3.8.1〜v3.10 新機能](../01_features/58_v310NewFeatures.md)

以下の 11 コマンドは **V3 のみ**です。出典は、特に記載がない限り、公式 Slash commands の各節（Page updated: December 8, 2026）です。導入版は、公式 Changelog、または本サイトの changelog で確認できたものだけを書いています。

### `/autonomous`

> **V3 のみ（ローカルセッション）**。導入版: **v2.31.0**（公式 Changelog v2.31「Run local tasks in autonomous mode」）。

ローカルの V3 セッションで autonomous モードを管理します。引数なしで実行すると **on**／**off** を選べます。on にすると、shell コマンドごとの承認なしで、Kiro がタスクを進めます。Kiro はまず Default エージェントに切り替え、ローカルのコマンドサンドボックスを有効にします。サンドボックスの保護を確認できないときは、autonomous モードを始めません。off にすると autonomous モードが終わり、サンドボックスは有効のままです。Workflows は autonomous モードでは動きません（3.2.0 以降は、Workflow を頼むとその旨を知らせます）。

```bash
> /autonomous            # on/off のピッカー
> /autonomous on
> /autonomous off
```

保護の規則と回復の挙動は公式 [Local command sandbox](https://kiro.dev/docs/sandbox/) を参照。→ [50. v2.31 新機能](../01_features/50_v231NewFeatures.md)

**v3.14.0 の変更**: `/autonomous on` が、セッションの再開でエージェントの切り替えが中断されたとき、通知を出して止まります（公式 Changelog [v3.14](https://kiro.dev/changelog/cli/3-14/) の Fixes）。

### `/config`

> **V3 のみ（ローカル・クラウドのセッション）**。導入版: **v2.21.0**（公式 Changelog v2.21「Configuration panel (V3)」）。

現在の V3 セッションで設定されている agents・MCP サーバー・Powers・Steering・Skills・Hooks を確認します。

```bash
> /config            # 設定の一覧
> /config skills     # カテゴリを直接開く
```

ローカルとクラウドのどちらの V3 セッションでも使えます。出所の情報があるとき、パネルは設定がローカルかクラウドかを示します（公式 [Configuration scopes](https://kiro.dev/docs/configuration/)）。→ [40. v2.21 新機能](../01_features/40_v221NewFeatures.md)

**v3.14.0 の変更**: 説明が折り返されるとき、ページのすべての行を、スクロールして表示できます（公式 Changelog [v3.14](https://kiro.dev/changelog/cli/3-14/) の Fixes）。

### `/diagram`

> **V3 のみ**。導入版: **v3.2.0**（公式 Slash commands の記載「Kiro CLI 3.2.0 or later」）。

端末に収まらない幅の最新の Mermaid 図を、専用の画面で開きます。

```bash
> /diagram
```

図は全幅で描かれます。矢印キーまたはマウスホイールで動かし、`Tab` で古い図へ進み、`Esc` または `q` でチャットに戻ります。`Ctrl+]` も同じ動作で、キーは `chat.keybindings.viewDiagram` で変更できます。最新の応答にそのような図がないときは、通知が出ます（インラインでの描画は公式 [Mermaid diagrams](https://kiro.dev/docs/cli/terminal-ui/#mermaid-diagrams)）。→ [56. v3.1〜v3.3 新機能](../01_features/56_v33NewFeatures.md)

### `/permissions`

> **V3 のみ（対話型セッション。クラウドセッションでは使えない）**。導入版: コマンド自体の導入版は**公式 Changelog（1.20〜3.7）に記載がありません**。公式 Changelog の最初の言及は v2.36 で、**Policies** ページ（**approve for me**）は Kiro CLI 2.36 以降です（公式 Slash commands の記載）。

ワークスペースで、権限ルールが決めない操作を Kiro がどう扱うかを選びます。**Policies** ページで、**ask for approval** と **approve for me** のどちらかを選びます。

```bash
> /permissions                                   # 権限のメニュー
> /permissions policies                          # Policies ページ
> /permissions policies ask-for-approval         # ルールが決めない操作は毎回確認
> /permissions policies approve-for-me           # 定型の操作は Kiro が承認、危険な操作はブロック、迷うときは確認
```

**サブコマンド**:
- `policies` — **Policies** ページを開く。現在の選択に `[active]` が付く
- `policies ask-for-approval` — ワークスペースの権限ファイルから `approve-for-me` のプリセットを外し、ルールが決めない操作を毎回確認する
- `policies approve-for-me` — ワークスペースの権限ファイル（`~/.kiro/workspace-roots/<hash>/permissions.yaml`）に `approve-for-me` のポリシープリセットを加える。選択はそのリポジトリに残る

**注意**: **approve for me** は、Approve for me が使えるセッションでだけ選べます。使えないときは **Policies** ページがその旨を示し、Kiro は確認を続けます。自分の deny・ask・allow の各ルールが先に判断し、Approve for me はどのルールも決めない操作だけを扱います（公式 [Approve for me](https://kiro.dev/docs/permissions/)）。→ [54. v2.35〜v2.37 新機能](../01_features/54_v237NewFeatures.md)

### `/powers`

> **V3 のみ（`install`・`uninstall` はローカルの V3 セッション）**。導入版: 一覧は **v2.20.1**（本サイトの changelog）、`install`・`uninstall` は **v2.25.0**（公式 Changelog v2.25）。

Powers の一覧表示、インストール、アンインストール。

```bash
> /powers                                # インストール済みの一覧
> /powers install <name|path>            # カタログ名またはローカルパスから
> /powers uninstall <name>
```

プロンプトで `/` を入力すると、インストール済みの Powers が組み込みコマンドと並んで出ます。インタラクティブとチャットなしのインストール手順は公式 [Install powers](https://kiro.dev/docs/powers/installation/) を参照。→ [39. v2.20 新機能](../01_features/39_v220NewFeatures.md)・[44. v2.25 新機能](../01_features/44_v225NewFeatures.md)

### `/recap`

> **V3 のみ**。導入版: **v3.6.0**（公式 Slash commands の記載「Kiro CLI 3.6 or later」、公式 Changelog v3.6.0）。

会話のここまでの短い recap（要約）を表示します。

```bash
> /recap
```

`/settings` の **Features** で **Session recap** を on にすると、3.6 以降は、端末のフォーカスが 3 分失われたあとに自動の recap が生成されます（`chat.enableSessionRecap`。→ [設定リファレンス](01_settings.md)）。`/recap` はこの設定に関係なく使えます。→ [57. v3.4〜v3.8 新機能](../01_features/57_v34NewFeatures.md)

### `/sandbox`

> **V3 のみ（ローカルセッション。クラウドセッションでは使えない）**。導入版: **v2.31.0**（公式 Slash commands の記載「Kiro CLI 2.31 and later」）。

ローカルのコマンドサンドボックスを管理します。

```bash
> /sandbox                    # サンドボックスの設定
> /sandbox network            # ネットワークモードを選ぶ
> /sandbox on                 # グローバル設定で有効化
> /sandbox off                # グローバル設定で無効化
> /sandbox project on         # このプロジェクトの設定で有効化
> /sandbox project off        # このプロジェクトの設定に enabled:false を書く（有効なグローバルのポリシーは有効のまま）
> /sandbox setup              # Windows のみ: 1 回限りの管理者セットアップ
```

変更は `sandbox.json` に保存され、実行中のセッションに適用されます。設定・ネットワークモード・回復は公式 [Local command sandbox](https://kiro.dev/docs/sandbox/) を参照。→ [50. v2.31 新機能](../01_features/50_v231NewFeatures.md)

**v3.14.0 の変更**: 最初の `/sandbox off` の適用中に 2 回目の `/sandbox off` を入力しても、最初の適用中の状態を早く終えなくなりました。Linux で、サンドボックスがネットワークのホストの規則を適用できないとき（systemd のない WSL2 など）、「Internal error」の代わりに直し方を示します（公式 Changelog [v3.14](https://kiro.dev/changelog/cli/3-14/)。公式 [Sandbox](https://kiro.dev/docs/sandbox/#errors-and-recovery)）。

### `/sessions`

> **V3 のみ**。導入版: **v2.21.0**（公式 Changelog v2.21「Session dashboard (V3)」）。`/sessions rename` のクラウドセッション対応は **v3.5.0**。

V3 のセッションダッシュボードを開き、ローカルとクラウドのセッションを閲覧・検索・再開・整理します。

```bash
> /sessions                       # ダッシュボードを開く
> /sessions clean                 # 空のローカルセッションの整理をプレビュー
> /sessions clean --yes           # 整理を確定（完全に削除）
> /sessions rename <name>         # 現在のセッション名を変更
```

`/sessions rename <name>` は、現在のローカルセッションの名前を変えます。3.5.0 以降はクラウドセッションの名前も変えられます（それより前の版は、クラウドセッションでは未知のサブコマンドとして拒否した）。名前はこのマシンに保存され、クラウドセッションではセッションにも送られます。成功すると `Session renamed to "<name>"` と表示され、クラウドセッションが確認しないときは `Session renamed on this machine; the cloud session did not confirm the new title` と表示されます。確認は `kiro-cli chat --list-sessions` で、新しい名前が表示されます。ダッシュボードは V3 だけで使え、チャットの前に開くには `kiro-cli chat --sessions` を実行します（検索の対象、整理の安全策、エンジンの選択の挙動は公式 [Session management](https://kiro.dev/docs/cli/chat/session-management/)）。v3.8.1 以降、多くのローカルセッションが一致するときも、`/sessions` の検索が、タイトルが一致するクラウドセッションを一覧に出します（公式 [Changelog v3.8.1](https://kiro.dev/changelog/cli/3-8-1/) の Fixes）。→ [40. v2.21 新機能](../01_features/40_v221NewFeatures.md)・[36. Cloud Sessions](../01_features/36_CloudSessions.md)

### `/spec`

> **V3 のみ**。**クラウドセッションでは使えない**。導入版: **公式 Changelog（1.20〜3.7）に記載がありません**。公式 Changelog の最初の言及は v2.15.0 の `/spec new` の改善（ガイド付きの説明の手順）です。

仕様の一覧、仕様モードへの切り替え、仕様のタスクの実行、要件の分析。

```bash
> /spec                                         # 仕様の一覧と仕様モードへの切り替え
> /spec new my-feature                          # 新しい仕様を始める
> /spec run my-feature                          # 仕様のタスクを実行
> /spec view my-feature requirements            # 仕様の文書を開く
> /spec analyze_requirements my-feature         # 要件のあいまいさと欠落を分析
```

**サブコマンド**:
- `new <feature-name>` — 新しい仕様を始め、仕様モードに切り替える
- `run <feature-name>` — 仕様のタスクを実行する
- `view <feature-name> [requirements|design|tasks]` — 仕様の文書の 1 つを開く
- `analyze_requirements [feature-name]` — 仕様の要件について、あいまいさ・矛盾・受け入れ基準の欠落を分析する。機能名を省くと、`requirements.md` を持つ仕様の検索ピッカーが出る

詳細は公式 [Specs](https://kiro.dev/docs/specs/)。→ [09_v3/01. 仕様駆動開発](../09_v3/01_spec-driven-development.md)

### `/upgrade-agent`

> **V3 のみ**。導入版: **v2.14.0**（公式 Changelog v2.14「This release introduces /upgrade-agent」）。

古い形式のエージェント設定を、現在のエージェント設定の形式に移行します。

```bash
> /upgrade-agent                   # エージェントをスキャンして選択メニューを開く
> /upgrade-agent diagnostics       # アップグレード済みのエージェントと変換の警告を確認
```

**サブコマンド**: `run`（エージェントをスキャンして選択メニューを開く。既定）、`diagnostics`（アップグレード済みのエージェントと変換の警告を確認）。

**注意**:
- ワークスペースの `.kiro/agents/` とグローバルの `~/.kiro/agents/` をスキャンする。ない場合は、ワークスペースの `.amazonq/cli-agents/` とグローバルの `~/.aws/amazonq/cli-agents/` を確認する。`KIRO_AGENT_CONFIG_DIR` が設定されているときは、そのディレクトリでグローバルのスキャンを行い、ワークスペースのスキャンは省く
- 変更の前に、元のファイルを `.json.bak` にバックアップする
- シンボリックリンクの設定は、リンクを置き換えずに、リンク先を更新する
- アップグレードが必要なエージェントだけが選択メニューに出る

**ファイルパス規則（v3.10.0+）**: V2 からアップグレードしたエージェントのファイルの規則は、V2 と同じく作業ディレクトリからの相対で照合します。変数（`$TMPDIR/**` など）や `..` を含む deny がすべてのパスを覆うと、エージェントからファイルの読み取りまたは書き込みのツールが外れ、`/upgrade-agent diagnostics` に `hidden-tool` の警告が出ます。直すには、`/upgrade-agent diagnostics` で `hidden-tool` の警告があるエージェントを探し、その `deniedPaths` の変数または `..` を絶対パスに置き換えてから、`/upgrade-agent` を実行して規則を作り直します（公式 [Upgrading agent configs の File path rules](https://kiro.dev/docs/cli/v3/upgrade-agent/#file-path-rules)、Page updated: December 8, 2026）。

詳細は公式 [Upgrading agent configs](https://kiro.dev/docs/cli/v3/upgrade-agent/)。→ [34. v2.14 /upgrade-agent](../01_features/34_v214UpgradeAgent.md)

### `/workflow`

> **V3 のみ**。導入版: Workflows は **v2.26.0**（公式 Changelog v2.26 が `/workflow run` に最初に言及）。コマンド自体の導入版は、公式 Changelog にそれ以上の記載がありません。

Workflow の履歴を開く、または宣言的な Workflow の実行を開始・管理します。Workflows がアカウントで使え、`/settings features` で有効にしている必要があります（設定を変えたら Kiro CLI を再起動する）。

```bash
> /workflow                                                # 履歴を開き、実行を選ぶ
> /workflow run                                            # ピッカーでレシピを開始
> /workflow run investigate --brief "Trace timeout configuration" --report_path /path/to/report.md
> /workflow status <workflowId>
> /workflow pause <workflowId>
> /workflow resume <workflowId>
> /workflow cancel <workflowId>
> /workflow retry <workflowId> [nodeId]
```

| サブコマンド | 用途 |
|---|---|
| `run [recipe] [inputs]` | 同梱・同期・ユーザー・プロジェクトのレシピを選ぶ、または開始する |
| `new <description>` | 目的の説明から、再利用できる Workflow のレシピを作る |
| `list` | 既知の Workflow の実行を一覧する |
| `status <workflowId>` | 既知の実行の現在の状態を表示する |
| `pause <workflowId>` | 次のノードの境界で、協調的な一時停止を要求する |
| `resume <workflowId>` | 一時停止した実行を続ける。3.2.0 以降、反復の上限で止まったループは、通知を表示し、モニターの「もう 1 回反復する」「ループを完了にする」の選択へ案内する |
| `cancel <workflowId>` | 実行をすぐに止める（ファイルの変更は残る） |
| `retry <workflowId> [nodeId]` | 失敗または中断した作業をやり直す |

レシピの入力は `--key=value`、`--key value`、または対話形式で渡せます。完了した実行は retry できず、レシピをもう一度開始して新しい実行を作ります。Workflow モニターでは、`p` で一時停止、状態により `r` で再開または retry、`s` で一時停止中のステップへ応答、`Ctrl+X` で停止します（公式 [Run and manage workflows](https://kiro.dev/docs/workflows/manage/)）。→ [45. v2.26 新機能](../01_features/45_v226NewFeatures.md)

---

## Skill ベースのスラッシュコマンド

**出典**: [Skill-based slash commands](https://kiro.dev/docs/reference/slash-commands/#skill-based-slash-commands)

`.kiro/skills/` および `~/.kiro/skills/` に定義された Skill は **自動的にスラッシュコマンドとして利用可能** になります。

```bash
# pr-review Skill を起動
> /pr-review

# cdk-deploy Skill を起動
> /cdk-deploy
```

利用可能なコマンドは、配置されている Skill に依存します。

→ 詳細: [07. Skills](../01_features/07_Skills.md)

---

## キーボードショートカット

**出典**: [Keyboard shortcuts](https://kiro.dev/docs/reference/slash-commands/#keyboard-shortcuts)

インタラクティブモードでは以下のキーが使用可能：

| キー | 動作 |
|-----|------|
| `Ctrl+C` | 現在の入力をキャンセル / セッション終了。テキストを選択しているときは、プロンプトを消したり返答を止めたりせず、選択したテキストをコピーする（v3.14.0+。公式 Changelog v3.14）※3 |
| `Ctrl+D` | セッション終了 |
| `Ctrl+D` / `Ctrl+U` | モニター内の subagents 間ナビゲーション |
| `Ctrl+B` | 実行中のシェルコマンドをバックグラウンドへ移す（v3.9.0+、V3。プロンプトが空のとき。サブエージェントは移さない）※2 |
| `Ctrl+G` | subagent 実行モニターを開く（v3.9.0+ の V3 で、シェルのジョブだけが動いているときは Jobs monitor）※2 |
| `Ctrl+J` | 改行挿入（tmux 含む全ターミナル） |
| `Ctrl+O` | 折り畳まれたシェル出力を展開 |
| `Ctrl+Q` | チャットで 2 回押すと kmux を開く（v3.12.0+。公式 Changelog v3.12）。kmux の中では、`Ctrl+Q` の次に `e`（または最も左のペインで `Left`）でサイドバーへ、`Right` でペインへ、`s` でセッションの検索（v3.14.0+。公式 Changelog v3.14）※3 |
| `Ctrl+R` | リバースインクリメンタル履歴検索 |
| `Ctrl+S` | コマンドとコンテキストファイルのファジー検索（Tab で複数選択） / **Queue Steering の steer/queue モード切替（v2.7.0+）** ※ |
| `Ctrl+T` | tangent モード切替（有効時） |
| `Ctrl+]` | 端末に収まらない最新の幅広い Mermaid 図を専用の画面で開く（v3.2.0+。キーは `chat.keybindings.viewDiagram` で変更） |
| `Ctrl+\` | `!` コマンドのライブターミナルカードとチャットの間でキーボードを移す（v3.10.0+、macOS・Linux の fullscreen）※2 |
| `Alt+Enter` | 改行挿入（Terminal.app、Ghostty） |
| `Alt+O` | 最新の MCP App のビューをブラウザで開く（v3.11.1+。対話型の V3 セッションで、ビューを持つ MCP ツールのツールカードにビューの行があるとき。公式 Changelog v3.11.1）※3 |
| `Alt+Backspace` | 直前の単語削除 |
| `Shift+Enter` | 改行挿入（iTerm2、Ghostty、Kitty、Warp、Zed） |
| `Shift+Tab` | プランモードに入る |
| `Up`/`Down` | コマンド履歴ナビゲーション（v2.5.0+ 既定でセッション単位。`/settings history` で global に切替可） |
| `Tab` | 承認オプション展開 / ファイル参照自動補完 |
| `Esc` | パネルを閉じる、エージェント実行キャンセル、プロンプトキューをクリア |

> ※ **Ctrl+S の機能について、公式のページどうしの記述が一致しません**（`Ctrl+S` を表で「ファジー検索」とする公式 Slash commands と、steer/queue の切り替えとする公式 Queue steering・`/goal` の記述）。
> - 公式 [Slash commands](https://kiro.dev/docs/reference/slash-commands/)（Page updated: December 8, 2026）の Keyboard shortcuts は、`Ctrl+S` を「Fuzzy search commands and context files, use tab to select multiple items」と記載しています。
> - 公式 [Queue steering](https://kiro.dev/docs/cli/chat/queue-steering/)（Page updated: August 4, 2026）は、「Press **Ctrl+S** to switch between steer and queue modes」と記載し、起動時の既定は `/settings` → `terminal` → `interrupt behaviour` で選ぶと書いています。公式 [`/goal`](https://kiro.dev/docs/cli/chat/goal/)（Page updated: August 4, 2026）と、公式 Slash commands の `/goal` の節も、queue steering（Ctrl+S）でループを止めずに指示を出せると記載しています。
> - キー設定 `chat.keybindings.toggleInterruptBehavior` は、公式ドキュメント 307 ページのどこにも記載がありません。実機 3.10.0 の `kiro-cli settings list --all` には存在し、説明は「Key binding to toggle follow-up delivery mode (string, default: ctrl+s)」です（実機 3.10.0 で確認）。
> - 本サイトは、v2.7.0 の Queue Steering の切り替えを CLI 内蔵 changelog で確認しているため、両方の機能を併記しています。実機 3.10.0 での `Ctrl+S` の実際の挙動は**未確認**です。
>
> ※2 **`Ctrl+B`・`Ctrl+G`・`Ctrl+\` は公式 Slash commands の表と公式 Terminal UI で記述が違います**。`Ctrl+B` と `Ctrl+\` は、公式 [Terminal UI](https://kiro.dev/docs/cli/terminal-ui/#background-jobs)（Page updated: December 8, 2026）のショートカットの表にあり、公式 Slash commands の Keyboard shortcuts にはありません。`Ctrl+G` を、公式 Slash commands の Keyboard shortcuts は「Open subagent execution monitor」とだけ書き（同じページの `/spawn` の節は「crew monitor」と書く）、公式 Terminal UI は「Open crew monitor, or the Jobs monitor while only shell jobs run」と書いています。本表は両方を併記しています。補遺の `chat.keybindings.moveToBackground`（→ [設定リファレンス](01_settings.md)）と `Ctrl+B` の対応は、公式に記載がないため書いていません。
> ※3 **`Ctrl+Q`（2 回と、kmux の中の `e`・`Left`・`Right`・`s`）・`Alt+O`・選択中の `Ctrl+C` は、公式 Changelog（v3.14.0・v3.12.0・v3.11.1）だけが出典です**。公式 Slash commands の Keyboard shortcuts の表（Page updated: December 8, 2026）にはなく、v3.11.0〜v3.14.0 の反映では公式 Slash commands・Terminal UI を再取得していないため、表との整合は未確認です。

---

## 関連リンク

### リファレンス（本ディレクトリ）

- [01. Settings](01_settings.md)
- [03. CLI Commands](03_cli-commands.md)
- [04. Built-in Tools](04_built-in-tools.md)

### 機能文書

- [03. PlanAgent](../01_features/03_PlanAgent.md) — `/plan`
- [06. Usage Command](../01_features/06_UsageCommand.md) — `/usage`
- [10. Conversation Compaction](../01_features/10_ConversationCompaction.md) — `/compact`
- [14. HelpAgent](../01_features/14_HelpAgent.md) — `/help`
- [17. Granular Tool Trust](../01_features/17_GranularToolTrust.md) — `/tools`
- [18. Terminal UI](../01_features/18_TerminalUI.md) — TUI で動作する全スラッシュコマンドの体験
- [20. GuideAgent](../01_features/20_GuideAgent.md) — `/guide`
- [21. v24NewCommands](../01_features/21_v24NewCommands.md) — `/rewind`、`/effort`、`/settings`
- [22. Hooks](../01_features/22_Hooks.md) — `/hooks`
- [25. Auto Complete](../01_features/25_AutoComplete.md) — `/theme` とテーマ切替（Auto Complete のテーマ設定との連携）
- [37. Voice Mode](../01_features/37_VoiceMode.md) — `/voice`
- [41. v2.22 新機能](../01_features/41_v222NewFeatures.md) 🆕 — `/fullscreen`
- [42. v2.23 新機能](../01_features/42_v223NewFeatures.md) 🆕 — `/model` の推論設定、`/effort` のレガシー化

### 公式情報源

- [Slash commands - Kiro CLI Documentation](https://kiro.dev/docs/reference/slash-commands/)（Page updated: December 8, 2026。照合した範囲は冒頭の出典のとおり）
- [Fullscreen mode](https://kiro.dev/docs/cli/fullscreen/)

---

**Page updated**: 2026-12-30（v3.11.0〜v3.14.0 対応: コマンド数は 54 のまま変更なし。`/theme`（`christmas` テーマ）・`/model`・`/mcp`・`/config`・`/sandbox`・`/autonomous`・`/agent` に v3.14.0 の変更を追記し、キーボードショートカットの `Ctrl+C`（選択中のコピー）と `Ctrl+Q`（kmux の中の操作）を追記。公式 Slash commands は再取得していない）
**2026-12-22 の更新**: v3.11.0〜v3.13.0 対応: コマンド数は 54 のまま変更なし。`/theme` に v3.12.0 のテーマの変更、`/title` に v3.12.0 の既定の変更を追記し、キーボードショートカットに `Ctrl+Q`（2 回、kmux）と `Alt+O`（MCP App のビュー）を追加。`/kmux` は公式 Slash commands の節を確認していないため数に含めず、注記に記載。公式 Slash commands は再取得していない）
**前回更新**: 2026-12-10（v3.8.1〜v3.10.0 対応: コマンド数を 53 → 54 に更新し、`/review`（v3.8.1）の節を追加。全節とキーボードショートカットを公式 Slash commands（Page updated: December 8, 2026）と照合し、`/model` のモデルフォールバック、`/clear`（会話履歴を消す）、`/copy` の OSC 52 の条件、`/title` の既定のタイトル、`/settings display` の項目、`/effort` の永続的な既定の例と優先順位（公式 Reasoning effort、Page updated: November 11, 2026）の記述を現行の公式に合わせて訂正、`/prompts` に V3 の直接呼び出し、`/model` に v3.9.0 のピッカー、`/upgrade-agent` に v3.10.0 のファイルパス規則、`/compact` に v3.9.0 の Hook、`/rewind` に v3.10.0、`/fullscreen` に v3.10.0 の Mouse、`/sessions` に v3.8.1、`/usage` に v3.1.0 の表示を追記。キーボードショートカットに `Ctrl+B`・`Ctrl+\` を追加し、`Ctrl+G` の公式どうしの記述の差を注記）
**前々回更新**: 2026-12-01（v3.4.0〜v3.8.0 対応: コマンド数を 42 → 53 に更新。公式 Slash commands（公式更新日 2026-11-24）に節があり本サイトになかった V3 のコマンド 11 件（`/autonomous`・`/config`・`/diagram`・`/permissions`・`/powers`・`/recap`・`/sandbox`・`/sessions`・`/spec`・`/upgrade-agent`・`/workflow`）の節を「V3 のみ」と導入版つきで追加し、冒頭の注記を改めた。`/compact` の指示（v3.6.0）、`/chat save` の V3 の zip、`/mcp` の組織のサインイン（v3.5.0）、`/theme` の引数（v3.7.1）、`/settings` の `output-details`・`features`・Notifications、`/fullscreen` の設定（`chat.startFullscreen` は公式に掲載済み）、Ctrl+S の公式どうしの記述の併記、`Ctrl+]` を追記）
**3 回前の更新**: 2026-11-17（v3.0.0〜v3.3.0 対応: コマンド数は 42 のまま変更なし。`/copy` に `/copy N`・`/copy last N`（v3.3.0）を追記し、V3 コマンドの注記を 3.0.0 の既定化に合わせて更新、`/diagram`（v3.2.0）の参照を追加。公式 Slash commands（公式更新日 2026-11-16）の見出し一覧と照合）
**4 回前の更新**: 2026-11-03（v2.34.1〜v2.37.1 対応: コマンド数は 42 のまま変更なし。V3 専用の `/permissions`（v2.36.0）への参照を V3 専用コマンドの注記に追加。公式 Slash commands の `/permissions` の節（公式更新日 2026-10-30）と照合。ほかの節は 2026-10-20 版との照合のまま）
**5 回前の更新**: 2026-10-25（v2.33.1・v2.34.0 対応: コマンド数は 42 のまま変更なし。`/model` に `edit`（v2.34.0）と V3 のモデルフォールバック（v2.33.0。公式 Slash commands の更新日 2026-10-24）を追記し、`/model ` の Tab 補完（v2.33.0）の出典を公式 Changelog に更新）
**6 回前の更新**: 2026-10-21（v2.28.0〜v2.33.0 対応: コマンド数は 42 のまま変更なし。`/model` に V1・V2 の `fallback` サブコマンドと公式のフォールバックの説明、`/knowledge` に V3 の既定有効と Classic・V2 の検索修正、`/fullscreen` に Copy on select、V3 の `/tangent` に `merge`（v2.27.1。公式 Slash commands・Tangent に掲載済み）を追記。V3 専用の `/autonomous`・`/sandbox`・`/memories` を除外注記に追加）
**7 回前の更新**: 2026-10-04（v2.22.0 の `/fullscreen` を追加しコマンド数を 42 に更新。v2.23.0 の `/model` の推論設定と `/effort` のレガシー化、v2.24.0 の `/tools trust-all` の確認、v2.27.0 の V3 `todo_list` 廃止、v2.27.1 の `/model fallback`（CLI 内蔵 changelog のみ）を反映。V3 専用コマンド `/sessions`・`/config`・`/workflow` の案内を冒頭注記に追加）。2026-08-29（V3 専用 `/powers`（v2.20.1）を除外注記から案内し、安定版41コマンドの SSoT を維持。`/settings display` の Preserve scrollback（v2.20.0）を反映。前回 2026-08-16: `/voice` を追加しコマンド数を41に更新）
**公式ページ最終更新**: 2026-12-08（全節とキーボードショートカットを December 8, 2026 版と照合）
