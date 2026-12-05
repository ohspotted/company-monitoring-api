#!/usr/bin/env bash
# Plan and Remaining Credits – cURL example
# Usage: OHSPOTTED_API_KEY=your-key bash usage.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://www.ohspotted.com/api/v1/usage" \
  -H "Authorization: Bearer ${OHSPOTTED_API_KEY}"
