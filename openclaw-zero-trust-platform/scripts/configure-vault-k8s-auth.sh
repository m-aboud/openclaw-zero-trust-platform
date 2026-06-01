#!/usr/bin/env bash
set -euo pipefail

VAULT_NS="vault"
TOKEN_REVIEW_JWT=$(kubectl -n "${VAULT_NS}" exec vault-0 -- cat /var/run/secrets/kubernetes.io/serviceaccount/token)
KUBE_HOST="https://kubernetes.default.svc"
KUBE_CA_CERT=$(kubectl -n "${VAULT_NS}" exec vault-0 -- cat /var/run/secrets/kubernetes.io/serviceaccount/ca.crt)

kubectl -n "${VAULT_NS}" exec vault-0 -- vault auth enable kubernetes || true
kubectl -n "${VAULT_NS}" exec vault-0 -- vault write auth/kubernetes/config \
  token_reviewer_jwt="${TOKEN_REVIEW_JWT}" \
  kubernetes_host="${KUBE_HOST}" \
  kubernetes_ca_cert="${KUBE_CA_CERT}"

kubectl -n "${VAULT_NS}" cp vault/policies/secure-api.hcl vault-0:/tmp/secure-api.hcl
kubectl -n "${VAULT_NS}" exec vault-0 -- vault policy write secure-api /tmp/secure-api.hcl
kubectl -n "${VAULT_NS}" exec vault-0 -- vault write auth/kubernetes/role/secure-api \
  bound_service_account_names=secure-api \
  bound_service_account_namespaces=openclaw-zero-trust \
  policies=secure-api \
  ttl=15m \
  max_ttl=1h
