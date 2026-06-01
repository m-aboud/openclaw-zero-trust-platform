#!/usr/bin/env bash
set -euo pipefail

kubectl create namespace vault --dry-run=client -o yaml | kubectl apply -f -
helm repo add hashicorp https://helm.releases.hashicorp.com
helm repo update
helm upgrade --install vault hashicorp/vault \
  --namespace vault \
  --set "server.dev.enabled=true" \
  --set "injector.enabled=true"

kubectl -n vault rollout status deploy/vault-agent-injector --timeout=180s
