#!/usr/bin/env bash
set -euo pipefail
for cmd in kind kubectl docker; do
  command -v "$cmd" >/dev/null || { echo "Missing dependency: $cmd" >&2; exit 1; }
done
if ! kind get clusters | grep -Fxq platform; then
  kind create cluster --name platform
fi
ctx=kind-platform
kubectl --context "$ctx" create namespace argocd --dry-run=client -o yaml | kubectl --context "$ctx" apply -f -
kubectl --context "$ctx" apply -n argocd --server-side -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
kubectl --context "$ctx" -n argocd rollout status deployment/argocd-server --timeout=300s
kubectl --context "$ctx" apply -f bootstrap/root-app.yaml
echo "Bootstrap submitted. Inspect applications with kubectl --context $ctx -n argocd get applications."
