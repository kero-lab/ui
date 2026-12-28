#!/usr/bin/env bash
# Every check a change must pass before it is added. CI and the test machine for contributors' changes run this same script.
set -euo pipefail
cd "$(dirname "$0")/../.."
step() { printf '\n== %s\n' "$1"; }

step 'Install packages'
bun install --ignore-scripts
step 'Typecheck'
bun run typecheck
step 'Tests'
bun run test:unit --run
step 'All checks passed'
