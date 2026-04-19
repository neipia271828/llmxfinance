# dev-log

開発履歴を記録するディレクトリ。PRごとに1ファイル作成する。

## ファイル命名規則

```
YYYY-MM-DD_<short-description>.md
```

例: `2026-04-20_setup-docker.md`

## フォーマット

```markdown
# YYYY-MM-DD: タイトル

## 概要
何をしたか1-2文で。

## 変更内容
- 変更点1
- 変更点2

## セキュリティチェック
- [ ] 入力バリデーション確認
- [ ] APIキー露出なし
- [ ] ルールベースフィルタ適用確認

## PR
https://github.com/neipi272828/llmxfinance/pull/XXX
```
