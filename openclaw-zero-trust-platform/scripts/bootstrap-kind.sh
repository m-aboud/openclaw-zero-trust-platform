#!/usr/bin/env bash
set -euo pipefail

CLUSTER_NAME="openclaw-zero-trust"
kind create cluster --name "${CLUSTER_NAME}" || true
kubectl cluster-info --context "kind-${CLUSTER_NAME}"
