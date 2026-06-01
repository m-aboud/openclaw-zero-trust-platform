from pathlib import Path

REQUIRED = [
    "README.md",
    "docs/security-model.md",
    "docs/threat-model.md",
    "vault/policies/secure-api.hcl",
    "k8s/base/deployment.yaml",
    "infra/terraform/aws/main.tf",
    ".github/workflows/ci.yml",
]

def test_required_files_exist():
    for path in REQUIRED:
        assert Path(path).exists(), f"Missing {path}"
