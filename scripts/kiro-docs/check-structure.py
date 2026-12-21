#!/usr/bin/env python3
"""check-structure.py - kiro-docs 構造整合チェック

使用方法:
    ./scripts/kiro-docs/check-structure.py

機能:
    1. 末尾追記(#9): 機能テーブルの末尾行の 2 列目（対象バージョン）のバージョン系列(major.minor) == changelog 最新版の系列
       （2 列目に版がない行は行全体の最初の版）
       （テーブルはカテゴリ別配置で全体は版番号順ではないため、末尾＝最新版系列のみ検査。
        パッチ版差（例: 末尾 v2.8.0 と changelog 最新 v2.8.1）は同一系列 2.8 として許容）
    2. 欠番検出(補B): kiro-docs/01_features/NN_*.md の番号が連続（欠番なし）か
    3. 必須セクション存在(#16): 指定ファイルに必須見出しがあるか
    4. 相互参照注記(#10): 旧版機能を扱う文書に解消バージョンの言及があるか
    5. changelog⇔機能文書リンク: 機能文書が存在するバージョンエントリが
       当該文書へのリンク（../01_features/NN_*.md）を含むか、リンク先が実在するか
    6. 更新履歴先頭行: 02_update/README.md「主要なアップデート」表の先頭データ行の
       **vX.Y.Z** == changelog 最新版（完全一致。表は新しい順のため先頭＝最新）
    7. 更新履歴の版集合: changelog の全 `### vX.Y.Z`（major >= 2）が 02_update/README.md「主要なアップデート」表に
       `| **vX.Y.Z** |` 行として存在するか（先頭行だけでなく全版。v1.x は既存の未掲載があるため対象外）
"""
import os
import re
import sys
import glob

FEATURE_TABLE = "kiro-docs/01_features/README.md"
CHANGELOG = "kiro-docs/02_update/01_changelog.md"
FEATURES_DIR = "kiro-docs/01_features"
UPDATE_README = "kiro-docs/02_update/README.md"

TABLE_ROW_RE = re.compile(r'^\|.*\]\([0-9]{2}_[^)]+\.md\)')
VER_RE = re.compile(r'v[0-9]+\.[0-9]+\.[0-9]+')
CL_HEAD_RE = re.compile(r'^### (v[0-9]+\.[0-9]+\.[0-9]+)')

# 必須セクション: ファイル -> [必須見出し正規表現]
REQUIRED_SECTIONS = {
    "kiro-docs/04_reference/02_slash-commands.md": [r"^### `/goal`"],
}

# 相互参照注記: ファイル -> 含まれるべきキーワード（旧版機能の解消バージョン言及）
CROSS_REF = {
    "kiro-docs/01_features/28_v26NewCommands.md": "v2.7.0",
    "kiro-docs/04_reference/01_settings.md": "v2.7.0",
}

