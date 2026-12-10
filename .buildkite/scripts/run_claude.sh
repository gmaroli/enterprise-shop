#!/usr/bin/env bash

set -euo pipefail

echo "Claude review would run here"

BASE_BRANCH="${BUILDKITE_PULL_REQUEST_BASE_BRANCH:-main}"
git fetch --quiet origin "$BASE_BRANCH"
git diff "origin/${BASE_BRANCH}...HEAD" > pr.diff

echo "Diff has $(wc -l < pr.diff) lines"

if [ -z "${ANTHROPIC_API_KEY:-}" ]; then
  echo "No ANTHROPIC_API_KEY, so the review is skipped."
  exit 0
fi