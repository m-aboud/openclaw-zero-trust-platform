# Least-privilege Vault policy for secure-api.
# The service can read only its own application config and request dynamic DB credentials.

path "kv/data/openclaw/secure-api" {
  capabilities = ["read"]
}

path "database/creds/secure-api-readwrite" {
  capabilities = ["read"]
}
