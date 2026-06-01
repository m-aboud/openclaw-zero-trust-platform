# Interview Answer Bank

## Secrets Management

Yes. I implemented a Vault-based secrets management pattern where Kubernetes workloads authenticate using service accounts, receive short-lived Vault tokens, and consume dynamic database credentials through Vault Agent injection. This removed static secrets from Git and CI/CD pipelines.

## Least Privilege / Blast Radius

Yes. I designed scoped access controls using Kubernetes RBAC, Vault policies, cloud IAM roles, and network policies. Each workload had its own service account and could only access its own Vault path and runtime dependencies.

## Credential Rotation

Yes. Dynamic database credentials rotate by TTL, while static secrets follow an automated rotation workflow with health checks, rollout restart, and audit evidence collection.

## Production Operations

The platform includes operational runbooks for leaked secrets and Vault outages, plus guidance for audit logs, SIEM forwarding, emergency revocation, and post-incident review.
