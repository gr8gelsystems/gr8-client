#!/bin/bash
# Republish CLIENT DIRECT ORDER EAST to gr8gelsystems/gr8-client at /east/ (never the west placeholder)
set -e; cd /workspace/gr8-client-pages
# Safety: never publish a build whose direct-send WEBAPP_URL is still the placeholder
if [ -e /workspace/gr8-order-app/site-client/east/NOT-FOR-PUBLISHING-WEBAPP-URL-NOT-SET.txt ] || grep -q 'PASTE_DEPLOYMENT_ID_HERE' /workspace/gr8-order-app/site-client/east/index.html; then
  echo "REFUSING to publish: WEBAPP_URL is not set in /workspace/gr8-order-app/tools/client_config.json (rebuild after setting it)." >&2; exit 1
fi
rm -rf east && mkdir east && cp -a /workspace/gr8-order-app/site-client/east/. east/
git add -A && git commit -qm "Update client east app" || true
git push -q origin main && echo "Pushed. Live URL: https://gr8gelsystems.github.io/gr8-client/east/"
