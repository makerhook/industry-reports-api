#!/usr/bin/env bash
# List Sectors and Sub-Sectors – cURL example
# Usage: bash list_sectors.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.makerhook.com/v1/sectors"
