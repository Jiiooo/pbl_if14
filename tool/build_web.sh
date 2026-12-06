#!/usr/bin/env bash
# Build the web app and inject the Google Maps key into the build output only.
# Usage: MAPS_API_KEY=... tool/build_web.sh
set -euo pipefail
cd "$(dirname "$0")/.."
: "${MAPS_API_KEY:?Set MAPS_API_KEY before building for web}"
if [[ ! "$MAPS_API_KEY" =~ ^[A-Za-z0-9_-]+$ ]]; then
  echo "MAPS_API_KEY contains unexpected characters" >&2
  exit 1
fi
flutter build web "$@"
sed -i.bak "s/__MAPS_API_KEY__/${MAPS_API_KEY}/g" build/web/index.html
rm build/web/index.html.bak
