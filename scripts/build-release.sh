#!/usr/bin/env bash
set -euo pipefail

: "${TARGET:?TARGET is required}"

if [[ "$TARGET" == *"musl"* ]]; then
  if command -v cross >/dev/null 2>&1; then
    cross build --release --locked --target "$TARGET"
  else
    cargo build --release --locked --target "$TARGET"
  fi
else
  cargo build --release --locked --target "$TARGET"
fi
