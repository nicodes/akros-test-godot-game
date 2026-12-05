#!/usr/bin/env bash
set -euo pipefail

if [[ ${1:-} == --suite ]]; then
  suite_home=$(mktemp -d)
  trap 'rm -rf -- "$suite_home"' EXIT
  mkdir -p "$suite_home/data" "$suite_home/config" "$suite_home/cache"
  XDG_DATA_HOME="$suite_home/data" XDG_CONFIG_HOME="$suite_home/config" \
    XDG_CACHE_HOME="$suite_home/cache" godot --headless --path . --script tests/smoke.gd -- "$2"
  exit
fi

selection=$(akros godot shard "${SHARD:-1}/${SHARDS:-1}" \
  test-default-scene test-project-name test-renderer test-root-name \
  test-root-type test-title test-title-parent test-title-visible)
printf '%s\n' "$selection" | xargs -P "${GODOT_TEST_WORKERS:-4}" -n1 bash tests/shards.sh --suite
