[ホーム](../README.md) > [Kiro CLI v3](README.md) > Kiro IDE 版との比較

# 09-02. Kiro IDE 版との比較（仕様駆動開発）

> 📌 本ページは Kiro CLI v3 と Kiro IDE の仕様駆動開発を比較します。v3.0.0 以降、V3 は対話型の既定です。仕様は公式ドキュメントの更新に追従して見直します（→ [09. v3 概要](README.md)）。
>
> 📌 **編集方針**: 本ページは **一次情報で確認できた事実のみ**を「同様／IDE が優位／CLI ならでは」に整理します。公式に確認できない比較は**断定して掲載しません**（推測を避けるため）。

**出典（一次情報）**:
- [Specs（公式・機能自体）](https://kiro.dev/docs/specs/) — Page updated: November 15, 2026
- [Feature Specs（公式）](https://kiro.dev/docs/specs/feature-specs/) — Page updated: November 15, 2026
- [Kiro CLI v3 概要・Remaining differences from V2（公式）](https://kiro.dev/docs/cli/v3/) — Page updated: November 3, 2026
- [Quick Spec（公式）](https://kiro.dev/docs/specs/quick-spec/) — Page updated: August 4, 2026
- [Tools（公式）](https://kiro.dev/docs/tools/) — Page updated: November 12, 2026

> **照合した公式ページ**: 本ページの表と本文全体を、上の公式ページの現行の内容と照合しました（ほかに公式 Changelog [v2.20](https://kiro.dev/changelog/cli/2-20/)、表 B の公式 [Permissions](https://kiro.dev/docs/permissions/)（Page updated: December 9, 2026））。現行の公式と合わない記述は訂正し、各所に訂正の注記を付けています。

> **出典URLについての注記**: 旧 `/docs/cli/v3/specs/` は `/docs/specs/` への移転スタブです（2026-08 のドキュメント再構成）。本ページの出典は移転先の現行 URL に更新済みです（2026-08-16 確認）。

---

## 結論（先に要点）

- **コアは同じ**: 要件 / 設計 / タスクの 3 ファイル、3 フェーズ、`.kiro/specs/` への保存は **IDE も CLI も同様**です。**タスクの並列 wave 実行やワークフロー変種の選択も IDE/CLI/Web 共通**であることが現行公式で確認できます（旧版の記述を訂正、詳細は俯瞰表A参照）。CLI で作った spec を IDE で続ける手順は、現行の公式 Specs に記載がなく**未確認**です（下の表 A の注記）。
- **UI 様式の違い**: IDE は GUI の操作（Kiro ペインの `+`、Markdown Review）を提供します。CLI V3 も v2.20.0 から全画面のタスク実行ビューを提供しますが、UI の操作体系が完全に同等であることは公式に確認できません。
- **CLI ならでは**: ターミナル統合（既存の CLI ワークフロー・シェルとの親和）。**ただし Classic（非 TUI）インターフェースは 3.0.0 で廃止され、ターミナル UI を使います**（下記の注意を参照）。

---

## 俯瞰表 A：一次情報で確認できた比較

| 観点 | Kiro IDE | Kiro CLI (v3) | 分類 | 出典 |
|------|:--:|:--:|------|------|
| 仕様駆動開発（要件 / 設計 / タスクの 3 ファイル・3 フェーズ） | ✅ | ✅ | **同様** | [Specs](https://kiro.dev/docs/specs/) |
| `.kiro/` の構成のサーフェス間の持ち運び | ✅ | ✅ | **同様**（対応する構成に限る） | v3 docs「lets supported `.kiro` configuration travel between surfaces」 |
| Spec タイプ（Feature Specs／Bugfix Specs）と Quick Spec | ✅ | ✅ | **同様** | Specs「Types of Specs」と Capability 表（Feature Specs・Bugfix Specs・Quick Spec は IDE/CLI/Web/Mobile すべて ✓） |
| 統一のエージェントハーネス（エージェントループの改善を共有） | ✅ | ✅ | **同様** | v3 docs「CLI V3 uses the same unified agent harness as Kiro IDE and Kiro Web」 |
| タスクの**並列 wave 実行**（依存グラフで wave 単位に同時実行） | ✅ | ✅ | **同様（IDE/CLI/Web/Mobile 共通）** | Specs「Running tasks in parallel」／Capability 表「Parallel task execution」= IDE/CLI/Web/Mobile 全て ✓ |
| タスク実行 UI（リアルタイム状態表示） | ✅ | ✅（v2.20.0+: 全画面タスク実行ビュー、進捗表示、実行前スコープ選択） | **様式が異なる** | [公式 Changelog v2.20](https://kiro.dev/changelog/cli/2-20/)／Specs「Task Execution」 |
| GUI での Spec 作成（Kiro ペインの `+`、チャットペインの **Spec**） | ✅ | ➖（`/spec new` コマンド） | **様式が異なる** | Specs「Getting Started」 |
| 要件の分析（Analyze Requirements） | ✅ | ✅（`/spec analyze_requirements`） | **同様** | Specs の Capability 表（IDE・CLI が ✓、Web・Mobile は —）、Slash commands |
| Correctness（property-based testing） | ✅ | ❌ | **IDE が優位** | Specs の Capability 表（IDE だけが ✓） |
| 文書のレビュー（コメントをまとめて Kiro に送る） | ✅（Markdown Review） | ✅（チェックポイントで `Ctrl+X`） | **様式が異なる** | Specs「Getting Started」 |
| ワークフロー変種の選択（Requirements-First / Design-First） | ✅（GUI で選択） | ✅（`/spec new` で選択、公式 Getting Started は per-surface 手順として案内） | **同様** | Feature Specs「Getting Started」 |

> 凡例：✅=可能 ／ ❌=不可（出典あり） ／ ➖=非該当・様式が異なる。
>
> 📝 **旧記述の訂正（2026-08-16）**: 本表は以前「並列 wave 実行は IDE 限定・CLI は逐次」「ワークフロー変種の明示選択は IDE のみ」としていましたが、現行の公式 [Specs](https://kiro.dev/docs/specs/) は Capability 比較表で「Parallel task execution」を IDE/CLI/Web 共通機能として提示しており、CLI 限定の逐次実行を示す記述は見当たりません。また [Feature Specs](https://kiro.dev/docs/specs/feature-specs/) の「Getting Started」節も IDE/CLI/Web の区別なく「choose your workflow: Requirements-First or Design-First」と案内しています。上記は現行公式に基づき修正しています。
>
> ※「Spec タイプ」の補足: 公式 [Specs](https://kiro.dev/docs/specs/) は「Kiro supports two types of specs」として Feature Specs と Bugfix Specs を挙げ、Quick Spec は Feature Specs の節で「For well-understood features, you can also use Quick Spec」と案内しています。公式 [Quick Spec](https://kiro.dev/docs/specs/quick-spec/) は Quick Spec を承認ゲートを省いて 3 ファイルを一度に生成する「session mode」と説明しています。旧版の「Quick Plan」という名称は現行公式には存在せず、「Quick Spec」に統一されています。
>
> 📝 **旧記述の訂正（2026-12-10）**: 本表は以前「`.kiro/specs/` の共有・ポータビリティ（相互継続・同一フォーマット）」の出典を Specs「shared across all Kiro surfaces」、「統一エンジン」の出典を v3 docs「single engine for all surfaces」としていましたが、現行の公式 Specs・Kiro CLI v3 概要にこれらの文言はありません。現行の文言に合わせて行を直しました。CLI で作った spec を IDE で開いて続けられることは、現行の公式に手順の記載がなく**未確認**です（Kiro Web で作った文書は **Download** で `.md` を保存して IDE で続けると、公式 Specs が案内しています）。また「GUI での Spec 作成・図のレンダリング」の行の「図のレンダリング」は、現行の公式 Specs に IDE と CLI の差としての記載がないため外しました。

---

## 俯瞰表 B：公式で明確に確認できていない点（断定して掲載しない）

以下は「CLI ならでは」と語られがちですが、**v3 の文脈で一次情報の裏付けが取れていない**ため、本サイトでは断定しません。公式に確認が取れ次第、表 A へ反映します。

| 観点 | 状況（事実） | なぜ断定しないか |
|------|------|------------------|
| ヘッドレス / CI での spec 実行 | 公式 [Permissions](https://kiro.dev/docs/permissions/)（Page updated: December 9, 2026）の「CI and headless environments」に **CI 向け例**（`capability: all / effect: allow`）あり。一方で、Classic（非 TUI）インターフェースは 3.0.0 で廃止され、ターミナル UI を使う（公式 [Upgrade from CLI 2.x](https://kiro.dev/docs/cli/v3/) の「Remaining differences from V2」） | CI 例は権限設定の例示であり、「v3 がヘッドレス / 非対話で spec を実行できる」と明言したものではない。ヘッドレス実行と Classic の廃止との関係について、公式に整合する記載を確認できていないため断定しない |
| `/goal`・Queue Steering 等との併用 | `/goal`・Queue Steering は v2.7 系（v2 エンジン）の機能 | **v3（`--v3`）での存在・spec agent との併用可否が公式 feature-overview に記載なし**。公式 [Tools](https://kiro.dev/docs/tools/)（Page updated: November 12, 2026）は `goal` ツールを「CLI 2.x legacy」に分類し、V3 の組み込みツールではない（「CLI 2.x only; reports verified completion of a `/goal` you set」）と説明している。`/goal` コマンドと Queue Steering の V3 での扱いは公式に記載がなく**未確認** |
| SSH / リモート / コンテナでの spec 実行 | CLI はターミナルツールとしてリモート環境で使われる | IDE もリモート開発機能を持ち得るため「CLI のみ」と断定できない。CLI / IDE 双方の公式記載が未確認 |

---

## 3 つの軸で見る

### 1. ✅ 同様にできること

- **仕様駆動の中核**: 要件（`requirements.md`。Bugfix Specsは`bugfix.md`）→ 設計（`design.md`）→ タスク（`tasks.md`）の 3 ファイル・3 フェーズ。
- **2 タイプ＋ Quick Spec**: Feature Specs／Bugfix Specsの2タイプ。Quick Spec は承認ゲートを省いて3ファイルを一度に生成するセッションのモードで、公式は Feature Specs の節で案内している（Bugfix Specs で使えるとする記載はない）。CLI の `/spec new` では Feature・Bug・Quick Spec から選ぶ。
- **並列 wave 実行**: 依存グラフに基づく wave 単位の並列実行は IDE/CLI/Web/Mobile 共通機能（Capability 比較表で全て✓）。
- **ワークフロー変種の選択**: Feature Specs の Requirements-First／Design-First は IDE/CLI/Web 共通で選択可能。
- **構成の持ち運び**: 公式 Kiro CLI v3 概要は、CLI V3 が Kiro IDE・Kiro Web と同じ統一のエージェントハーネスを使い、対応する `.kiro` の構成をサーフェス間で持ち運べると説明している。CLI で作った spec を IDE で続ける手順は、現行の公式に記載がなく**未確認**。
- **要件の分析**: Analyze Requirements は IDE と CLI（`/spec analyze_requirements`）で使える（公式 Specs の Capability 表）。

### 2. ❌ CLI ではできない / IDE が優位なこと

- **Correctness（property-based testing）**: 公式 Specs の Capability 表で、IDE だけが ✓。CLI は —。
- **GUI 操作**: IDE は Kiro ペインの `+` またはチャットペインの **Spec** から作成し、文書のレビューは Markdown Review で行う。CLI は `/spec new` コマンドで作成し、チェックポイントで `Ctrl+X` を押してレビューする。CLI V3 は v2.20.0 から `/spec run` の全画面タスク実行ビュー、リアルタイム進捗、実行前のスコープ選択を提供するため、タスク実行画面そのものを「IDE 限定」とは扱いません。公式は両サーフェスの操作体系・表示詳細の完全同等性を主張していないため、UI 様式の差は残ります。

### 3. 🖥️ CLI ならではのこと（確認できた範囲）

- **ターミナル統合**: 既存の CLI / シェルのワークフローの中で仕様駆動開発を進められます。
- 表 B の項目（ヘッドレス / CI、`/goal` 併用、SSH/リモート）は、**公式に確認できるまで本サイトでは断定しません**。

> ⚠ **v3 利用形態の注意**: v3.0.0 以降、V3 は対話型の既定です。既知の制限として、**V3 セッションは V2 で再開不可**、**Classic（非 TUI）インターフェースは廃止（ターミナル UI を使用）**、**glibc が古い Linux では V2 で起動**があります（→ [09. v3 概要](README.md) の Known gaps）。

---

## 関連リンク

### 本セクション内
- [09. Kiro CLI v3 概要](README.md)
- [01. 仕様駆動開発（Spec-driven development）](01_spec-driven-development.md)

### 公式情報源
- [Specs](https://kiro.dev/docs/specs/)
- [Kiro CLI v3 概要](https://kiro.dev/docs/cli/v3/)
- [Feature Specs](https://kiro.dev/docs/specs/feature-specs/) ／ [Quick Spec](https://kiro.dev/docs/specs/quick-spec/)

---

**最終更新**: 2026-12-10（表と本文全体を引用している公式ページの現行の内容と照合し、ポータビリティ・統一エンジン・Quick Spec の記述を訂正、Analyze Requirements・Correctness・文書のレビューの行を追加、重複していた箇条を削除）／ 2026-12-01（公式の現行の Page updated を追記）／ 2026-11-17（V3 の既定化と Classic の廃止に合わせて注記を更新）／ 2026-08-29（v2.20.0 の CLI V3 全画面 Spec タスク実行・リアルタイム進捗・実行前スコープ選択を反映。IDE/CLI の UI 完全同等性は断定しない）
**対象バージョン**: Kiro CLI v3.10.0（v3.0.0 で V3 が対話型の既定）
