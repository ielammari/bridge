#!/usr/bin/env bash
# Regenerates schema.sql. Both migration chains are applied to empty databases
# in a throwaway container, and the file is written only when the two agree.
# Needs only Docker.
set -euo pipefail
image=postgres:16.14

if [ "${1:-}" != --inside ]; then
	cd "$(dirname "$0")/.."
	out=$(mktemp)
	trap 'rm -f "$out"' EXIT
	docker run --rm --user postgres \
		-v "$PWD/src/main/resources/db:/db:ro" \
		-v "$PWD/scripts/schema.sh:/schema.sh:ro" \
		"$image" bash /schema.sh --inside > "$out"
	cat "$out" > schema.sql
	echo "schema.sql: $(grep -c '^CREATE TABLE' schema.sql) tables"
	exit
fi

# Inside the container, as the postgres user.
export PGDATA=/tmp/data PGOPTIONS='-c client_min_messages=warning'
initdb --auth=trust > /dev/null
pg_ctl --wait --log=/tmp/server.log --options="-c listen_addresses=''" start > /dev/null

# Applies one chain in version order, each migration in its own transaction.
migrate() {
	createdb "$1"
	for file in $(ls /db/"$1"/V*__*.sql | sort -V); do
		psql --quiet --no-psqlrc --set=ON_ERROR_STOP=1 --single-transaction \
			--dbname="$1" --file="$file" > /dev/null
	done
}

# The schema without session settings, ownership, grants or the empty comment
# pg_dump writes for the public schema.
dump() {
	pg_dump --schema-only --no-owner --no-privileges --dbname="$1" \
		| grep -v -E "^(--|SET |SELECT pg_catalog\.set_config|\\\\(un)?restrict|COMMENT ON SCHEMA public IS '';)" \
		| cat -s
}

migrate migration
migrate prod
dump migration > /tmp/migration.sql
dump prod > /tmp/prod.sql

if ! diff -u --label db/migration --label db/prod /tmp/migration.sql /tmp/prod.sql >&2; then
	echo "db/prod builds a different schema from db/migration; schema.sql is unchanged." >&2
	exit 1
fi

cat <<'HEADER'
-- The current database schema.
--
-- Read this to learn the shape of the data. Do not edit it, and do not run
-- it: Flyway owns the schema through src/main/resources/db/migration, and
-- this file is regenerated from a database those migrations produced.

HEADER
cat /tmp/migration.sql
