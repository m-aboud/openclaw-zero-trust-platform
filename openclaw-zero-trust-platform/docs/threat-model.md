# Threat Model

## Assets

- Vault root token and unseal keys
- Kubernetes service account tokens
- Dynamic database credentials
- Cloud IAM roles
- Application secrets
- Audit logs

## Trust Boundaries

1. GitHub Actions to cloud IAM through OIDC
2. Kubernetes workload to Vault through Kubernetes auth
3. Vault to database through dynamic secrets engine
4. Application to database using scoped credentials

## Abuse Cases

### Compromised CI/CD Pipeline

Mitigations:

- OIDC-based access instead of static cloud keys
- Branch protection and manual approvals for production
- Terraform plan review before apply
- Secret scanning in CI

### Compromised Application Pod

Mitigations:

- Short-lived Vault token
- Scoped Vault policy
- NetworkPolicy limits egress
- Read-only root filesystem
- Dropped Linux capabilities

### Accidental Over-Permissioning

Mitigations:

- Policy-as-code review
- Minimal IAM role
- Dedicated service account per workload
- Separate dev and prod overlays

## Detection

Alert on:

- Sudden spike in Vault secret reads
- Reads from unexpected namespaces
- Vault policy changes outside change window
- Failed authentication attempts
- Database credentials requested outside normal deployment windows
