# OpenClaw Zero-Trust Platform

Production-grade reference implementation for **secrets management, least-privilege IAM, scoped credentials, credential rotation, and Kubernetes workload identity**.

This repo is designed to demonstrate the exact experience requested in senior infrastructure / platform engineering screenings:

- Implemented and operated secrets management using **HashiCorp Vault**
- Designed least-privilege access controls using **IAM, Kubernetes RBAC, service accounts, and scoped credentials**
- Reduced blast radius through **dynamic credentials, short TTLs, deny-by-default policies, and network segmentation**
- Automated delivery through **Terraform, Helm/Kustomize, and GitHub Actions**
- Added operational readiness using **audit logs, runbooks, rotation workflows, and incident response templates**

---

## Architecture

```mermaid
flowchart LR
    DEV[Developer] -->|PR / Commit| GHA[GitHub Actions]
    GHA -->|OIDC federation| CLOUDIAM[Cloud IAM Role]
    CLOUDIAM --> TF[Terraform]
    TF --> K8S[Kubernetes Cluster]
    TF --> VAULT[Vault]
    K8S --> SA[Workload Service Account]
    SA -->|JWT auth| VAULT
    VAULT -->|Dynamic DB credentials| APP[Secure API Service]
    APP --> DB[(Database)]
    VAULT --> AUDIT[Audit Logs]
```

---

## What This Demonstrates

| Screening Topic | Evidence in this Repo |
|---|---|
| Secrets management | Vault policies, KV engine, database secrets, injector annotations |
| Credential rotation | Scripts for rotation, TTL-based dynamic credentials, revoke workflow |
| Least privilege | IAM policy boundaries, Vault policies, Kubernetes RBAC |
| Blast-radius reduction | Scoped secrets, per-service roles, short-lived tokens, NetworkPolicy |
| CI/CD | GitHub Actions pipeline with validation and security scans |
| Production readiness | Audit logging, runbooks, threat model, incident workflow |

---

## Repository Structure

```text
.
├── app/                         # Demo API consuming injected secrets
├── infra/terraform/aws/          # Cloud IAM and Vault integration baseline
├── k8s/                          # Kubernetes manifests and overlays
├── vault/                        # Vault policies, roles, and templates
├── scripts/                      # Rotation, validation, bootstrap helpers
├── docs/                         # Security model, threat model, architecture
├── runbooks/                     # Operational runbooks
├── tests/                        # Policy and manifest tests
└── .github/workflows/            # CI/security validation
```

---

## Quick Start: Local Demo

> Requires Docker, kubectl, kind, and Vault CLI.

```bash
./scripts/bootstrap-kind.sh
./scripts/bootstrap-vault-dev.sh
./scripts/apply-k8s.sh
```

Check the demo API:

```bash
kubectl -n openclaw-zero-trust port-forward svc/secure-api 8080:80
curl http://localhost:8080/health
curl http://localhost:8080/secret-status
```

---

## Security Model

Core principles:

1. **No static long-lived secrets in Git**
2. **Workloads authenticate using service identity**
3. **Vault issues short-lived scoped credentials**
4. **Every app receives only the secrets it needs**
5. **Audit logs are enabled for every secret read/write**
6. **Rotation and revocation are documented and automated**

See [`docs/security-model.md`](docs/security-model.md).

---

## Portfolio Talking Points

Use this in interviews:

> I built a zero-trust secrets platform using Vault, Kubernetes service accounts, Terraform IAM controls, and automated credential rotation. Each workload receives scoped, short-lived credentials through Vault roles and policies, reducing blast radius and removing static secrets from deployment pipelines.

---

## Production Enhancements

For real production use, add:

- Vault HA with integrated storage or Consul
- HSM / cloud KMS auto-unseal
- External Secrets Operator or Vault Agent Injector
- SIEM integration for Vault audit logs
- Private cluster endpoint and restricted egress
- Break-glass access workflow with approval
- Automated rotation calendar and evidence exports

---

## License

MIT
