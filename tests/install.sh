#!/bin/sh
set -eu
dir=$(mktemp -d "${TMPDIR:-/tmp}/tuna-test-install.XXXXXX")
trap 'rm -rf "$dir"' EXIT
failures=0

fail() {
  echo "test-install: $case: $1" >&2
  failures=$((failures + 1))
}

run() {
  set +e
  "$@" > "$dir/out" 2>&1
  status=$?
  set -e
}

expect_status() {
  [ "$status" = "$1" ] || fail "status $status, not $1; printed: $(cat "$dir/out")"
}

expect() {
  grep -qF -- "$1" "$dir/out" || fail "no \"$1\" in: $(cat "$dir/out")"
}

# A PATH of only these, so every tool install.sh looks for is missing.
mkdir "$dir/bare"
for tool in mktemp rm cat; do
  ln -s "$(command -v "$tool")" "$dir/bare/$tool"
done

case="install.sh without curl, tar, uname or a SHA-256 tool"
run env HOME="$dir/home" PATH="$dir/bare" /bin/sh install.sh
expect_status 1
expect "Installing Tuna needs curl, tar, uname, sha256sum or shasum."
[ ! -e "$dir/home" ] || fail "install.sh made $dir/home"

case="install.sh --build without git, make or scheme"
run env -u SCHEME HOME="$dir/home" PATH="$dir/bare" /bin/sh install.sh --build
expect_status 1
expect "Installing Tuna needs git, make, threaded Chez Scheme 10.4.1 or later (set SCHEME to it or put scheme or chez on PATH)."
[ ! -e "$dir/home" ] || fail "install.sh made $dir/home"

case="install.sh refuses an argument it does not know"
run env HOME="$dir/home" PATH="$dir/bare" /bin/sh install.sh 3
expect_status 2
expect "Usage: install.sh [--build]"

[ "$failures" = 0 ] || exit 1
echo "test-install: ok"
