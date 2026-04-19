#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

cd "$ROOT_DIR"

usage() {
  cat <<EOF
Usage: ./cli/dev.sh <command>

Commands:
  up          全サービスを起動 (docker compose up -d)
  down        全サービスを停止
  restart     全サービスを再起動
  logs [svc]  ログを表示 (svc省略時は全サービス)
  build       全イメージをビルド
  ps          サービスの状態確認

  db:migrate  DBマイグレーションを実行 (alembic upgrade head)
  db:reset    DBを初期化 (down → up → migrate)

  backend:add <pkg>   backendにパッケージを追加 (uv add)
  backend:shell       backendコンテナでbashを起動
  backend:test        backendのテストを実行 (pytest)

  env:check   .envファイルの存在確認
EOF
}

case "${1:-}" in
  up)
    docker compose up -d
    ;;
  down)
    docker compose down
    ;;
  restart)
    docker compose restart
    ;;
  logs)
    docker compose logs -f "${2:-}"
    ;;
  build)
    docker compose build
    ;;
  ps)
    docker compose ps
    ;;
  db:migrate)
    docker compose exec backend uv run alembic upgrade head
    ;;
  db:reset)
    docker compose down -v
    docker compose up -d db
    sleep 3
    docker compose up -d
    sleep 3
    docker compose exec backend uv run alembic upgrade head
    ;;
  backend:add)
    shift
    docker compose exec backend uv add "$@"
    ;;
  backend:shell)
    docker compose exec backend bash
    ;;
  backend:test)
    docker compose exec backend uv run pytest "${@:2}"
    ;;
  env:check)
    if [[ ! -f "$ROOT_DIR/.env" ]]; then
      echo "ERROR: .env が存在しません。.env.example をコピーして作成してください:"
      echo "  cp .env.example .env"
      exit 1
    fi
    echo ".env OK"
    ;;
  *)
    usage
    exit 1
    ;;
esac
