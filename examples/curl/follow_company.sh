#!/usr/bin/env bash
# Follow a Company Page – cURL example
# Usage: OHSPOTTED_API_KEY=your-key bash follow_company.sh
set -euo pipefail

curl -sS --fail-with-body -X POST "https://www.ohspotted.com/api/v1/targets" \
  -H "Authorization: Bearer ${OHSPOTTED_API_KEY}" \
  -H "Content-Type: application/json" \
  --data '{"url": "https://www.linkedin.com/company/microsoft"}' \
  -o follow-company.png

echo "Saved follow-company.png"
