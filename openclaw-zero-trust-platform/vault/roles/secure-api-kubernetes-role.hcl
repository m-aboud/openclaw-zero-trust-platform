# Vault Kubernetes auth role.
# Binds one Kubernetes service account to one Vault policy.

vault write auth/kubernetes/role/secure-api \
  bound_service_account_names=secure-api \
  bound_service_account_namespaces=openclaw-zero-trust \
  policies=secure-api \
  ttl=15m \
  max_ttl=1h
