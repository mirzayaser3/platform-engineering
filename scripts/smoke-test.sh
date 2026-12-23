#!/usr/bin/env bash
set -euo pipefail
ctx=kind-platform
kubectl --context "$ctx" -n default rollout status deployment/nginx --timeout=180s
log=$(mktemp)
kubectl --context "$ctx" -n default port-forward svc/nginx-service 18081:80 >"$log" 2>&1 &
pid=$!
trap 'kill "$pid" 2>/dev/null || true; rm -f "$log"' EXIT
for i in {1..30}; do
  if ! kill -0 "$pid" 2>/dev/null; then cat "$log"; exit 1; fi
  if grep -q 'Forwarding from' "$log" && curl --fail --silent --max-time 2 http://127.0.0.1:18081/ >/dev/null; then
    echo "NGINX HTTP smoke test passed"
    exit 0
  fi
  sleep 1
done
cat "$log"
exit 1
