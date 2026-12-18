#!/usr/bin/env bash
# Fincaraíz Property API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./property.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/fincaraiz/property" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.fincaraiz.com.co/apartamento-en-venta-en-loma-del-esmeraldal-envigado/194448665
