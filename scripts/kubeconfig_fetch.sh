#!/usr/bin/env bash
set -euo pipefail
CLUSTER="$1"
AWS_REGION="${AWS_REGION:-us-east-1}"
if [[ -z "$CLUSTER" ]]; then
  echo "Usage: $0 <cluster-name>"
  exit 1
fi
echo "Updating kubeconfig for cluster: $CLUSTER (region: $AWS_REGION)"
aws eks update-kubeconfig --name "$CLUSTER" --region "$AWS_REGION"
kubectl get nodes || true
