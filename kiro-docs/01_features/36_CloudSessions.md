[ホーム](../README.md) > [機能詳細ガイド](README.md) > Cloud Sessions（クラウドセッション・プレビュー）

---

# Cloud Sessions（クラウドセッション・プレビュー）

> ⚠️ **Preview 機能のため仕様変更の可能性あり**。本ページの内容は執筆時点の公式ドキュメントに基づきますが、正式リリース時に仕様が変わる可能性があります。

## 概要

Kiro CLI **v2.17.0**（2026-08-11）で、マネージドクラウドサンドボックス上で Kiro agent harness を実行する **Cloud Sessions（プレビュー）** が追加されました。IDE・CLI・Web・Mobile の全サーフェスが同一セッションにアタッチ可能で、いずれかのクライアントを切断してもエージェントはクラウド上で継続動作します。承認待ちのリクエストは、次に接続したクライアントに提示されます。

**対応バージョン**: セッションの作成・アタッチは **Kiro CLI v2.17.0 以降**が必須。「Open with Kiro CLI」操作自体は **v2.16.2 以降**で先行対応済みです。

**出典**: [Cloud sessions - Kiro CLI Documentation](https://kiro.dev/docs/cloud-sessions/)（公式ページの現在の Page updated: 2026-11-20。本ページの既存の節は Page updated 2026-08-14 の版に基づき、「非対話実行でのクラウドセッション（V3）」の節は 2026-10-20 の版に基づきます。v3.4.0・v3.5.0 の節と前提条件のリージョンの記述は 2026-11-20 の版と照合しました）、[公式Changelog v2.17](https://kiro.dev/changelog/cli/2-17/)、[公式Changelog v2.18](https://kiro.dev/changelog/cli/2-18/)

---

## 📋 目次

- [起動方法](#起動方法)
- [⚠️ 破壊的変更（v2.18.0）: 既定オプトイン化](#-破壊的変更v2180-既定オプトイン化)
- [前提条件](#前提条件)
- [制約](#制約)
- [設定の扱い](#設定の扱い)
- [Kiro Web (Preview) との関係](#kiro-web-preview-との関係)
- [姉妹サイトとの役割分担](#姉妹サイトとの役割分担)
- [v2.23.0以降の進化](#v2230以降の進化)
- [非対話実行でのクラウドセッション（V3）](#非対話実行でのクラウドセッションv3)
- [関連リンク](#関連リンク)

---

## 起動方法

```bash
# 新規 Cloud Session を作成
kiro-cli --cloud
# または
kiro-cli chat --cloud

# リポジトリを紐付けて作成
kiro-cli chat --cloud --repo <repository-url>

# セッション内でリポジトリを後から紐付け（/repo ピッカー）
/repo

# 他サーフェス（Web/Mobile/IDE 等）で開始したセッションにアタッチ
kiro-cli chat --resume-id <cloud-session-id>
```

- `--cloud`: マネージドクラウドサンドボックス上で新規セッションを作成
- `--repo`（起動時フラグ）または `/repo`（セッション内ピッカー）: リポジトリを紐付け。作成後も `/repo` で追加可能
- `--resume-id <session-id>`: ローカル／クラウド両方のセッション ID を受理する既存フラグ。クラウドセッション ID を指定した場合はクラウドサンドボックスにアタッチする（→ [04_reference/03_cli-commands.md](../04_reference/03_cli-commands.md)）
- クラウド・ローカルセッションは同一のセッションピッカー（`--resume-picker`）に共に表示される

---

## ⚠️ 破壊的変更（v2.18.0）: 既定オプトイン化

Kiro CLI **v2.18.0**（2026-08-12）で、Cloud Sessions は**既定で opt-in（無効）** に変更されました。

- 管理者が「Settings > Kiro Settings」の **Cloud Sessions (Preview)** トグル（旧称「Kiro Web (Preview)」）を明示的に有効化しない限り、組織内では利用できません
- **未設定の組織はトグルが「無効」に解決される**ため、これまでトグルを設定していなかった組織は、管理者がオプトインするまで Cloud Sessions を利用できなくなります
- CLI 内蔵 changelog は本変更を「enterprise governance controls 対応」という表現で記載していますが、**利用者への影響が大きい破壊的変更**であるため、本サイトは公式 Web サイトの表現（既定オプトイン化）を採用しています

---

## 前提条件

- 有料 Kiro サブスクリプション（**Pro 以上**）
- リポジトリを使った作業を行う場合は **GitHub または GitLab** への接続
- クラウドセッションは、Kiro プロファイルの AWS リージョンで動く。**US East（N. Virginia）（`us-east-1`）** または **Europe（Frankfurt）（`eu-central-1`）**。Frankfurt のプロファイルは Kiro CLI v3.4.0 以降が必要（公式 [Cloud sessions](https://kiro.dev/docs/cloud-sessions/)、Page updated: 2026-11-20。v2.18.0 当時の「プレビュー期間中は `us-east-1` 限定」は、現行の公式に記載がない。「プレビュー」の表記が現行ページに残るかは未確認）

---

## 制約

Cloud Sessions はプレビュー機能のため、以下が現時点でサポートされていません。

- **Supervised mode 非対応**（Autopilot / Autonomous モードのみ利用可能）
- **ブランチ選択不可**（リポジトリのブランチは固定）
- **リポジトリセットは作成時固定**（セッション作成後にリポジトリを変更することはできない。追加紐付けは `/repo` で可能）
- **セッションリネーム不可**
- **ローカルファイル操作系機能が非対応**: エディタ diff 表示、checkpoint/revert、`#File` 等のファイルピッカー

---

## 設定の扱い

Cloud Sessions では、プロジェクト設定と個人設定の適用方法が異なります。

| 設定の種類 | 保存場所 | 適用方法 |
|-----------|---------|---------|
| プロジェクト設定 | リポジトリ内 `.kiro/` | リポジトリのクローンと同時に**自動適用** |
| 個人設定 | `~/.kiro/` | **自動適用されない**。Kiro Web 設定の「Cloud configuration」から明示的に同期が必要 |

---

## Kiro Web (Preview) との関係

Cloud Sessions の管理者向け設定は、IAM Identity Center を利用する組織向けに旧称 **「Kiro Web (Preview)」** として提供されていた設定の後継です。v2.17.0 のリリース時点で、既存に有効化済みの組織は継続して有効なまま、新規組織はオプトインが必要という扱いになっています（v2.18.0 でこのオプトイン要件が全組織に既定で適用されるよう変更 → [破壊的変更](#-破壊的変更v2180-既定オプトイン化)）。

---

## 姉妹サイトとの役割分担

Cloud Sessions がアタッチする実行環境そのもの（Web UI・Mobile UI の詳細な操作方法）は、姉妹サイトである **[猫でもわかるKiro Web アップデート情報](https://github.com/kamogashira-sys/kiro-web-docs)** の対象です。本サイト（Kiro CLI）では、CLI からの Cloud Sessions の起動・アタッチ・操作方法を解説します。

> **IDE・CLI・Web は別製品**です。Cloud Sessions は全サーフェスから同一セッションにアタッチできますが、各サーフェスでの UI・操作性の詳細はそれぞれの姉妹サイトを参照してください。

---

## v2.23.0以降の進化

| 版 | 変更 |
|----|------|
| v2.23.0（2026-09-21） | [V3] リポジトリを接続する前にクラウドセッションを開始できる。準備ができたら `/repo` で紐付ける。ソースプロバイダーが未接続の場合は接続画面が開き、リポジトリは任意と表示される |
| v2.24.1（2026-09-24） | Windows でも macOS・Linux と同じく、`kiro-cli --cloud` と `--repo` が `chat` サブコマンドなしで動作する |
| v2.26.1（2026-09-30） | ターミナル UI で `--resume-id` がローカルのセッションに一致しない場合、代わりの会話を始めない。クラウドセッションが有効なら、完全なセッション ID がローカルに見つからないときにクラウドのセッションストアを確認する |
| v2.27.0（2026-10-01） | [V3] `--resume` が、現在のローカル／クラウドの起動場所に一致する最新のセッションを選ぶ |
| v2.31.0（2026-10-13） | [V3] クラウドセッションで、コードインテリジェンスの表示と `/code` パネルがクラウドのワークスペースを反映する。V3 のクラウド設定と Kiro サービスへのリクエストが、応答が止まったときに固まらず 15 秒で停止する |
| v2.32.0（2026-10-15） | [V3] 非対話実行が `--cloud` と `--repo` に対応する。プレーンテキスト出力がクラウドセッション ID を出力し、後でそのセッションを再開または削除できる。非対話の `--resume-id` にクラウドセッションを指定すると、空のローカルセッションを開始せず、そのセッションを再開する（→ [下記](#非対話実行でのクラウドセッションv3)） |
| v2.33.0（2026-10-20） | [V3] 応答が返らないリクエストの後もクラウド設定の同期が続く。クラウドセッションの `/code` がサンドボックスのワークスペースルートと `lsp.json` のパスを表示する。クラウド設定が空のとき、同期カードが表示されない（出典: [公式 Changelog v2.33](https://kiro.dev/changelog/cli/2-33/)） |

公式 [Cloud sessions](https://kiro.dev/docs/cloud-sessions/) は、起動時のチェックリストに `✓ 12 repositories found, /repo to select (optional)` のような行が表示される例を示しています。

```bash
# リポジトリなしで開始し、後から紐付ける
kiro-cli --cloud
/repo
/repo owner/repository
```

### 非対話実行でのクラウドセッション（V3）

公式 [Cloud sessions](https://kiro.dev/docs/cloud-sessions/)（本節の記述を確認したときの Page updated は 2026-10-20、現在は 2026-11-20）と公式 [Headless mode の Cloud sessions in V3](https://kiro.dev/docs/cli/headless/#cloud-sessions-in-v3)（Page updated: 2026-10-20）は、V3 の非対話実行について次のように説明しています。

- `--cloud` を付けると、V3 の非対話タスクをクラウドセッションで実行する。`--repo` で 1 つ以上のリポジトリから始められる（複数はカンマ区切り）
- 指示は引数でもパイプ（stdin）でも渡せる。パイプで渡した指示は両方のフラグで使える
- プレーンテキスト出力はクラウドセッション ID を出力する。ID を `--resume-id` や `--delete-session` で使って、後でセッションを再開または削除できる
- 出力・エラー・終了の挙動は公式 Headless mode を参照

```bash
kiro-cli chat --v3 --no-interactive --cloud --repo owner/repository "Review the open pull request"
printf '%s\n' "Run the tests" | kiro-cli chat --v3 --no-interactive --cloud --repo owner/repository

# 出力されたセッション ID で再開または削除する
kiro-cli chat --v3 --no-interactive --resume-id <SESSION_ID> "Continue the task"
kiro-cli chat --delete-session <SESSION_ID>
```

詳細は [51. v2.32 新機能](51_v232NewFeatures.md)、終了コードは [15. Exit Codes](15_ExitCodes.md) を参照してください。

> v2.25.0 の `/powers install`・`/powers uninstall` はローカルマシンを変更するため、クラウドセッションでは使えません（→ [44. v2.25 新機能](44_v225NewFeatures.md)）。

詳細は [42. v2.23 新機能](42_v223NewFeatures.md) を参照してください。

## v3.4.0・v3.5.0での進化

| 版 | 変更 |
|----|------|
| v3.4.0（2026-11-16） | Europe（Frankfurt）の Kiro プロファイルが、クラウドセッションを作成して接続できる（公式 [Cloud sessions](https://kiro.dev/docs/cloud-sessions/)、Page updated: 2026-11-20）。`--cloud --resume` は `--no-interactive` でも最新のクラウドセッションを続け、ないときは終了コード 1 で終わる。クラウドセッションが実行できないコマンド（例: `/permissions`・`/chat save`）を `/` メニュー・Tab 補完・`/help` から外す。`--no-interactive --cloud` がローカルの `mcp.json` の使われないサーバーの数を伝え、クラウドの `/knowledge add`・`/knowledge update` が、索引するパスがサンドボックスの中だと伝える |
| v3.5.0（2026-11-17） | 組織が、クラウドセッションを Amazon VPC のプライベートなリソースに接続できる。管理者が Kiro コンソールで接続を作り、Controls でプロファイルの既定にして publish する。Enterprise プランの IAM Identity Center プロファイル、`us-east-1` が対象（公式 [VPC の接続](https://kiro.dev/docs/cloud-sessions/vpc/)、Page updated: 2026-11-20。「プレビュー」は公式 [Changelog v3.5](https://kiro.dev/changelog/cli/3-5/) の本文の表現）。接続したセッションは、`kiro-cli --cloud` で入力欄の下の行と `/session-id` に接続名・VPC ID・リージョンを示し、プレーンテキストの `--no-interactive --cloud` は stderr に `[cloud] vpc <name> · <vpc-id> · <region>` を出す |

公式 Cloud sessions は、`/spec`・`/rewind`・`!command` がローカルのマシンを指し、`/upgrade-agent`・`/permissions`・`/sandbox` などがクラウドセッションで使えないと説明しています。詳細は [57. v3.4〜v3.8 新機能](57_v34NewFeatures.md) を参照してください。

---

## 関連リンク

### 関連機能（本サイト）

- [04_reference/03_cli-commands.md](../04_reference/03_cli-commands.md) — `--cloud`・`--repo`・`--resume-id` フラグの詳細
- [37. Voice Mode](37_VoiceMode.md) — 同じ v2.18.0 で追加されたリモート音声サーバー機能（クラウドデスクトップでの音声入力に利用可能）

### バージョン関連

- [Changelog v2.17.0](../02_update/01_changelog.md#v2170-cli2026-08-11) — Cloud Sessions（プレビュー）の初出
- [Changelog v2.16.2](../02_update/01_changelog.md#v2162-cli2026-08-06) — 「Open with Kiro CLI」対応（前段機能）
- [Changelog v2.18.0](../02_update/01_changelog.md#v2180-cli2026-08-12) — 既定オプトイン化（破壊的変更）

### 公式情報源

- [Cloud sessions - Kiro CLI Documentation](https://kiro.dev/docs/cloud-sessions/)（公式ページの現在の Page updated: 2026-11-20）
- [公式Changelog v2.17](https://kiro.dev/changelog/cli/2-17/)
- [公式Changelog v2.18](https://kiro.dev/changelog/cli/2-18/)

---

**Page updated**: 2026-12-01（v3.4.0・v3.5.0 の進化を追記。前提条件のリージョンの記述を現行の公式に合わせた）／ 2026-10-25（v2.33.0 の出典を公式 Changelog に更新）／ 2026-10-21（v2.31.0〜v2.33.0 のクラウドセッションの `/code`・非対話実行の `--cloud`／`--repo` を追記。2026-10-04 に v2.23.0〜v2.27.0 のリポジトリ接続前の開始・Windows のフラグ・`--resume-id`／`--resume` の挙動を追記）  
**前回更新**: 2026-08-16（本サイト初版）
