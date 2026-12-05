#!/usr/bin/env bash
# Pause, Mute or Mark as Seen – cURL example
# Usage: OHSPOTTED_API_KEY=your-key bash update_company.sh
set -euo pipefail

curl -sS --fail-with-body -X PATCH "https://www.ohspotted.com/api/v1/targets/5c1f2f7e-8f0b-4c7e-9a4d-0e51c1a6d2f1" \
  -H "Authorization: Bearer ${OHSPOTTED_API_KEY}" \
  -H "Content-Type: application/json" \
  --data '{"muted": true}'
