#!/bin/bash

# Tests for bump_composer_json_version. Needs php and jq; uses composer to
# confirm the result when it is installed. Needs no other projects on disk.

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/bin/lib/platform-utils.sh"
source "$ROOT/bin/lib/general-functions.sh"

WORK="$(mktemp -d)"
PASSED=0
FAILED=0

# check <label> <condition result yes|no>
check() {
    if [ "$2" = "yes" ]; then
        PASSED=$((PASSED + 1))
        echo "ok      $1"
    else
        FAILED=$((FAILED + 1))
        echo "FAILED  $1"
    fi
}

# project <name> : creates a project with composer.json at 1.0.0 and a lock
# file holding the given content hash, and prints its path.
project() {
    local dir="$WORK/$1"

    mkdir -p "$dir"
    printf '{\n  "name": "dream-encode/demo",\n  "version": "1.0.0",\n  "repositories": [ { "type": "path", "url": "F:/Somewhere/utils" } ],\n  "require": { "php": ">=8.2" },\n  "config": { "platform": { "php": "8.2" } }\n}\n' > "$dir/composer.json"
    printf '{\n    "_readme": [ "x" ],\n    "content-hash": "%s",\n    "packages": [],\n    "packages-dev": [],\n    "aliases": [],\n    "minimum-stability": "stable",\n    "stability-flags": {},\n    "prefer-stable": false,\n    "prefer-lowest": false,\n    "platform": {},\n    "platform-dev": {},\n    "plugin-api-version": "2.6.0"\n}\n' "$2" > "$dir/composer.lock"
    echo "$dir"
}

lock_hash() {
    jq -r '."content-hash"' composer.lock
}

D="$(project current 0)"
cd "$D" || exit 1
sed -i.bak -E "s/(\"content-hash\": \")[0-9a-f]+\"/\1$(composer_content_hash)\"/" composer.lock && rm -f composer.lock.bak
cp composer.lock before.lock
bump_composer_json_version 1.0.1

check "composer.json gets the new version" "$( [ "$(jq -r .version composer.json)" = "1.0.1" ] && echo yes || echo no )"
check "a current lock file gets the new content hash" "$( [ "$(lock_hash)" = "$(composer_content_hash)" ] && [ "$(lock_hash)" != "$(jq -r '."content-hash"' before.lock)" ] && echo yes || echo no )"
check "only the content-hash line of the lock file changes" "$( [ "$(diff before.lock composer.lock | grep -c '^[<>]')" = "2" ] && echo yes || echo no )"

if command -v composer >/dev/null 2>&1; then
    check "composer reports the lock file as current" "$( composer validate --no-check-publish --no-check-all 2>&1 | grep -q 'not up to date' && echo no || echo yes )"
fi

D="$(project stale 0123456789abcdef0123456789abcdef)"
cd "$D" || exit 1
bump_composer_json_version 1.0.1

check "an out-of-date lock file is left as it is" "$( [ "$(lock_hash)" = "0123456789abcdef0123456789abcdef" ] && echo yes || echo no )"

D="$WORK/no-lock"
mkdir -p "$D"
cd "$D" || exit 1
printf '{ "name": "dream-encode/demo", "version": "1.0.0" }\n' > composer.json
bump_composer_json_version 2.0.0

check "a project without a lock file gets the new version" "$( [ "$(jq -r .version composer.json)" = "2.0.0" ] && [ ! -f composer.lock ] && echo yes || echo no )"

cd "$ROOT" || exit 1
rm -rf "${WORK:?}"

echo ""
echo "Passed: $PASSED  Failed: $FAILED"

[ "$FAILED" -eq 0 ]
