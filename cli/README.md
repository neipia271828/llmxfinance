# CLI

複雑なシェル操作は `cli/` のスクリプトに集約しています。
新しいCLIを追加したらこのファイルに追記すること。

---

## `dev.sh` — 開発環境管理

```bash
./cli/dev.sh <command>
```

| コマンド | 説明 |
| --- | --- |
| `up` | 全サービスを起動 |
| `down` | 全サービスを停止 |
| `restart` | 全サービスを再起動 |
| `logs [svc]` | ログを表示（svc省略時は全サービス） |
| `build` | 全イメージをビルド |
| `ps` | サービスの状態確認 |
| `db:migrate` | DBマイグレーションを実行 |
| `db:reset` | DBを初期化（down → up → migrate） |
| `backend:add <pkg>` | backendにパッケージを追加（uv add） |
| `backend:shell` | backendコンテナでbashを起動 |
| `backend:test` | backendのテストを実行（pytest） |
| `env:check` | .envファイルの存在確認 |
