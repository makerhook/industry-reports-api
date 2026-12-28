#!/usr/bin/env bash
# List Report Types – cURL example
# Usage: bash list_report_types.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.makerhook.com/v1/report-types"
