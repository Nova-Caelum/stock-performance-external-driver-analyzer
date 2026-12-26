#!/usr/bin/env bash
# The full tests, as GitHub runs them before a merge (.github/workflows/tests.yml).
set -euo pipefail
cd "$(dirname "$0")/.."
# Only the specs that need no market data: GitHub must not depend on Yahoo. Run `corepack pnpm test` for all of them.
corepack pnpm install --frozen-lockfile
corepack pnpm exec playwright install --with-deps chromium
corepack pnpm typecheck
corepack pnpm build
corepack pnpm exec playwright test cost-controls selection secrets
