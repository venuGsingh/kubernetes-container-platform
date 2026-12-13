# Kubernetes & Container Platform Engineering

[![Kubernetes](https://img.shields.io/badge/Kubernetes-AKS_%2F_EKS-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)](https://kubernetes.io/)
[![Helm](https://img.shields.io/badge/Helm-v3_Charts-0F1689?style=for-the-badge&logo=helm&logoColor=white)](https://helm.sh/)
[![ArgoCD](https://img.shields.io/badge/GitOps-Argo_CD-EF7B4D?style=for-the-badge&logo=argo&logoColor=white)](https://argoproj.github.io/cd/)
[![Trivy](https://img.shields.io/badge/Trivy-Container_Security-1904DA?style=for-the-badge&logo=aquasecurity&logoColor=white)](https://trivy.dev/)

Production-grade AKS/EKS container platform featuring Terraform cluster provisioning with multi-nodepool autoscaling, Workload Identity, Helm chart templates, zero-trust Kubernetes NetworkPolicies, RBAC namespace isolation, HPA autoscaling, GitOps Argo CD synchronization, and Velero backup automation.

---

## Container Platform Architecture

```mermaid
graph TD
    GIT["GitOps Repo (Helm + Manifests)"] -->|"Sync"| ARGO["Argo CD Controller"]
    ARGO --> NS1["Namespace: payments-prod"]
    ARGO --> NS2["Namespace: core-api-prod"]

    ING["NGINX / Envoy Ingress"] -->|"TLS + WAF"| NS1
    NS1 -->|"NetworkPolicy Allow"| DB["Private Managed DB"]
    HPA["HPA / Cluster Autoscaler"] -->|"Scale Pods & Nodes"| NP["User & System Node Pools"]
    WI["Workload Identity (OIDC)"] -->|"Secretless Auth"| KV["Cloud Key Vault / KMS"]
    VEL["Velero Backup Schedule"] -->|"Daily Snapshot"| OBJ["Geo-Redundant Backup Storage"]
```

---

## Repository Structure

```text
kubernetes-container-platform/
├── terraform/
│   ├── main.tf                       # Private AKS cluster with system + autoscaling user pools
│   ├── variables.tf
│   └── terraform.tfvars.example
├── helm/
│   └── enterprise-service/
│       ├── Chart.yaml
│       └── templates/
│           ├── deployment.yaml       # Non-root securityContext, probes & resource limits
│           └── hpa.yaml              # HorizontalPodAutoscaler
├── security/
│   ├── network-policy-default-deny.yaml
│   └── rbac-namespace-isolation.yaml
├── gitops/
│   └── argocd-application.yaml
├── .gitignore
└── README.md
```

---

## Quick Start

```bash
# 1. Validate AKS cluster Terraform blueprint
cd terraform
cp terraform.tfvars.example terraform.tfvars
terraform init -backend=false && terraform validate

# 2. Lint Helm chart
helm lint ../helm/enterprise-service
```

---

> **Author:** Venu Gopal · [GitHub](https://github.com/venuGsingh) · [LinkedIn](https://www.linkedin.com/in/venu-gopal-4335a1aa/)
