#!/usr/bin/env sh
# Runs every test file: sh tests/run.sh [path to bqn]
# alone_test.bqn fails on purpose, so there it checks that the exit code is 1

bqn="${1:-bqn}"
cd "$(dirname "$0")/.." || exit 1
status=0

for file in tests/*_test.bqn tests/*/*_test.bqn; do
  [ "$file" = tests/alone_test.bqn ] && continue
  echo "$file"
  "$bqn" unittest.bqn "$file" || status=1
done

echo "tests/alone_test.bqn (fails on purpose)"
"$bqn" unittest.bqn tests/alone_test.bqn
[ $? -eq 1 ] || { echo "the exit code should be 1"; status=1; }

exit $status
