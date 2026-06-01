import os
from datetime import datetime, timezone
from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI(
    title="OpenClaw Secure API",
    description="Demo service that consumes Vault-injected secrets without storing credentials in code or Git.",
    version="1.0.0",
)

class SecretStatus(BaseModel):
    database_user_present: bool
    database_password_present: bool
    secret_source: str
    checked_at: str

@app.get("/health")
def health():
    return {
        "status": "ok",
        "service": "secure-api",
        "zero_trust_controls": [
            "vault_injected_secrets",
            "least_privilege_service_account",
            "network_policy_enabled",
            "short_lived_credentials",
        ],
    }

@app.get("/secret-status", response_model=SecretStatus)
def secret_status():
    return SecretStatus(
        database_user_present=bool(os.getenv("DB_USERNAME")),
        database_password_present=bool(os.getenv("DB_PASSWORD")),
        secret_source=os.getenv("SECRET_SOURCE", "vault-agent-injector"),
        checked_at=datetime.now(timezone.utc).isoformat(),
    )
