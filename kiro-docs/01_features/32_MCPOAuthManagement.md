[ホーム](../README.md) > [機能詳細ガイド](README.md) > MCP OAuth 認証管理

---

# MCP OAuth 認証管理・事前登録アプリ対応

## 概要

リモート（HTTP）MCP サーバーの **OAuth 認証**を制御・運用するための機能群です。v2.3.0 で追加された `oauth.clientId` 設定を土台に、**v2.11.0** で認証フローを操作する専用コマンド（`/mcp auth`・`/mcp cancel-auth`・`/mcp logout`）と MCP パネルのショートカットが加わり、**v2.12.0** で「事前登録済み OAuth アプリ」への接続（`clientSecret`・カスタム `redirectUri`・Dynamic Client Registration のスキップ）に対応しました。

これにより、トークン失効や認証フローの停止といったトラブル時に、セッションを再起動したり資格情報を手動削除したりせずに復旧できます。Figma のように事前登録アプリ（client secret 必須）を要求するサーバーにも接続できます。

## 認証管理コマンド（v2.11.0）

リモート MCP サーバーの OAuth 資格情報をその場で制御します。

| コマンド | 動作 |
|---------|------|
| `/mcp auth` | OAuth 再認証を強制（トークンが失効・無効になったとき） |
| `/mcp cancel-auth` | ブラウザ確認待ちで停止した認証フローを中止 |
| `/mcp logout` | 保存済みの OAuth 資格情報を削除 |

**MCP パネルのショートカット**（ステータスビュー）:

| キー | 動作 |
|------|------|
| `^A` | 認証を強制（auth） |
| `^X` | 認証を中止（cancel-auth） |
| `^R` | 資格情報を削除（logout） |

