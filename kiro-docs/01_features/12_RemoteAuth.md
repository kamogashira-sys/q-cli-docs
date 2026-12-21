[ホーム](../README.md) > [機能詳細ガイド](README.md) > Remote Authentication

---

# Kiro CLI Remote Authentication機能

**出典**: [Kiro CLI v1.24.0 Changelog](https://kiro.dev/changelog/cli/1-24/)、[Kiro CLI v1.25.1 Changelog](https://kiro.dev/changelog/cli/external-identity-provider-support-for-kiro-cli/)、[公式Changelog v2.1.0](https://kiro.dev/changelog/cli/2-1/)、[Authentication](https://kiro.dev/docs/getting-started/authentication/)

## 概要

Kiro CLI v1.24.0（2026年1月16日リリース）で追加されたRemote Authentication機能について詳細に解説します。v1.25.1（2026年2月12日リリース）では、**External Identity Provider対応**（Okta/Microsoft Entra ID）が追加され、Enterprise SSOが利用可能になりました。

### Remote Authenticationとは

Remote Authentication機能は、**リモートマシンでのGoogle/GitHub認証**を実現する機能です。SSH、SSM、コンテナ環境でKiro CLIを実行する際に、ローカルブラウザを使用して認証できます。

### 主な特徴

- **ポートフォワーディング対応**: Google/GitHub認証でポートフォワーディングを使用
- **デバイスコード認証**: Builder ID/IAM Identity Centerは標準対応
- **複数環境対応**: SSH、SSM、コンテナ環境で利用可能
- **ローカルブラウザ使用**: リモートマシンでもローカルブラウザで認証
- **External Identity Provider対応（v1.25.1）**: Okta/Microsoft Entra IDによるEnterprise SSO

### なぜRemote Authenticationが必要なのか

従来、リモートマシンでKiro CLIを使用する際、以下の問題がありました：

1. **認証の制限**: Google/GitHub認証がリモート環境で使用できない
2. **Builder IDのみ**: デバイスコード認証のみ対応
3. **開発体験の低下**: リモート開発環境での利用が制限される

Remote Authentication機能は、これらの問題を解決し、リモート環境でもフル機能を利用できるようにします。

### サポートされる認証方法

#### ポートフォワーディング対応（v1.24.0で追加）

| 認証方法 | 環境 | 対応 |
|---------|------|------|
| Google認証 | SSH/SSM/コンテナ | ✅ v1.24.0 |
| GitHub認証 | SSH/SSM/コンテナ | ✅ v1.24.0 |

#### デバイスコード認証（標準対応）

| 認証方法 | 環境 | 対応 |
|---------|------|------|
| Builder ID | すべて | ✅ 標準 |
| IAM Identity Center | すべて | ✅ 標準 |

#### External Identity Provider（v1.25.1で追加）

| 認証方法 | 環境 | 対応 |
|---------|------|------|
| Okta SSO | すべて | ✅ v1.25.1 |
| Microsoft Entra ID SSO | すべて | ✅ v1.25.1 |

### リモート環境の種類

| 環境 | 説明 | 例 |
|------|------|-----|
| **SSH** | SSH接続したリモートマシン | EC2インスタンス、オンプレミスサーバー |
| **SSM** | AWS Systems Manager Session Manager | EC2インスタンス（SSM経由） |
| **コンテナ** | Docker/Podmanコンテナ | 開発用コンテナ、CI/CDコンテナ |

## Remote Authentication機能詳細

### 基本概念

Remote Authentication機能は、リモートマシンでのGoogle/GitHub認証を実現する機能です。

#### 認証フロー

```mermaid
graph TD
    A[リモートマシンでKiro CLI起動] --> B[認証要求]
    B --> C{認証方法}
    C -->|Google/GitHub| D[ポートフォワーディング]
    C -->|Builder ID/IAM IC| E[デバイスコード認証]
    C -->|Okta/Entra ID| F2[ブラウザベースOAuth]
    D --> F[ローカルブラウザで認証]
    E --> G[デバイスコードを入力]
    F2 --> F
    F --> H[認証完了]
    G --> H
```

### ポートフォワーディング認証

#### 仕組み

1. **リモートマシンでKiro CLI起動**: 認証要求が発生
2. **ポートフォワーディング設定**: ローカルマシンとリモートマシン間でポートを転送
3. **ローカルブラウザで認証**: ローカルマシンのブラウザで認証ページを開く
4. **認証完了**: 認証情報がリモートマシンに送信される

#### 対応環境

| 環境 | ポートフォワーディング | 設定方法 |
|------|---------------------|---------|
| SSH | ✅ | `-L`オプション |
| SSM | ✅ | ポートフォワーディングセッション |
| Docker | ✅ | `-p`オプション |
| Podman | ✅ | `-p`オプション |

### デバイスコード認証

#### 仕組み

1. **リモートマシンでKiro CLI起動**: 認証要求が発生
2. **デバイスコード表示**: 認証コードとURLが表示される
3. **ローカルブラウザで認証**: URLを開き、コードを入力
4. **認証完了**: 認証情報がリモートマシンに送信される

#### 対応認証方法

| 認証方法 | デバイスコード認証 |
|---------|------------------|
| Builder ID | ✅ 標準対応 |
| IAM Identity Center | ✅ 標準対応 |
| Google | ❌ ポートフォワーディング必須 |
| GitHub | ❌ ポートフォワーディング必須 |

### 認証方法の選択

#### 推奨される選択

| 環境 | 推奨認証方法 | 理由 |
|------|------------|------|
| SSH（ポートフォワーディング可能） | Google/GitHub | 既存アカウントを使用 |
| SSH（ポートフォワーディング不可） | Builder ID | デバイスコード認証 |
| SSM | Google/GitHub | ポートフォワーディング対応 |
| コンテナ | Google/GitHub | ポートフォワーディング対応 |
| CI/CD | Builder ID | 自動化に適している |


### SSH環境での認証

#### ポートフォワーディングの設定

```bash
# ローカルポート8080をリモートマシンのポート8080に転送
ssh -L 8080:localhost:8080 user@remote-host
```

#### 認証フロー

1. SSH接続（ポートフォワーディング有効）
2. リモートマシンでKiro CLI起動
3. 認証要求が発生
4. ローカルブラウザで認証ページが開く
5. 認証完了

### SSM環境での認証

#### ポートフォワーディングセッションの開始

```bash
# SSMポートフォワーディングセッション
aws ssm start-session \
  --target i-1234567890abcdef0 \
  --document-name AWS-StartPortForwardingSession \
  --parameters '{"portNumber":["8080"],"localPortNumber":["8080"]}'
```

#### 認証フロー

1. SSMポートフォワーディングセッション開始
2. リモートマシンでKiro CLI起動
3. 認証要求が発生
4. ローカルブラウザで認証ページが開く
5. 認証完了

### コンテナ環境での認証

#### Dockerでのポートフォワーディング

```bash
# ポート8080を転送してコンテナを起動
docker run -it -p 8080:8080 my-dev-container
```

#### Podmanでのポートフォワーディング

```bash
# ポート8080を転送してコンテナを起動
podman run -it -p 8080:8080 my-dev-container
```

#### 認証フロー

1. コンテナ起動（ポートフォワーディング有効）
2. コンテナ内でKiro CLI起動
3. 認証要求が発生
4. ローカルブラウザで認証ページが開く
5. 認証完了

## セットアップ/使用方法

### 1. SSH環境でのセットアップ

#### ステップ1: ポートフォワーディング付きでSSH接続

```bash
# ローカルポート8080をリモートマシンのポート8080に転送
ssh -L 8080:localhost:8080 user@remote-host
```

#### ステップ2: Kiro CLIを起動

```bash
# リモートマシンで実行
kiro-cli chat
```

#### ステップ3: 認証

> **注意**: 認証プロンプトや認証成功メッセージの具体的な出力例は、公式情報が不足しているため現在検証中です。

認証プロンプトが表示され、ローカルブラウザで認証ページが開きます。Google/GitHubで認証すると、認証が完了します。

### 2. SSM環境でのセットアップ

#### ステップ1: SSMポートフォワーディングセッション開始

```bash
# ローカルマシンで実行
aws ssm start-session \
  --target i-1234567890abcdef0 \
  --document-name AWS-StartPortForwardingSession \
  --parameters '{"portNumber":["8080"],"localPortNumber":["8080"]}'
```

#### ステップ2: 別のターミナルでSSM接続

```bash
# 別のターミナルで実行
aws ssm start-session --target i-1234567890abcdef0
```

#### ステップ3: Kiro CLIを起動

```bash
# リモートマシンで実行
kiro-cli chat
```

#### ステップ4: 認証

> **注意**: 認証プロンプトや認証成功メッセージの具体的な出力例は、公式情報が不足しているため現在検証中です。

認証プロンプトが表示され、ローカルブラウザで認証ページが開きます。Google/GitHubで認証すると、認証が完了します。

### 3. Docker環境でのセットアップ

#### ステップ1: Dockerfileの作成

```dockerfile
FROM ubuntu:22.04

# Kiro CLIのインストール
RUN apt-get update && \
    apt-get install -y curl && \
    curl -fsSL https://kiro.dev/install.sh | sh

# 作業ディレクトリ
WORKDIR /workspace

CMD ["/bin/bash"]
```

#### ステップ2: コンテナの起動

```bash
# ポート8080を転送してコンテナを起動
docker run -it -p 8080:8080 my-dev-container
```

#### ステップ3: Kiro CLIを起動

```bash
# コンテナ内で実行
kiro-cli chat
```

#### ステップ4: 認証

> **注意**: 認証プロンプトや認証成功メッセージの具体的な出力例は、公式情報が不足しているため現在検証中です。

認証プロンプトが表示され、ローカルブラウザで認証ページが開きます。Google/GitHubで認証すると、認証が完了します。

### 4. Builder IDでの認証（デバイスコード）

#### ステップ1: リモートマシンでKiro CLI起動

```bash
# SSH接続（ポートフォワーディングなし）
ssh user@remote-host

# Kiro CLIを起動
kiro-cli chat
```

#### ステップ2: デバイスコード認証

> **注意**: デバイスコードの表示形式や認証成功メッセージの具体的な出力例は、公式情報が不足しているため現在検証中です。

デバイスコードが表示されます。ローカルブラウザでURLを開き、コードを入力すると、認証が完了します。

### 5. 認証状態の確認

#### 認証状態の確認

```bash
# 認証状態を確認
kiro-cli whoami
```

出力例（kiro-cli 2.10.0 で確認）:

```
Logged in with IAM Identity Center (https://d-xxxxxxxxxx.awsapps.com/start)
Email: user@example.com
```

#### ログアウト

```bash
# ログアウト
kiro-cli logout
```

## 実用的なユースケース

### ユースケース1: EC2インスタンスでの開発

#### シナリオ

EC2インスタンスにSSH接続して、Kiro CLIを使用したい。

#### 実装

```bash
# ステップ1: ポートフォワーディング付きでSSH接続
ssh -L 8080:localhost:8080 ec2-user@ec2-instance

# ステップ2: Kiro CLIを起動
kiro-cli chat

# ステップ3: Google/GitHubで認証
# ローカルブラウザで認証ページが開く

# ステップ4: 開発作業
> プロジェクトのコードを確認して
```

**メリット**:
- EC2インスタンスでKiro CLIをフル活用
- ローカルマシンと同じ認証方法
- 開発体験の向上

### ユースケース2: SSM経由でのアクセス

#### シナリオ

SSM Session Managerを使用してEC2インスタンスにアクセスし、Kiro CLIを使用したい。

#### 実装

```bash
# ステップ1: SSMポートフォワーディングセッション開始
aws ssm start-session \
  --target i-1234567890abcdef0 \
  --document-name AWS-StartPortForwardingSession \
  --parameters '{"portNumber":["8080"],"localPortNumber":["8080"]}'

# ステップ2: 別のターミナルでSSM接続
aws ssm start-session --target i-1234567890abcdef0

# ステップ3: Kiro CLIを起動
kiro-cli chat

# ステップ4: Google/GitHubで認証
```

**メリット**:
- SSM経由でもKiro CLIをフル活用
- セキュアなアクセス
- IAMロールベースの認証

### ユースケース3: 開発用コンテナ

#### シナリオ

Dockerコンテナ内でKiro CLIを使用したい。

#### 実装

```bash
# ステップ1: コンテナ起動
docker run -it -p 8080:8080 my-dev-container

# ステップ2: Kiro CLIを起動
kiro-cli chat

# ステップ3: Google/GitHubで認証
```

**メリット**:
- コンテナ内でもKiro CLIをフル活用
- 開発環境の統一
- チーム内での共有が容易


### ユースケース4: CI/CD環境

#### シナリオ

CI/CDパイプラインでKiro CLIを使用したい。

#### 実装

```yaml
# .github/workflows/ci.yml
name: CI

on: [push]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      
      - name: Install Kiro CLI
        run: curl -fsSL https://kiro.dev/install.sh | sh
      
      - name: Authenticate with Builder ID
        run: |
          # デバイスコード認証（free = Builder ID / Social login）
          kiro-cli login --license free --use-device-flow
        env:
          KIRO_AUTH_TOKEN: ${{ secrets.KIRO_AUTH_TOKEN }}
      
      - name: Run Kiro CLI
        run: kiro-cli chat --non-interactive "プロジェクトのテストを実行して"
```

**メリット**:
- CI/CD環境でKiro CLIを自動化
- Builder IDでの認証
- 自動化されたワークフロー


## ベストプラクティス

### 1. 環境に応じた認証方法を選択する

#### 推奨される選択

| 環境 | 推奨認証方法 | 理由 |
|------|------------|------|
| SSH（開発） | Google/GitHub | 既存アカウント、ポートフォワーディング容易 |
| SSH（本番） | Builder ID | セキュリティ、デバイスコード認証 |
| SSM | Google/GitHub | ポートフォワーディング対応 |
| コンテナ（開発） | Google/GitHub | ポートフォワーディング容易 |
| コンテナ（CI/CD） | Builder ID | 自動化に適している |

### 2. ポートフォワーディングのポート番号を統一する

#### 推奨アプローチ

```bash
# 常にポート8080を使用
ssh -L 8080:localhost:8080 user@remote-host

# または環境変数で管理
export KIRO_AUTH_PORT=8080
ssh -L ${KIRO_AUTH_PORT}:localhost:${KIRO_AUTH_PORT} user@remote-host
```

**メリット**:
- 設定の統一
- トラブルシューティングが容易
- チーム内での共有が容易

### 3. SSH設定ファイルでポートフォワーディングを自動化する

#### ~/.ssh/configの設定

```bash
# ~/.ssh/config
Host remote-dev
    HostName ec2-instance.amazonaws.com
    User ec2-user
    LocalForward 8080 localhost:8080
```

**使用例**:

```bash
# ポートフォワーディングが自動的に設定される
ssh remote-dev

# Kiro CLIを起動
kiro-cli chat
```

**メリット**:
- 毎回ポートフォワーディングを指定する必要がない
- 設定の一元管理
- ミスの削減

### 4. 認証トークンの有効期限を管理する

#### 定期的な認証状態の確認

```bash
# 認証状態を確認
kiro-cli whoami

# 有効期限が近い場合は再認証
kiro-cli login
```

#### 自動化スクリプト

```bash
#!/bin/bash
# check-auth.sh

# 認証状態を確認
if ! kiro-cli whoami &> /dev/null; then
    echo "Authentication expired. Please re-authenticate."
    kiro-cli login
fi
```

### 5. CI/CD環境では環境変数を使用する

#### 推奨アプローチ

```yaml
# .github/workflows/ci.yml
env:
  KIRO_AUTH_TOKEN: ${{ secrets.KIRO_AUTH_TOKEN }}
  KIRO_AUTH_METHOD: builder-id
```

**メリット**:
- セキュアな認証情報の管理
- 自動化が容易
- 監査証跡

### 6. チーム内で認証方法を統一する

#### 推奨アプローチ

チーム全体で統一された認証方法を使用します。

**開発環境**:
- Google/GitHub認証（ポートフォワーディング）

**本番環境**:
- Builder ID（デバイスコード認証）

**CI/CD環境**:
- Builder ID（環境変数）

**メリット**:
- チーム内で統一された手順
- トラブルシューティングが容易
- 新メンバーのオンボーディングが容易

## トラブルシューティング

### 問題1: ポートフォワーディングが機能しない

#### 症状

```bash
ssh -L 8080:localhost:8080 user@remote-host
kiro-cli chat

# 認証ページが開かない
```

#### 原因と対処法

**原因1: ポートが既に使用されている**

**対処法**: 別のポートを使用

```bash
# ポート8081を使用
ssh -L 8081:localhost:8081 user@remote-host
```

**原因2: ファイアウォールでブロックされている**

**対処法**: ファイアウォール設定を確認

```bash
# ポート8080を許可
sudo ufw allow 8080
```


### 問題2: 認証ページが開かない

#### 症状

```bash
kiro-cli chat
```

> **注意**: 認証プロンプトやエラーメッセージの具体的な出力例は、公式情報が不足しているため現在検証中です。

認証プロンプトが表示されるが、ブラウザが開かない場合があります。

#### 原因と対処法

**原因: ローカルマシンでブラウザが起動しない**

**対処法**: 手動でURLを開く

表示されたURLを手動でブラウザで開きます。

### 問題3: デバイスコード認証が失敗する

#### 症状

```bash
kiro-cli chat
```

> **注意**: デバイスコードの表示形式やエラーメッセージの具体的な出力例は、公式情報が不足しているため現在検証中です。

デバイスコードが表示されるが、認証が失敗する場合があります。

#### 原因と対処法

**原因1: コードの入力ミス**

**対処法**: コードを正確に入力します（大文字小文字を区別）。

**原因2: コードの有効期限切れ**

**対処法**: 再度認証を試行

```bash
# 再度Kiro CLIを起動
kiro-cli chat
```

### 問題4: SSMポートフォワーディングが機能しない

#### 症状

```bash
aws ssm start-session \
  --target i-1234567890abcdef0 \
  --document-name AWS-StartPortForwardingSession \
  --parameters '{"portNumber":["8080"],"localPortNumber":["8080"]}'
```

> **注意**: エラーメッセージの具体的な出力例は、公式情報が不足しているため現在検証中です。

SSMポートフォワーディングセッションの開始に失敗する場合があります。

#### 原因と対処法

**原因1: SSM Agentが未インストール**

> **注意**: SSM Agentのインストール手順は、公式情報が不足しているため現在検証中です。詳細は[AWS Systems Manager公式ドキュメント](https://docs.aws.amazon.com/systems-manager/)を参照してください。

**対処法**: SSM Agentをインストールします。

**原因2: IAMロールが不足**

> **注意**: IAMロールの詳細な設定例は、公式情報が不足しているため現在検証中です。詳細は[AWS IAM公式ドキュメント](https://docs.aws.amazon.com/iam/)を参照してください。

**対処法**: 必要なIAMロールを付与します。

### 問題5: コンテナ内で認証が失敗する

#### 症状

```bash
docker run -it -p 8080:8080 my-dev-container
kiro-cli chat
```

> **注意**: エラーメッセージの具体的な出力例は、公式情報が不足しているため現在検証中です。

コンテナ内で認証が失敗する場合があります。

#### 原因と対処法

**原因: ポートマッピングが間違っている**

**対処法**: ポートマッピングを確認

```bash
# ポートマッピングを確認
docker ps

# 正しいポートマッピングで再起動
docker run -it -p 8080:8080 my-dev-container
```


## v2.1.0での進化（2026年4月24日リリース）

**出典**: [公式Changelog v2.1.0](https://kiro.dev/changelog/cli/2-1/)、[Authentication](https://kiro.dev/docs/getting-started/authentication/)

v2.1.0では、リモート環境での認証がDevice Flow方式の追加により大幅に簡素化されました。

### Device Flow認証

ポートフォワーディングなしで、SSH、コンテナ、クラウドワークスペースからGoogle/GitHub認証が可能になりました。

**公式Changelog原文**:
> Sign in with Google or GitHub from SSH sessions, containers, and cloud workspaces without port forwarding. The CLI displays a URL and one-time code you enter in any browser — same flow as Builder ID and IAM Identity Center.

### 認証手順（公式doc記載の5ステップ）

1. `kiro-cli login`を実行し、サインイン方法を選択（Builder ID、Google、GitHub、Your Organization）
2. CLIがURLとワンタイムコードを表示
3. 任意のブラウザ（ローカルマシン、スマートフォン、別のデバイス）でURLを開く
4. コードを入力して認証を完了
5. CLIが自動的にログイン成功を検出

**ポートフォワーディングやトンネル設定は不要です。**

### 認証方式の比較（v2.1.0更新）

```
認証方式の進化:

v1.24.0  ポートフォワーディング方式（Google/GitHub）
  ↓      デバイスコード認証（Builder ID/IAM Identity Center）
v1.25.1  External IdP対応（Okta/Microsoft Entra ID）
  ↓
v2.1.0   Device Flow追加（Google/GitHub/Builder ID/IAM Identity Center）
         → ポートフォワーディング不要に
```

| 認証方法 | 方式 | ポートフォワーディング | 対応バージョン |
|---------|------|---------------------|--------------|
| Google | Device Flow | 不要 | v2.1.0 |
| GitHub | Device Flow | 不要 | v2.1.0 |
| Builder ID | Device Flow | 不要 | v1.24.0（従来から対応） |
| IAM Identity Center | Device Flow | 不要 | v1.24.0（従来から対応） |
| Google | ポートフォワーディング | 必要 | v1.24.0 |
| GitHub | ポートフォワーディング | 必要 | v1.24.0 |
| Okta SSO | ブラウザベースOAuth | 環境依存 | v1.25.1 |
| Microsoft Entra ID SSO | ブラウザベースOAuth | 環境依存 | v1.25.1 |

### 制限事項（公式doc記載）

> External identity provider (IdP) login is not currently supported with device flow authentication.

External IdP（Okta、Microsoft Entra ID等の外部IDプロバイダー）経由のログインは、Device Flow認証では未対応です。

### 参考リンク

- [Authentication 公式ドキュメント](https://kiro.dev/docs/getting-started/authentication/)
- [公式Changelog v2.1.0](https://kiro.dev/changelog/cli/2-1/)

### v2.29.0（2026年10月9日リリース）: プロファイルごとの Device flow サインインの制御

管理者は、Kiro のプロファイルごとに Device flow サインインを無効にできるようになりました。CLI は、Device flow でのログインとプロファイル切り替えの際に、無効にされたプロファイルを非表示にします。ブラウザでのサインインは引き続き利用できます（公式 [Changelog v2.29](https://kiro.dev/changelog/cli/2-29/)）。

公式 [Authentication](https://kiro.dev/docs/getting-started/authentication/#device-flow)（公式更新日 2026-10-17）の Device flow の節は同じ内容を説明し、利用できるプロファイルが残らない場合は、ブラウザでのサインインを完了できるマシンで `kiro-cli login` を実行するよう案内しています。管理者がこの設定を行う画面・手順は、公式 Changelog にも公式 Authentication にも記載がなく**未確認**です。詳細は [48. v2.29 新機能](48_v229NewFeatures.md) を参照してください。

## まとめ

### Remote Authentication機能の重要ポイント

1. **ポートフォワーディング対応**: Google/GitHub認証でポートフォワーディングを使用
2. **デバイスコード認証**: Builder ID/IAM Identity Centerは標準対応
3. **複数環境対応**: SSH、SSM、コンテナ環境で利用可能
4. **ローカルブラウザ使用**: リモートマシンでもローカルブラウザで認証

### サポートされる認証方法

| 認証方法 | 環境 | 認証方式 |
|---------|------|---------|
| Google | SSH/SSM/コンテナ | ポートフォワーディング |
| GitHub | SSH/SSM/コンテナ | ポートフォワーディング |
| Builder ID | すべて | デバイスコード認証 |
| IAM Identity Center | すべて | デバイスコード認証 |
| Okta SSO | すべて | ブラウザベースOAuth（v1.25.1） |
| Microsoft Entra ID SSO | すべて | ブラウザベースOAuth（v1.25.1） |

### 主な活用シーン

| シーン | 推奨認証方法 |
|--------|------------|
| EC2インスタンスでの開発 | Google/GitHub（ポートフォワーディング） |
| SSM経由でのアクセス | Google/GitHub（ポートフォワーディング） |
| 開発用コンテナ | Google/GitHub（ポートフォワーディング） |
| CI/CD環境 | Builder ID（デバイスコード認証） |

### ベストプラクティスのまとめ

1. **環境に応じた認証方法の選択**: 開発はGoogle/GitHub、本番はBuilder ID
2. **ポート番号の統一**: 常にポート8080を使用
3. **SSH設定の自動化**: ~/.ssh/configでポートフォワーディングを自動化
4. **認証トークンの管理**: 定期的な認証状態の確認
5. **CI/CD環境での環境変数使用**: セキュアな認証情報の管理
6. **チーム内での統一**: 統一された認証方法

### 次のステップ

1. **環境の選択**: SSH、SSM、コンテナのいずれかを選択
2. **ポートフォワーディングの設定**: 必要に応じて設定
3. **Kiro CLIの起動**: リモートマシンでKiro CLIを起動
4. **認証**: Google/GitHubまたはBuilder IDで認証

### 参考リンク

- [Kiro CLI v1.24.0 Changelog](https://kiro.dev/changelog/cli/1-24/)
- [Kiro CLI v1.25.1 Changelog - External Identity Provider Support](https://kiro.dev/changelog/cli/external-identity-provider-support-for-kiro-cli/)
- [Authentication - Remote machine authentication (CLI)](https://kiro.dev/docs/getting-started/authentication/#remote-machine-authentication-cli)

---

## v3.11.0 での進化（組織の ID プロバイダーでのデバイスサインイン）

`kiro-cli login --use-device-flow` が、Microsoft Entra ID や Okta などの組織の ID プロバイダーで使えるようになりました（公式 Changelog [v3.11](https://kiro.dev/changelog/cli/3-11/)。公式 [Authentication](https://kiro.dev/docs/getting-started/authentication/#sign-in-through-your-organizations-identity-provider)）。

- 職場のメールアドレスまたは Kiro の開始 URL を入力し、任意のデバイスで ID プロバイダーのページでのサインインを完了する。SSH のセッション、コンテナ、ブラウザのないマシンで役に立つ
- 先に、ID プロバイダーの管理者が、Kiro アプリのデバイスサインインを許可する必要がある
- 実機 3.13.0 の `kiro-cli login --help` は、`--identity-provider` の説明に「use your work email or Kiro start URL to find your organization's identity provider」と書いている

詳細は [59. v3.11〜v3.13 新機能](59_v313NewFeatures.md#組織の-id-プロバイダーでのデバイスサインインv3110) にあります。

## 関連リンク

### リファレンス（辞書）
- [04_reference/03_cli-commands.md](../04_reference/03_cli-commands.md) — `kiro-cli login`（`--use-device-flow` フラグ等）、`kiro-cli logout`、`kiro-cli whoami` の正規仕様

### 関連機能
- [03_deployment/03_official-installation.md](../03_deployment/03_official-installation.md) 🆕 — Linux/macOS/Windows のインストール手順とリモート認証

---

**最終更新**: 2026-12-22（v3.11.0 の組織の ID プロバイダーでのデバイスサインインを追記）／ 前回 2026-10-21
**対象バージョン**: Kiro CLI v1.24.0+（v1.25.1 External IdP・v2.1.0 Device Flow・v2.29.0 プロファイルごとの Device flow 制御・v3.11.0 組織の ID プロバイダーでのデバイスサインインを含む）
