#!/usr/bin/env bash
set -euo pipefail
echo "Starting local cluster via minikube (2 nodes)..."
minikube start --nodes=2 --memory=4096 --cpus=2
kubectl apply -f k8s/networkpolicies/default-deny.yaml
kubectl apply -f k8s/daemonsets/fluentbit-daemonset.yaml
echo "Installing kube-prometheus-stack (Prometheus + Grafana)..."
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
helm install kp prometheus-community/kube-prometheus-stack --namespace monitoring --create-namespace
echo "Done. Port-forward Grafana: kubectl -n monitoring port-forward svc/kp-grafana 3000:80"