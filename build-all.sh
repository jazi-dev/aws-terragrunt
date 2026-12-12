#!/usr/bin/env bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Terragrunt bootstraps the shared S3 backend and applies all environments.
terragrunt run --all \
  --working-dir "${PROJECT_DIR}/live" \
  --backend-bootstrap \
  --no-auto-approve \
  -- apply
