#!/usr/bin/env bash
# List the Newest Reports of a Sector – cURL example
# Usage: bash sector_reports.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.makerhook.com/v1/reports" \
  --data-urlencode sector=numerique-telecoms \
  --data-urlencode sort=newest \
  --data-urlencode per_page=10
