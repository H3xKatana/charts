# Devtron Deployment Guide - Hawiyat Cluster

## Cluster Information

| Property | Value |
|----------|-------|
| **Cluster Name** | Hawiyat |
| **Kubernetes Version** | v1.34.6+k3s1 |
| **Node Count** | 3 (1 control-plane, 2 workers) |
| **Storage Class** | local-path (default) |
| **Ingress Controller** | Traefik |
| **Certificate Manager** | cert-manager (installed) |
| **Internal Registry** | Harbor |

## Prerequisites

### 1. Verify Cluster Access

```bash
export KUBECONFIG=~/.kube/hawiyat-cluster
kubectl get nodes
```

### 2. Check Available Resources

```bash
# Check node resources
kubectl top nodes

# Check existing deployments
kubectl get pods -A
```

### 3. Verify Storage

```bash
kubectl get storageclass
# Should show: local-path (default)
```

### 4. Verify Ingress

```bash
kubectl get ingressclass
# Should show: traefik

kubectl get svc -n kube-system
# Should show: traefik LoadBalancer
```

## Pre-Deployment Checklist

### 1. DNS Configuration

Ensure the following DNS records point to your cluster IP (95.217.149.3):

```
devvy.infra.prod-eu-1.hawiyat.org    A    95.217.149.3
argocd.infra.prod-eu-1.hawiyat.org   A    95.217.149.3
```

### 2. Certificate Issuer

Verify cert-manager is installed and has a cluster issuer:

```bash
kubectl get clusterissuer
```

If not present, create one:

```yaml
apiVersion: cert-manager.io/v1
kind: ClusterIssuer
metadata:
  name: letsencrypt-prod
spec:
  acme:
    server: https://acme-v02.api.letsencrypt.org/directory
    email: your-email@example.com
    privateKeySecretRef:
      name: letsencrypt-prod
    solvers:
    - http01:
        ingress:
          class: traefik
```

### 3. Namespace

Devtron will create the `devtroncd` namespace automatically, but you can pre-create it:

```bash
kubectl create namespace devtroncd
```

## Deployment Steps

### Option 1: Using Helm from Charts Directory

```bash
# Navigate to charts directory
cd /home/morta/workspace/HE-images/charts

# Add Devtron Helm repo
helm repo add devtron https://helm.devtron.ai
helm repo update

# Install Devtron with custom images
helm install devtron ./charts/devtron \
  --namespace devtroncd \
  --create-namespace \
  -f hawiyat-values.yaml \
  --timeout 10m
```

### Option 2: Using Devtron Installer (Recommended for first-time)

```bash
# Use the Devtron installer with custom values
kubectl apply -f - <<EOF
apiVersion: installer.devtron.ai/v1alpha1
kind: Installer
metadata:
  name: installer-devtron
  namespace: devtroncd
spec:
  url: https://raw.githubusercontent.com/devtron-labs/devtron/main/manifests/installation-manager
---
apiVersion: installation.devtron.ai/v1
kind: InstallationDetails
metadata:
  name: installation-details
  namespace: devtroncd
spec:
  installerRef:
    name: installer-devtron
    namespace: devtroncd
  namespace: devtroncd
  release:
    version: v2.1.1
  config:
    global:
      containerRegistry: ghcr.io/h3xkatana
EOF
```

### Option 3: Manual Deployment (Full Control)

```bash
# Clone the charts repo
git clone https://github.com/H3xKatana/charts.git
cd charts

# Install with custom values
helm install devtron ./charts/devtron \
  --namespace devtroncd \
  --create-namespace \
  -f hawiyat-values.yaml
```

## Post-Deployment Verification

### 1. Check All Pods are Running

```bash
kubectl get pods -n devtroncd -w
```

Expected pods:
- devtron-dashboard-*
- devtron-service-*
- devtron-kubelink-*
- devtron-kubewatch-*
- git-sensor-*
- lens-*
- postgresql-*
- nats-*
- argocd-*

### 2. Check Services

```bash
kubectl get svc -n devtroncd
```

### 3. Check Ingress

```bash
kubectl get ingress -n devtroncd
```

### 4. Access Devtron UI

```bash
# Get the dashboard URL
echo "https://devvy.infra.prod-eu-1.hawiyat.org"

# Or via port-forward if DNS not ready
kubectl port-forward -n devtroncd svc/devtron-dashboard-service 8080:80
# Access: http://localhost:8080
```

### 5. Get Admin Password

```bash
# Wait for devtron to be ready
kubectl logs -f -n devtroncd -l app=devtron --container=devtron | grep "password"

# Or get from secret
kubectl get secret -n devtroncd devtron-secret -o jsonpath='{.data.ADMIN_PASSWORD}' | base64 -d
```

## Troubleshooting

### Common Issues

1. **Pods stuck in Pending**
   ```bash
   # Check storage
   kubectl get pvc -n devtroncd
   
   # Check node resources
   kubectl describe node vm-02
   kubectl describe node vm-03
   kubectl describe node vm-04
   ```

2. **Ingress not working**
   ```bash
   # Check Traefik logs
   kubectl logs -n kube-system -l app.kubernetes.io/name=traefik
   
   # Check certificate status
   kubectl get certificate -n devtroncd
   kubectl describe certificate devtron-tls -n devtroncd
   ```

3. **Image pull errors**
   ```bash
   # Verify images exist
   docker pull ghcr.io/h3xkatana/devtron-dashboard:latest
   
   # Check if public (no auth needed for public GHCR images)
   ```

### Useful Commands

```bash
# View all resources
kubectl get all -n devtroncd

# Check Devtron logs
kubectl logs -n devtroncd -l app=devtron --container=devtron -f

# Restart a deployment
kubectl rollout restart deployment/devtron-dashboard -n devtroncd

# Check events
kubectl get events -n devtroncd --sort-by='.lastTimestamp'
```

## Resource Requirements

Estimated minimum resources for Devtron:

| Component | CPU | Memory |
|-----------|-----|--------|
| Dashboard | 100m | 128Mi |
| Devtron API | 500m | 512Mi |
| KubeLink | 200m | 256Mi |
| KubeWatch | 200m | 256Mi |
| Git Sensor | 100m | 128Mi |
| Lens | 100m | 128Mi |
| PostgreSQL | 500m | 512Mi |
| NATS | 100m | 128Mi |
| ArgoCD | 500m | 512Mi |
| **Total** | ~2.3 cores | ~2.5 Gi |

Note: Your cluster has Harbor already running, so plan resources accordingly.

## Configuration for Harbor Integration

If you want to use Harbor as an internal registry for CI builds:

1. Create a secret with Harbor credentials:
```bash
kubectl create secret docker-registry harbor-creds \
  --namespace devtroncd \
  --docker-server=registry.infra.prod-eu-1.hawiyat.org \
  --docker-username=admin \
  --docker-password=<harbor-password>
```

2. Add to values:
```yaml
global:
  imagePullSecrets:
    - name: harbor-creds
```

## Next Steps After Deployment

1. **Configure GitOps**: Connect your Git repositories
2. **Add Clusters**: Register additional Kubernetes clusters
3. **Setup CI/CD**: Create pipelines for your applications
4. **Configure Notifications**: Enable Slack/Email notifications
5. **Enable Security Scanning**: Configure Trivy/Clair

## Files Reference

| File | Purpose |
|------|---------|
| `hawiyat-values.yaml` | Helm values for this cluster |
| `custom-values.yaml` | Generic custom values template |
| `DEPLOYMENT.md` | General deployment guide |
