#!/usr/bin/env bash
# Create a test for tests.sh: <tests folder>/<name>.argv.
set -euo pipefail

TESTS_DIR="${TESTS_DIR:-./tests}"
TESTS_DIR="${TESTS_DIR%/}"

usage() {
    cat <<'USAGE'
Usage: new-test.sh <name> [arg...]

Writes tests/<name>.argv with one arg per line, or "run" when there are none.

  new-test.sh greets                      the project's "bin" file
  new-test.sh greets_ana run -- Ana       the "bin" file with an argument
  new-test.sh cat/notes example cat a.txt
  new-test.sh tool run lib/tool.krb

Environment: TESTS_DIR (default: ./tests)
USAGE
}

case "${1:-}" in
    -h | --help)
        usage
        exit 0
        ;;
    "" | -*)
        usage >&2
        exit 64
        ;;
esac

# A path such as tests/greets.argv, from tab completion, names the same test.
name="${1#./}"
name="${name#"${TESTS_DIR#./}"/}"
name="${name#"$TESTS_DIR"/}"
name="${name%.argv}"
shift

[[ $# -gt 0 ]] || set -- run

argv_file="$TESTS_DIR/$name.argv"

if [[ -e "$argv_file" ]]; then
    echo "error: '$argv_file' already exists" >&2
    exit 1
fi

mkdir -p "$(dirname "$argv_file")"
printf '%s\n' "$@" >"$argv_file"

in_file="$TESTS_DIR/$name.in"

if [[ -e "$in_file" ]]; then
    echo "error: '$in_file' already exists" >&2
    exit 1
fi

printf '\n' >"$in_file"

echo "created $argv_file and $in_file"
