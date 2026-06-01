#!/usr/bin/env bash
set -euo pipefail

# Example KV rotation workflow for non-dynamic application secrets.
# Dynamic database credentials rotate automatically through TTL and revocation.

SECRET_PATH="kv/openclaw/secure-api"
NEW_TOKEN="$(openssl rand -hex 32)"

vault kv put "${SECRET_PATH}" api_token="${NEW_TOKEN}" rotated_at="$(date -u +%FT%TZ)"
vault kv get "${SECRET_PATH}"

echo "Rotation complete. Trigger application rollout if the secret is mounted as env vars."
