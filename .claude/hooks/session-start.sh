#!/bin/bash
set -euo pipefail

# Only run in remote (Claude Code on the web) environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "$CLAUDE_PROJECT_DIR"

# Install dependencies using pnpm (idempotent, leverages cached container state)
pnpm install

# Build all packages so linters and tests can resolve cross-package references
pnpm build
