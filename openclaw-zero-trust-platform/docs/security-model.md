# Security Model

## Goals

The platform is designed to remove static secrets from Git, CI/CD logs, and Kubernetes manifests while allowing workloads to retrieve only the credentials they are authorized to use.

## Controls

### Identity-Based Access

- Kubernetes service account `secure-api` is the workload identity.
- Vault Kubernetes auth maps that service account to the `secure-api` Vault role.
- Cloud IAM role uses OIDC federation and can only be assumed by the matching namespace and service account.

### Least Privilege

- The application can read only its own Vault paths.
- It cannot list or read secrets belonging to other services.
- Kubernetes RBAC grants only configmap read access.
- IAM policy explicitly denies privilege escalation actions.

### Short-Lived Credentials

- Vault issues database credentials with TTL.
- Credentials expire automatically.
- Compromised credentials can be revoked centrally.

### Auditability

- Vault audit devices should be enabled in production.
- Secret reads, writes, and authentication attempts should be forwarded to a SIEM.
- Rotation scripts preserve timestamp evidence.

## Threats Reduced

| Threat | Control |
|---|---|
| Secret leaked in Git | No static secrets in source control |
| Stolen pod token | Bound Vault role and short TTL |
| Lateral movement | NetworkPolicy and scoped Vault policy |
| Privilege escalation | IAM deny statements and RBAC minimization |
| Unknown secret usage | Vault audit logs |

## Production Recommendations

- Enable Vault auto-unseal using AWS KMS, Azure Key Vault, or GCP KMS.
- Run Vault in HA mode.
- Use private endpoints and restricted network paths.
- Store Vault audit logs in immutable storage.
- Integrate with SIEM and alert on unusual secret access.
