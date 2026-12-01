#!/usr/bin/env bash
# Starts the demo: the database, then Bridge built from the sources, at
# http://localhost:8080. Arguments go to Bridge, for example --server.port=8081.
set -euo pipefail
cd "$(dirname "$0")/.."

[ -f .env ] || cp .env.example .env
docker compose up -d --wait db

echo "Building Bridge. The first build downloads its dependencies and takes a few minutes."
./mvnw -q -B -DskipTests package
exec java -jar target/bridge.jar "$@"