> 公式: [`/mcp auth`（スラッシュコマンドリファレンス）](https://kiro.dev/docs/reference/slash-commands/#mcp-auth)

## 事前登録アプリ向け OAuth 設定（v2.12.0）

MCP サーバーごとの OAuth 設定（`~/.kiro/settings/mcp.json` のサーバー定義内）で、事前登録済みアプリに対応する項目が拡張されました。設定キーは **camelCase** です。

| 設定キー | 説明 | 追加/対応 |
|---------|------|----------|
| `clientId` | 事前登録アプリのクライアント ID。設定すると **Dynamic Client Registration（DCR）をスキップ**し、自身のアプリとして認証 | v2.3.0（DCR スキップは v2.12.0） |
| `clientSecret` | トークンエンドポイント認証を要する confidential client 向けのクライアントシークレット | **v2.12.0** |
| `redirectUri` | カスタムコールバックパスを含む**フル URL**（例 `http://localhost:7778/oauth/callback`）。コールバックホストは安全のため **localhost に限定** | **v2.12.0** |

### 設定例（`~/.kiro/settings/mcp.json`）

```json
{
  "mcpServers": {
    "example-remote": {
      "url": "https://mcp.example.com",
      "oauth": {
        "clientId": "my-registered-app-id",
        "clientSecret": "my-client-secret",
        "redirectUri": "http://localhost:7778/oauth/callback"
      }
    }
  }
}
```

> スキーマ・キー名の正準は公式リファレンスに従ってください（本サイトは公式表記の camelCase を採用）。

## 使用例

1. リモート MCP サーバーのトークンが失効し接続に失敗する → `/mcp auth`（または MCP パネルで `^A`）で再認証。
2. ブラウザ認可待ちのまま固まった → `/mcp cancel-auth`（`^X`）で中止し、やり直す。
3. 資格情報をローテーションしたい／別アカウントに切り替えたい → `/mcp logout`（`^R`）で削除してから再認証。
4. Figma など事前登録アプリ必須のサーバー → `mcp.json` の `oauth` に `clientId` と `clientSecret` を設定（DCR は自動スキップ）。

## 注意点・制限事項

- コールバックホストは **localhost（loopback）に限定**されます（`redirectUri` のフル URL 対応時も検証されます）。
- 設定キーは **camelCase**（`clientId` / `clientSecret` / `redirectUri`）。CLI 内蔵 changelog では snake_case 表記（`client_id` 等）で説明される場合がありますが、`mcp.json` の設定キーは camelCase です。
- 認証管理コマンドとパネルショートカットは **リモート（OAuth 対応）MCP サーバー**が対象です。
- 組織管理者が MCP を無効化している場合は、ガバナンスに従いメッセージが表示されます。

## v2.29.0 以降の変更

| 版 | 変更（出典: 公式 Changelog） |
|----|---------------------------|
| v2.29.0（2026-10-09） | V2 と V3 が MCP OAuth の認可 URL を表示するようになり、SSH や tmux のセッションからも開ける（[Changelog v2.29](https://kiro.dev/changelog/cli/2-29/)） |
| v2.29.1（2026-10-10） | Classic と V2 の MCP OAuth サインインが、issuer を要求するサーバーで動作する（[Changelog v2.29 の Patches 節](https://kiro.dev/changelog/cli/2-29/#patch-2-29-1)） |
| v2.31.0（2026-10-13） | V3 の MCP ツールが、streamable HTTP のサーバーがセッションを切断した後も動作し続ける（[Changelog v2.31](https://kiro.dev/changelog/cli/2-31/)） |
| v2.32.0（2026-10-15） | MCP OAuth のリンクは、サーバーが接続すると消え、通知にサーバー名が表示される。V3 で、組織の MCP レジストリから取得した MCP サーバーが、レジストリの `oauth` と `oauthScopes` の設定を使う（[Changelog v2.32](https://kiro.dev/changelog/cli/2-32/)） |
| v2.33.1（2026-10-21） | V3 で、MCP サインインの後に固定された OAuth コールバックポートを占有したままにしない。利用できないオプションの Power の MCP サーバーがプロンプトのターンをブロックしない。V3 のレジストリから追加した MCP サーバーがカタログのパッケージバージョンで起動する。`kiro-cli mcp add --agent` が `tools` に含まれないエージェントにも付与する（[Changelog v2.33.1](https://kiro.dev/changelog/cli/2-33-1/)。→ [53. v2.34 新機能](53_v234NewFeatures.md)） |
| v2.34.0（2026-10-23） | V3 のヘッドレスモードが、対話セッションで保存された MCP サインインを再利用する。ローカルの V3 セッションで、MCP ツールがフォームやリンクで入力を求める（MCP elicitation。URL 型は OAuth の認可フローの完了にも使われる）。HTTP のリモート MCP サーバーが同一オリジンのリダイレクトだけに従う（[Changelog v2.34](https://kiro.dev/changelog/cli/2-34/)。→ [53. v2.34 新機能](53_v234NewFeatures.md)） |

公式 [MCP Registry の OAuth for remote registry servers](https://kiro.dev/docs/mcp/registry/#oauth-for-remote-registry-servers)（公式更新日 2026-10-20）は、Kiro CLI V3 が、組織のレジストリが提供するリモートサーバーの `oauth` と `oauthScopes` の設定を使うこと、一致するレジストリの上書きでローカル用にこれらの値を置き換えられること、これらのフィールドは `mcp.json` のリモートサーバーと同じ形式であることを説明しています。公式 [MCP configuration](https://kiro.dev/docs/mcp/configuration/)（公式更新日 2026-10-07）は、認可サーバーの `issuer` が RFC 8414 に従って完全に一致する必要があること（「OAuth issuer mismatch」）を説明していますが、v2.29.1 の修正との対応関係は記載がなく**未確認**です。認可 URL の表示（v2.29.0）と OAuth リンクの消去（v2.32.0）に対応する記述も、公式の MCP configuration・MCP Registry・Slash commands には確認できず、**未確認**です。詳細は [48. v2.29 新機能](48_v229NewFeatures.md)・[51. v2.32 新機能](51_v232NewFeatures.md) を参照してください。

## v3.4.0〜v3.7.1での進化

### v3.5.0（2026-11-17リリース）: 組織サインイン

V3 のセッションで、組織の ID プロバイダーでの 1 回のサインインを、組織サインインを使うよう設定した HTTP の MCP サーバーすべてで共有できます。V2 は `identityProvider` と `oauth.mode` を無視します（公式 [MCP configuration](https://kiro.dev/docs/mcp/configuration/#organization-sign-in)、Page updated: 2026-11-27）。

```bash
kiro-cli mcp idp setup --issuer <URL> --client-id <ID> [--name <NAME>] [--authorization-endpoint <URL>] [--token-endpoint <URL>] [--force]
kiro-cli mcp idp show
kiro-cli mcp idp remove
```

- `mcp.json` のトップレベルの `identityProvider`（issuer の URL とクライアント ID）と、サーバーごとの `oauth.mode`（`browser`・`enterprise`・`auto`）で設定する。`enterprise` は組織のサインインだけを使い、`identityProvider` が未設定の間は失敗する。`auto` は、サーバーが対応するときは組織のサインイン、対応しないときはブラウザのサインインを使う。既定は `browser`
- `identityProvider` は、ユーザーレベルの `~/.kiro/settings/mcp.json` からだけ読まれ、ワークスペースの `mcp.json` にある写しは無視される
- `/mcp` の **Organization sign-in** の行で 1 回サインインする。サインイン後、行は `<name> · Signed in`、各サーバーは `Connected · via <name>` と表示される
- `kiro-cli mcp add --url ... --oauth-mode <browser|enterprise|auto>` と、所有者が Kiro にクライアント ID を発行したサーバー向けの `--oauth-client-id <ID>` が使える（`oauth.mode`・`oauth.clientId` として保存される）。レジストリが管理するサーバーは、レジストリが OAuth の設定を供給するため `oauth.mode` を設定しない

詳細は [57. v3.4〜v3.8 新機能](57_v34NewFeatures.md) を参照してください。

### そのほかの OAuth の変更

| 版 | 変更（出典: 公式 Changelog [v3.4](https://kiro.dev/changelog/cli/3-4/)・[v3.5](https://kiro.dev/changelog/cli/3-5/)・[v3.6](https://kiro.dev/changelog/cli/3-6/)・[v3.7](https://kiro.dev/changelog/cli/3-7/)） |
|----|---------------------------|
| v3.4.0（2026-11-16） | エージェント設定の `oauth` 設定が保たれ、`oauth.oauthScopes`・`oauth.scopes` の入れ子のスコープと `timeoutMs` の接続タイムアウトが守られる |
| v3.5.0（2026-11-17） | コンテナ型の MCP サーバーの接続、トークン更新の 307・308 リダイレクト、コールバックのパスの検証が修正された |
| v3.6.0（2026-11-23） | リクエストの途中の追加の OAuth スコープの要求に再認可して再試行する。複数の端末からの同時のサインインを保つ |
| v3.6.1（2026-11-25） | リダイレクトのパスとして `/oauth/callback` だけを許可する ID プロバイダーのサインインが直った（一部のサーバーは、もう一度のサインインが必要） |
| v3.7.1（2026-11-27） | 別のセッションが先にトークンを更新しても、MCP サーバーのサインインが取り消されない |

## v3.9.0・v3.10.0での進化（2026-12-07・2026-12-08リリース）

出典: 公式 Changelog [v3.9](https://kiro.dev/changelog/cli/3-9/)・[v3.10](https://kiro.dev/changelog/cli/3-10/)、公式 [MCP configuration](https://kiro.dev/docs/mcp/configuration/)（Page updated: December 9, 2026）

- **`oauth.issuer`（v3.9.0）**: `mcp.json` のサーバーの `oauth.issuer` に、そのサーバーの認可サーバーの issuer URL（HTTPS、またはループバックのホストの HTTP）を設定すると、ブラウザでのサインイン（`oauth.mode` が `auto` のときのブラウザへの切り替えを含む）はこの認可サーバーだけを通り、保存したクライアントシークレットもこのサーバーにだけ送る。組織のサインインはこの設定を使わない
- ⚠ **サーバーごとのサインイン（v3.10.0）**: Kiro CLI の V3 のセッションで、サーバーの宣言（サーバーの名前と宣言した場所）ごとに OAuth のサインインを持ち、同じ URL の別のサーバーがそのサインインを使う・置き換える・削除することはない。更新後にサインインし直しが要るかは、宣言した場所で決まる

| 宣言した場所 | 更新後 |
|------------|-------|
| `~/.kiro/settings/mcp.json`、ホームフォルダのエージェント | サインインしたまま |
| ワークスペースの `.kiro/settings/mcp.json`、ワークスペースのエージェント、Power | もう一度サインインを求める |

ワークスペースのサーバーは、同じ URL のホームのサーバーのサインインを使わなくなり、自分のサインインが要ります。サーバーの名前を変えたときもサインインし直します（公式 MCP configuration）。詳細は [58. v3.8.1〜v3.10 新機能](58_v310NewFeatures.md#mcp-のサインインv390v3100) を参照してください。

## v3.12.0・v3.13.0での進化（2026-12-17・2026-12-18リリース）

出典: 公式 Changelog [v3.12](https://kiro.dev/changelog/cli/3-12/)・[v3.13](https://kiro.dev/changelog/cli/3-13/)、公式 [MCP configuration](https://kiro.dev/docs/mcp/configuration/)（Changelog の「Learn more」が示すリンク）

- **マルチテナントの Microsoft Entra ID（v3.12.0）**: Kiro が、マルチテナントの Microsoft Entra ID のサーバーに、毎回同意画面を出さずにサインインします。設定した `oauthScopes` を要求し、更新が拒否されたときにサインインを促し、2 回目のサインインが始まったとき、待機中の同意ページを開き直します
- **`oauth.resource`（v3.13.0）**: Entra ID のサインインが失敗するとき、MCP サーバーに `oauth.resource` を設定します
- **403 のスコープエラー（v3.13.0）**: 期限切れのサインインに 403 のスコープエラーで答える MCP サーバーが、失敗せずにサインインを更新します

`oauth.resource` の値の書き方は公式 Changelog に書かれておらず、本サイトでは未確認です。詳細は [59. v3.11〜v3.13 新機能](59_v313NewFeatures.md#mcpv3111v3120v3130) にあります。

## v3.14.0での進化（2026-12-22リリース）

出典: 公式 Changelog [v3.14](https://kiro.dev/changelog/cli/3-14/)、公式 [MCP configuration](https://kiro.dev/docs/mcp/configuration/#scopes)（Changelog の「Learn more」が示すリンク）

- **`oauthScopes` だけでのサインイン**: Microsoft Entra ID の背後の MCP サーバーが、`oauthScopes` だけでサインインできます。サインインが拒否されたときは、直すべき点を表示します
- **`/mcp` のサインイン**: サーバーが接続した後またはサインインが終わった後に、「Starting OAuth」を画面に残さなくなりました
- **再接続**: イベントストリームが閉じ続ける MCP サーバーに、Kiro が再接続を大量に送らなくなりました

詳細は [60. v3.14 新機能](60_v314NewFeatures.md#mcphookスキルサブエージェントv3140) にあります。

## 関連リンク

- [MCP OAuth 設定（公式リファレンス）](https://kiro.dev/docs/mcp/configuration/#oauth-configuration)
- [`/mcp auth`（公式スラッシュコマンドリファレンス）](https://kiro.dev/docs/reference/slash-commands/#mcp-auth)
- [04_reference/02_slash-commands.md](../04_reference/02_slash-commands.md) — `/mcp` サブコマンドの一覧
- [12. Remote Authentication](12_RemoteAuth.md) — ユーザー側のリモート認証（SSO 等。MCP サーバー OAuth とは別）
- [02_update/01_changelog.md](../02_update/01_changelog.md) — v2.11.0 / v2.12.0 の変更履歴

---

**最終更新**: 2026-12-30（v3.14.0 の `oauthScopes` だけでのサインインを追加）／ 前回 2026-12-22  
**対象バージョン**: Kiro CLI v2.12.0（認証管理コマンドは v2.11.0。v2.29.0〜v2.34.0 の変更と、v3.4.0〜v3.7.1 の組織サインイン・OAuth の変更、v3.9.0・v3.10.0 の `oauth.issuer`・サーバーごとのサインイン、v3.12.0・v3.13.0 の Microsoft Entra ID・`oauthScopes`・`oauth.resource`、v3.14.0 の `oauthScopes` だけでのサインインを追記）
