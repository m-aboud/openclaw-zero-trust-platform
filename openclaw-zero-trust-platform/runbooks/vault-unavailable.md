# Runbook: Vault Unavailable

## Symptoms

- Pods stuck waiting for Vault Agent injection
- 5xx responses from Vault
- Application cannot refresh credentials
- Secret lease renewal failures

## Checks

```bash
kubectl -n vault get pods
kubectl -n vault logs statefulset/vault
kubectl -n vault get events --sort-by=.lastTimestamp
```

## Recovery

1. Confirm Vault quorum and seal status.
2. Check storage backend health.
3. Confirm network connectivity from application namespace.
4. Restart Vault injector if injection is failing.
5. Extend application credential TTL only through approved emergency change.

## Prevention

- Run Vault in HA mode.
- Enable auto-unseal.
- Monitor seal status, leader election, and audit log delivery.
