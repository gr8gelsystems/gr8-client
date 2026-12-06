#!/bin/bash
# Republish CLIENT DIRECT ORDER EAST to gr8gelsystems/gr8-client at /east/ (never the west placeholder)
set -e; cd /workspace/gr8-client-pages
rm -rf east && mkdir east && cp -a /workspace/gr8-order-app/site-client/east/. east/
git add -A && git commit -qm "Update client east app" || true
git push -q origin main && echo "Pushed. Live URL: https://gr8gelsystems.github.io/gr8-client/east/"
