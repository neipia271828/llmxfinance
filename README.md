# llmxfinance

安全に使えるAI投資アプリ。LLMによる投資判断・ポートフォリオ生成・アルゴ取引を、独自のセキュリティ/ルールベース保護機能で安全に提供する。

## セットアップ

```bash
cp .env.example .env
# .env を編集して各APIキーを設定

./cli/dev.sh up
./cli/dev.sh db:migrate
```

## CLI

詳細は [`cli/README.md`](cli/README.md) を参照。

## 技術スタック

| Layer | Technology |
| --- | --- |
| Frontend | Next.js + TypeScript + Tailwind CSS |
| Backend | Python 3.12 + FastAPI + uv |
| LLM | Claude API (claude-sonnet-4-6) |
| DB | PostgreSQL 16 + SQLAlchemy + Alembic |
| Queue | Celery + Redis |
| Deploy | Docker Compose / GitHub Actions |

## 開発フロー

1. `search-first` スキルで既存資産を調査
2. TDDで実装
3. コミット前に `security-review` を実行
4. PR作成 → neipia271828にレビュー依頼 → `dev-log/` に記録