# changelog エントリ ⇔ 機能文書の対応（01_features/README.md の対象バージョン欄が根拠）。
# キー = changelog の「### <キー> CLI（...）」見出しの版、値 = そのセクション内に
# リンクが必要な 01_features 配下のファイル名。新バージョンで機能文書を追加したら
# ここにも対応を追加すること。
CHANGELOG_FEATURE_LINKS = {
    "v3.13.0": ["59_v313NewFeatures.md"],
    "v3.12.1": ["59_v313NewFeatures.md"],
    "v3.12.0": ["59_v313NewFeatures.md"],
    "v3.11.1": ["59_v313NewFeatures.md"],
    "v3.11.0": ["59_v313NewFeatures.md"],
    "v3.10.0": ["58_v310NewFeatures.md"],
    "v3.9.0": ["58_v310NewFeatures.md"],
    "v3.8.1": ["58_v310NewFeatures.md"],
    "v3.8.0": ["57_v34NewFeatures.md"],
    "v3.7.1": ["57_v34NewFeatures.md"],
    "v3.7.0": ["57_v34NewFeatures.md"],
    "v3.6.2": ["57_v34NewFeatures.md"],
    "v3.6.1": ["57_v34NewFeatures.md"],
    "v3.6.0": ["57_v34NewFeatures.md"],
    "v3.5.0": ["57_v34NewFeatures.md"],
    "v3.4.0": ["57_v34NewFeatures.md"],
    "v3.3.0": ["56_v33NewFeatures.md"],
    "v3.2.1": ["56_v33NewFeatures.md"],
    "v3.2.0": ["56_v33NewFeatures.md"],
    "v3.1.0": ["56_v33NewFeatures.md"],
    "v3.0.0": ["55_v30NewFeatures.md"],
    "v2.37.1": ["54_v237NewFeatures.md"],
    "v2.37.0": ["54_v237NewFeatures.md"],
    "v2.36.0": ["54_v237NewFeatures.md"],
    "v2.35.0": ["54_v237NewFeatures.md"],
    "v2.34.0": ["53_v234NewFeatures.md"],
    "v2.33.1": ["53_v234NewFeatures.md"],
    "v2.33.0": ["52_v233NewFeatures.md"],
    "v2.32.0": ["51_v232NewFeatures.md"],
    "v2.31.1": ["50_v231NewFeatures.md"],
    "v2.31.0": ["50_v231NewFeatures.md"],
    "v2.30.0": ["49_v230NewFeatures.md"],
    "v2.29.1": ["48_v229NewFeatures.md"],
    "v2.29.0": ["48_v229NewFeatures.md"],
    "v2.28.0": ["47_v228NewFeatures.md"],
    "v2.27.1": ["46_v227NewFeatures.md"],
    "v2.27.0": ["46_v227NewFeatures.md"],
    "v2.26.0": ["45_v226NewFeatures.md"],
    "v2.25.0": ["44_v225NewFeatures.md"],
    "v2.24.0": ["43_v224NewFeatures.md"],
    "v2.23.0": ["42_v223NewFeatures.md"],
    "v2.22.0": ["41_v222NewFeatures.md"],
    "v2.21.4": ["40_v221NewFeatures.md"],
    "v2.21.0": ["40_v221NewFeatures.md"],
    "v2.20.0": ["39_v220NewFeatures.md"],
    "v2.18.0": ["37_VoiceMode.md"],
    "v2.17.0": ["36_CloudSessions.md"],
    "v2.16.0": ["35_v216Tangent.md"],
    "v2.14.0": ["34_v214UpgradeAgent.md"],
    "v2.13.0": ["33_v213IntrospectGlobalHooks.md"],
    "v2.12.0": ["32_MCPOAuthManagement.md"],
    "v2.11.0": ["32_MCPOAuthManagement.md"],
    "v2.10.0": ["31_v210ConfigHotReload.md"],
    "v2.8.1": ["30_v28V3Preview.md"],
    "v2.8.0": ["30_v28V3Preview.md"],
    "v2.7.0": ["29_v27NewCommands.md"],
    "v2.6.0": ["28_v26NewCommands.md"],
    "v2.5.0": ["27_ThinkingDisplay.md", "02_Subagents.md"],
    "v2.4.0": ["21_v24NewCommands.md"],
    "v2.1.0": ["19_ToolSearch.md", "07_Skills.md", "12_RemoteAuth.md"],
    "v2.0.0": ["16_v2MajorUpdate.md", "18_TerminalUI.md", "20_GuideAgent.md"],
    "v1.29.x": ["22_Hooks.md", "20_GuideAgent.md"],
    "v1.28.0": ["18_TerminalUI.md"],
    "v1.27.0": ["17_GranularToolTrust.md"],
    "v1.26.0": ["24_FileReferences.md", "07_Skills.md", "13_ACP.md"],
    "v1.25.1": ["12_RemoteAuth.md"],
    "v1.25.0": ["13_ACP.md", "14_HelpAgent.md", "15_ExitCodes.md",
                "11_URLPermissions.md", "02_Subagents.md"],
    "v1.24.0": ["01_LSP.md", "07_Skills.md", "08_CustomDiffTools.md",
                "09_ASTPatternTools.md", "10_ConversationCompaction.md",
                "11_URLPermissions.md", "12_RemoteAuth.md"],
    "v1.23.1": ["05_GrepGlob.md", "02_Subagents.md", "03_PlanAgent.md"],
    "v1.23.0": ["02_Subagents.md", "03_PlanAgent.md", "04_MultiSession.md",
                "05_GrepGlob.md"],
    "v1.22.0": ["01_LSP.md"],
}

