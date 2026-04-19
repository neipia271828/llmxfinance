
# llmxfinance — AI Investment App

## INSTRUCT

- 開発は github.com/neipi272828/llmxfinance で行うこと
- 開発が終わったら PR と dev-log を作り neipia271828 にレビューを投げること
- 依存関係の管理は Docker で行うこと（コンテナ外に直接パッケージをインストールしない）
- Python のバージョン管理・パッケージ管理は `uv` を使うこと（`pip` / `poetry` は使わない）
- 複雑なシェル操作は `cli/` にCLIスクリプトを作成して簡単に実行できるようにすること
- 作成したCLIは必ず `cli/README.md` に追記すること
- セキュリティチェックを常に行うこと（特に API キー・ユーザー入力・金融ロジック）

## Project Overview

安全に使えるAI投資アプリ。LLMによる投資判断・ポートフォリオ生成・アルゴ取引を、
独自のセキュリティ/ルールベース保護機能で安全に提供する。

## Tech Stack

| Layer | Technology |
|---|---|
| Frontend | Next.js + TypeScript + Tailwind CSS |
| Backend | Python + FastAPI |
| LLM | Claude API (claude-sonnet-4-6) |
| Auth | JWT + TOTP (2FA) |
| Queue | Celery + Redis |
| Backtesting | VectorBT |
| Deploy | Docker Compose / GitHub Actions |

## Key Security Rules

- セキュリティーに関する実装は必ずthe-security-guide.mdを参照すること
- ユーザー入力は必ずPydanticスキーマで検証してからLLMに渡すこと
- API キーは環境変数で管理し、フロントエンドに絶対に露出させないこと
- プロンプトインジェクション対策としてシステムプロンプトのロールを固定すること
- 投資判断はルールベースフィルタ（最大損失率・集中投資禁止）をLLMの後段に必ず配置すること

## Available Agents (.claude/agents/)

| Agent | Use when |
|---|---|
| planner | 新機能の実装計画を立てるとき |
| architect | システム設計・DB設計の意思決定 |
| security-reviewer | 認証・APIキー・金融ロジックのレビュー |
| python-reviewer | FastAPI / Pythonコードのレビュー |
| typescript-reviewer | Next.js / TypeScriptコードのレビュー |
| code-reviewer | 一般的なコードレビュー |
| tdd-guide | テスト駆動開発のワークフロー |
| database-reviewer | DBクエリ・マイグレーションのレビュー |
| build-error-resolver | ビルドエラーの修正 |

## Available Skills (.claude/skills/)

**開発基盤**: `tdd-workflow`, `backend-patterns`, `frontend-patterns`, `api-design`, `search-first`, `database-migrations`

**言語**: `python-patterns`, `python-testing`, `nextjs-turbopack`

**セキュリティ**: `security-review`, `security-scan`, `llm-trading-agent-security`

**テスト**: `e2e-testing`, `eval-harness`, `verification-loop`, `ai-regression-testing`

**LLM/インフラ**: `claude-api`, `cost-aware-llm-pipeline`, `deployment-patterns`, `docker-patterns`

## Workflow

1. 実装前に `search-first` スキルで既存資産を調査すること
2. TDDで実装（`tdd-workflow`）
3. コミット前に `security-review` を実行
4. PR作成 → neipia271828にレビュー依頼 → dev-logに記録
