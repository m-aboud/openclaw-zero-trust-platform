# Credential Rotation Strategy

## Dynamic Credentials

Vault database credentials rotate naturally because every credential is generated with a TTL.

Recommended values:

| Environment | TTL | Max TTL |
|---|---:|---:|
| dev | 30m | 4h |
| staging | 15m | 1h |
| production | 10m | 30m |

## Static Secret Rotation

For secrets that cannot be dynamic:

1. Generate new value.
2. Write to Vault KV path.
3. Roll application pods.
4. Verify application health.
5. Revoke or disable old value.
6. Export evidence for audit.

## Emergency Revocation

```bash
vault lease revoke -prefix database/creds/secure-api-readwrite
kubectl -n openclaw-zero-trust rollout restart deploy/secure-api
```

## Audit Evidence

Collect:

- Rotation timestamp
- Vault path
- Operator identity
- Change ticket
- Health check result
- Lease revocation output
