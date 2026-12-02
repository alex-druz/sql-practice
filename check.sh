#!/usr/bin/env bash
# Checks the SQL tasks: builds the database from scratch, runs every query
# that has an expected result in expected/ and compares the two.
#
# Local run:  ./check.sh            (uses the database wallet_practice)
# In CI the connection comes from PGHOST / PGUSER / PGPASSWORD / PGDATABASE.

set -euo pipefail

export PGDATABASE="${PGDATABASE:-wallet_practice}"
PSQL=(psql -X -q -v ON_ERROR_STOP=1)

echo "Building the database $PGDATABASE from schema.sql and seed.sql"
"${PSQL[@]}" -c "SET client_min_messages = warning" -f schema.sql -f seed.sql

passed=0
failed=0

for expected in expected/*.csv; do
    name=$(basename "$expected" .csv)
    query="queries/$name.sql"

    # --csv prints the result as CSV with a header, the same format as the expected file
    actual=$("${PSQL[@]}" --csv -f "$query")

    if diff -u "$expected" <(echo "$actual") > /dev/null; then
        echo "PASS  $name"
        passed=$((passed + 1))
    else
        echo "FAIL  $name"
        diff -u --label expected --label actual "$expected" <(echo "$actual") || true
        failed=$((failed + 1))
    fi
done

echo
echo "$passed passed, $failed failed"
[ "$failed" -eq 0 ]
