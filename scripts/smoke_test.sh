#!/usr/bin/env bash
# Smoke test: wait until the MindBridge API answers on /api/health.
# Usage: scripts/smoke_test.sh [base_url] [max_attempts]
set -euo pipefail

BASE_URL="${1:-http://localhost:8000}"
MAX_ATTEMPTS="${2:-20}"

for attempt in $(seq 1 "$MAX_ATTEMPTS"); do
  if curl --fail --silent --show-error "$BASE_URL/api/health" > /dev/null; then
    echo "Smoke test passed after $attempt attempt(s): $BASE_URL/api/health is healthy"
    exit 0
  fi
  echo "Attempt $attempt/$MAX_ATTEMPTS: not ready yet, waiting 2 s"
  sleep 2
done

echo "Smoke test FAILED: $BASE_URL/api/health did not respond" >&2
exit 1
