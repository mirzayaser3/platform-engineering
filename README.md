# Enterprise Kubernetes Platform

A reproducible local platform engineering lab using Kubernetes, Argo CD, Crossplane and the Prometheus/Grafana ecosystem. It demonstrates declarative delivery, reconciliation, workload reliability and infrastructure control-plane foundations.

## Architecture

```mermaid
flowchart TD
  Git[Git repository] --> Argo[Argo CD root application]
  Argo --> Nginx[NGINX workload]
  Argo --> Crossplane[Crossplane control plane]
  Argo --> Monitoring[Prometheus and Grafana]
  CI[GitHub Actions] --> Git
  Monitoring --> Cluster[Kubernetes telemetry]
```

## Quick start

Prerequisites: Docker, kind, kubectl, Bash, curl and internet access. Allocate sufficient memory for monitoring and Crossplane (8 GB recommended).

```bash
git clone https://github.com/mirzayaser3/platform-engineering.git
cd platform-engineering
bash bootstrap.sh
kubectl --context kind-platform -n argocd get applications
kubectl --context kind-platform -n default rollout status deployment/nginx --timeout=300s
kubectl --context kind-platform -n default port-forward svc/nginx-service 8081:80
```

Open http://localhost:8081. In separate terminals, access Argo CD and Grafana:

```bash
kubectl --context kind-platform -n argocd port-forward svc/argocd-server 8080:443
kubectl --context kind-platform -n monitoring port-forward svc/monitoring-grafana 3000:80
```

Retrieve initial credentials locally from Kubernetes secrets; never commit them. See [operations runbook](docs/operations.md).

## Repository map

| Path | Purpose |
| --- | --- |
| bootstrap/ | Argo CD application definitions |
| apps/nginx/ | Example workload and Kustomize resources |
| .github/workflows/ | Validation and image delivery |
| docs/ | Architecture, operations and roadmap |
| scripts/ | Workload smoke test |

## Capability status

- GitOps app-of-apps and automated reconciliation: configured.
- Monitoring stack and Crossplane installation: configured; runtime verification required.
- Workload probes, resource budgets and disruption budget: configured.
- Cloud resource provisioning, developer self-service, policy enforcement and multi-cluster delivery: planned, not implemented.

This is a local reference lab, not a certified production platform. No availability or performance claims are made without measurements.

## Validation and cleanup

Run `bash scripts/smoke-test.sh` after deployment. See [roadmap](docs/roadmap.md) for acceptance criteria. Delete only the dedicated lab cluster with `kind delete cluster --name platform`.
