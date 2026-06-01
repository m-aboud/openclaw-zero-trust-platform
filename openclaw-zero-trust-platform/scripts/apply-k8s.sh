#!/usr/bin/env bash
set -euo pipefail

kubectl apply -k k8s/overlays/dev
kubectl -n openclaw-zero-trust rollout status deploy/secure-api --timeout=180s
