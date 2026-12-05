#!/usr/bin/env bash
# List the Pages You Follow – cURL example
# Usage: OHSPOTTED_API_KEY=your-key bash list_companies.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://www.ohspotted.com/api/v1/targets" \
  -H "Authorization: Bearer ${OHSPOTTED_API_KEY}" \
  --data-urlencode kind=company \
  --data-urlencode limit=20
