# Operations runbook

All commands target the dedicated kind-platform context. Do not run failure drills against production.

## Diagnose reconciliation

    kubectl --context kind-platform -n argocd get applications
    kubectl --context kind-platform -n argocd describe application nginx
    kubectl --context kind-platform -n default get events --sort-by=.lastTimestamp

## Access dashboards locally

Argo CD initial password:

    kubectl --context kind-platform -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d

Grafana admin password:

    kubectl --context kind-platform -n monitoring get secret monitoring-grafana -o jsonpath='{.data.admin-password}' | base64 -d

Use local port forwards only. Do not publish these credentials or expose the dashboards publicly.

## Recovery drill

Delete one NGINX pod in the lab and measure the time until the deployment is available again. Run the smoke test before and after. Record actual results, cluster version and date. A pod disruption budget only governs voluntary evictions; it does not guarantee availability during node failure.

## Troubleshooting

ImagePullBackOff: inspect pod events and confirm the registry image exists. Pending pods: inspect node capacity and scheduling events. Monitoring sync errors: inspect CRDs and Argo CD application conditions. Crossplane installation alone does not provision cloud resources.