CL_SECTION_RE = re.compile(r'^### (v[0-9][^ 　（]*)')


def changelog_sections():
    """changelog を「### vX.Y.Z ...」見出しで分割し {版: セクション本文} を返す。"""
    sections = {}
    current = None
    buf = []
    with open(CHANGELOG, encoding="utf-8") as f:
        for line in f:
            m = CL_SECTION_RE.match(line)
            if m:
                if current:
                    sections[current] = "".join(buf)
                current = m.group(1)
                buf = []
            elif current:
                buf.append(line)
    if current:
        sections[current] = "".join(buf)
    return sections


def repo_root():
    return os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))


def changelog_latest():
    with open(CHANGELOG, encoding="utf-8") as f:
        for line in f:
            m = CL_HEAD_RE.match(line)
            if m:
                return m.group(1)
    return None


def last_table_version():
    last = None
    with open(FEATURE_TABLE, encoding="utf-8") as f:
        for line in f:
            if TABLE_ROW_RE.match(line):
                last = line
    if not last:
        return None
    # 2 列目（対象バージョン）から読む。リンク文字列に範囲（例: v3.8.1〜v3.10）を
    # 含む行で、範囲の最初の版を拾わないため。2 列目に版がない行は行全体から探す。
    cols = last.split("|")
    m = VER_RE.search(cols[2]) if len(cols) > 2 else None
    if not m:
        m = VER_RE.search(last)
    return m.group(0) if m else None


def major_minor(ver):
    """v2.8.0 -> '2.8'。比較用に major.minor のみ取り出す。"""
    if not ver:
        return None
    m = re.match(r'v?([0-9]+)\.([0-9]+)', ver)
    return f"{m.group(1)}.{m.group(2)}" if m else None


def update_readme_first_version():
    """02_update/README.md「主要なアップデート」表の先頭データ行から **vX.Y.Z** を返す。"""
    row_re = re.compile(r'^\| \*\*(v[0-9]+\.[0-9]+\.[0-9]+)\*\* \|')
    with open(UPDATE_README, encoding="utf-8") as f:
        for line in f:
            m = row_re.match(line)
            if m:
                return m.group(1)
    return None


def update_readme_versions():
    """02_update/README.md の表の `| **vX.Y.Z** |` 行の版集合を返す。"""
    row_re = re.compile(r'^\| \*\*(v[0-9]+\.[0-9]+\.[0-9]+)\*\* \|')
    vers = set()
    with open(UPDATE_README, encoding="utf-8") as f:
        for line in f:
            m = row_re.match(line)
            if m:
                vers.add(m.group(1))
    return vers


def changelog_versions():
    vers = []
    with open(CHANGELOG, encoding="utf-8") as f:
        for line in f:
            m = CL_HEAD_RE.match(line)
            if m:
                vers.append(m.group(1))
    return vers


def feature_numbers():
    nums = []
    for p in glob.glob(os.path.join(FEATURES_DIR, "[0-9][0-9]_*.md")):
        if p.endswith(".bak"):
            continue
        base = os.path.basename(p)
        nums.append(int(base[:2]))
    return sorted(set(nums))


