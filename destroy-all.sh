#!/usr/bin/env bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Destroy managed resources while retaining the shared remote-state bucket.
terragrunt run --all \
  --working-dir "${PROJECT_DIR}/live" \
  --no-auto-approve \
  -- destroy
