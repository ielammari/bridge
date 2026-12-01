#!/usr/bin/env bash
# Development mode: the database, the API at http://localhost:8080, and the
# interface at http://localhost:5173, which shows each change on save.
# Ctrl+C stops the API and the interface together.
set -euo pipefail
cd "$(dirname "$0")/.."

[ -f .env ] || cp .env.example .env
docker compose up -d --wait db

# The interface runs on the Node version the build pins, kept in target/node.
if [ ! -x target/node/node ]; then
	./mvnw -q -B frontend:install-node-and-npm@install-node-and-npm
fi
export PATH="$PWD/target/node:$PATH"

./mvnw -q -B spring-boot:run &
api=$!
trap 'kill "$api" 2>/dev/null || true' EXIT

cd src/main/frontend
npm ci
npm run dev