def main():
    os.chdir(repo_root())
    errors = 0

    print("=== kiro-docs 構造整合チェック ===")
    print("")

    # 1. 末尾追記
    print("🔍 1. 末尾追記（末尾行バージョン == changelog 最新版、major.minor で比較）を検証中...")
    latest = changelog_latest()
    last_ver = last_table_version()
    latest_mm = major_minor(latest)
    last_mm = major_minor(last_ver)
    print(f"   changelog 最新版 = {latest} ({latest_mm}) / 機能テーブル末尾行 = {last_ver} ({last_mm})")
    if latest_mm != last_mm:
        print(f"❌ 機能テーブル末尾のバージョン系列（{last_mm}）が changelog 最新版の系列（{latest_mm}）と不一致")
        errors += 1

    # 2. 欠番検出
    print("🔍 2. 機能ファイル NN の欠番を検証中...")
    nums = feature_numbers()
    if nums:
        expected = list(range(nums[0], nums[-1] + 1))
        missing = sorted(set(expected) - set(nums))
        print(f"   NN 範囲 = {nums[0]:02d}..{nums[-1]:02d} / 検出数 = {len(nums)}")
        if missing:
            print(f"❌ 欠番: {', '.join(f'{n:02d}' for n in missing)}")
            errors += 1
    else:
        print("❌ 機能ファイルが見つかりません")
        errors += 1

    # 3. 必須セクション
    print("🔍 3. 必須セクションの存在を検証中...")
    for fp, patterns in REQUIRED_SECTIONS.items():
        try:
            txt = open(fp, encoding="utf-8").read()
        except OSError:
            print(f"❌ ファイルが存在しません: {fp}")
            errors += 1
            continue
        for pat in patterns:
            if not re.search(pat, txt, re.MULTILINE):
                print(f"❌ 必須セクション欠落: {fp} に /{pat}/ が無い")
                errors += 1

    # 4. 相互参照注記
    print("🔍 4. 相互参照注記（解消バージョン言及）を検証中...")
    for fp, kw in CROSS_REF.items():
        try:
            txt = open(fp, encoding="utf-8").read()
        except OSError:
            print(f"❌ ファイルが存在しません: {fp}")
            errors += 1
            continue
        if kw not in txt:
            print(f"❌ 相互参照注記欠落: {fp} に '{kw}' の言及が無い")
            errors += 1

    # 5. changelog ⇔ 機能文書リンク
    print("🔍 5. changelog エントリ ⇔ 機能文書リンクを検証中...")
    sections = changelog_sections()
    checked = 0
    for ver, files in CHANGELOG_FEATURE_LINKS.items():
        body = sections.get(ver)
        if body is None:
            print(f"❌ changelog に見出し '### {ver}' が見つかりません（CHANGELOG_FEATURE_LINKS の更新漏れ？）")
            errors += 1
            continue
        for fname in files:
            checked += 1
            if not os.path.exists(os.path.join(FEATURES_DIR, fname)):
                print(f"❌ CHANGELOG_FEATURE_LINKS のリンク先が実在しません: {FEATURES_DIR}/{fname}")
                errors += 1
                continue
            if f"../01_features/{fname}" not in body:
                print(f"❌ changelog {ver} セクションに ../01_features/{fname} へのリンクが無い")
                errors += 1
    print(f"   対応表エントリ = {len(CHANGELOG_FEATURE_LINKS)} 版 / リンク検査数 = {checked}")

    # 6. 更新履歴先頭行
    print("🔍 6. 更新履歴先頭行（02_update/README 表の先頭行 == changelog 最新版）を検証中...")
    first_ver = update_readme_first_version()
    print(f"   changelog 最新版 = {latest} / 更新履歴表の先頭行 = {first_ver}")
    if first_ver is None:
        print(f"❌ {UPDATE_README} に '| **vX.Y.Z** |' 形式のデータ行が見つかりません")
        errors += 1
    elif first_ver != latest:
        print(f"❌ 更新履歴表の先頭行（{first_ver}）が changelog 最新版（{latest}）と不一致")
        errors += 1

    # 7. 更新履歴の版集合
    print("🔍 7. 更新履歴の版集合（changelog の全版（major >= 2）が 02_update/README 表にある）を検証中...")
    in_table = update_readme_versions()
    targets = [v for v in changelog_versions() if int(v[1:].split(".")[0]) >= 2]
    missing_rows = [v for v in targets if v not in in_table]
    print(f"   changelog の対象版 = {len(targets)} 版 / README 表の版 = {len(in_table)} 版")
    if missing_rows:
        print(f"❌ {UPDATE_README} の表に行がない版: {', '.join(missing_rows)}")
        errors += 1

    print("")
    print("=== チェック結果 ===")
    print(f"問題数: {errors}")
    print("")
    if errors > 0:
        print("❌ 構造整合チェックに失敗しました")
        sys.exit(1)
    print("✅ 構造整合は問題ありません")
    sys.exit(0)


if __name__ == "__main__":
    main()
