# Runbook: Secret Leak Response

## Severity

Treat leaked production credentials as **SEV-1** until proven otherwise.

## Immediate Actions

1. Identify secret type and scope.
2. Revoke affected Vault lease or rotate KV secret.
3. Restart impacted workloads.
4. Review Vault audit logs for unauthorized access.
5. Review application logs for abnormal activity.
6. Update the incident timeline.

## Dynamic Database Credential Revocation

```bash
vault lease revoke -prefix database/creds/secure-api-readwrite
```

## Kubernetes Rollout

```bash
kubectl -n openclaw-zero-trust rollout restart deploy/secure-api
kubectl -n openclaw-zero-trust rollout status deploy/secure-api
```

## Communication

- Notify security lead.
- Notify application owner.
- Open incident bridge for production impact.
- Preserve evidence before cleanup.

## Closure Criteria

- Secret rotated or revoked.
- No unauthorized access detected or impact documented.
- Service healthy.
- Postmortem completed.
