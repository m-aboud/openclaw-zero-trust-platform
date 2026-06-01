.PHONY: test build k8s-render fmt

test:
	pytest

build:
	docker build -t openclaw/secure-api:local app

k8s-render:
	kustomize build k8s/overlays/dev

fmt:
	terraform fmt -recursive infra/terraform
