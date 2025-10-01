# Assessment Project — Kubernetes + Terraform + Monitoring + Security

## What this repo contains
- Terraform code to provision a **VPC** + **EKS** cluster (modular: `vpc`, `eks`).
- Helm placeholder via Terraform for monitoring stack (kube-prometheus-stack).
- Kubernetes manifests:
  - NetworkPolicy (default deny)
  - RBAC for monitoring namespace
  - Fluent Bit DaemonSet for node-level log collection
  - Prometheus alert rules and a Grafana dashboard JSON
- GitHub Actions CI that performs `terraform fmt` check, `tfsec` scan, and a Trivy image scan example.
- Helper scripts for kubeconfig and local Minikube bootstrap.

## Design choices & assumptions
- Cloud provider: AWS (EKS) chosen for common assessment expectations. Modules are organized so you can swap provider modules later.
- Monitoring: `kube-prometheus-stack` recommended (Prometheus Operator + Grafana).
- Logging: Fluent Bit DaemonSet to ensure one collector per node.
- Secrets: **Not included** in repo. Use AWS Secrets Manager, HashiCorp Vault, or GitHub repo secrets for production.
- State: `backend.tf` shows a recommended S3 + DynamoDB backend — create the bucket/table before using or use local state for testing.

## Quick start (dev)
1. Install prerequisites: `terraform`, `awscli`, `kubectl`, `helm` (for local testing you can use `minikube` or `kind`).
2. Configure AWS creds (for AWS/EKS run): `export AWS_PROFILE=your-profile` or set `AWS_ACCESS_KEY_ID` / `AWS_SECRET_ACCESS_KEY`.
3. Terraform (root `terraform/`):
```bash
cd terraform
cp backend.tf.example backend.tf    # edit with your bucket/table if using remote state
terraform init
terraform plan -var-file=environments/dev.tfvars
terraform apply -var-file=environments/dev.tfvars

## REPO tree

tresata_devops_project/
├─ README.md
├─ .github/
│  └─ workflows/
│     └─ ci.yml
├─ terraform/
│  ├─ backend.tf
│  ├─ providers.tf
│  ├─ variables.tf
│  ├─ outputs.tf
│  ├─ main.tf
│  ├─ environments/
│  │  ├─ dev.tfvars
│  │  └─ prod.tfvars
│  └─ modules/
│     ├─ vpc/
│     │  ├─ main.tf
│     │  ├─ variables.tf
│     │  └─ outputs.tf
│     └─ eks/
│        ├─ main.tf
│        ├─ variables.tf
│        ├─ iam_policies.tf
│        ├─ nodegroup.tf
│        └─ outputs.tf
├─ k8s/
│  ├─ networkpolicies/
│  │  └─ default-deny.yaml
│  ├─ rbac/
│  │  └─ monitoring-rbac.yaml
│  ├─ daemonsets/
│  │  └─ fluentbit-daemonset.yaml
│  ├─ prometheus/
│  │  └─ prometheus-rules.yaml
│  └─ grafana/
│     └─ example-dashboard.json
└─ scripts/
   ├─ kubeconfig_fetch.sh
   └─ install_local.sh


How to use instructions:

Fetch kubeconfig:
-----------------
./scripts/kubeconfig_fetch.sh $(terraform output -raw cluster_name)
kubectl get nodes

K8s manifests for deployment:
-----------------------------
kubectl apply -f k8s/networkpolicies/default-deny.yaml
kubectl apply -f k8s/rbac/monitoring-rbac.yaml
kubectl apply -f k8s/daemonsets/fluentbit-daemonset.yaml
kubectl apply -f k8s/prometheus/prometheus-rules.yaml

Local (Minikube) for the secretes: 
---------------------------------
Make it executable: chmod +x scripts/install_local.sh.

./scripts/install_local.sh

# after that apply k8s manifests
kubectl apply -f k8s/networkpolicies/default-deny.yaml
kubectl apply -f k8s/daemonsets/fluentbit-daemonset.yaml
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
helm install kp prometheus-community/kube-prometheus-stack --namespace monitoring --create-namespace


