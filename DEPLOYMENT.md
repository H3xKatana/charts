# Devtron Custom Images Deployment Guide

This guide explains how to deploy Devtron using custom-built images from `ghcr.io/h3xkatana/`.

## Built Services

The following services have been built from source and are available:

| Service | Original Image | Custom Image | Status |
|---------|---------------|--------------|--------|
| Dashboard | `quay.io/devtron/dashboard` | `ghcr.io/h3xkatana/devtron-dashboard` | ✅ |
| Devtron API | `quay.io/devtron/devtron` | `ghcr.io/h3xkatana/devtron-api` | ✅ |
| CI Runner | `quay.io/devtron/ci-runner` | `ghcr.io/h3xkatana/devtron-ci-runner` | ✅ |
| KubeLink | `quay.io/devtron/kubelink` | `ghcr.io/h3xkatana/devtron-kubelink` | ✅ |
| KubeWatch | `quay.io/devtron/kubewatch` | `ghcr.io/h3xkatana/devtron-kubewatch` | ✅ |
| Authenticator | `quay.io/devtron/authenticator` | `ghcr.io/h3xkatana/devtron-authenticator` | ✅ |
| Git Sensor | `quay.io/devtron/git-sensor` | `ghcr.io/h3xkatana/devtron-gitsensor` | ✅ |
| Lens | `quay.io/devtron/lens` | `ghcr.io/h3xkatana/devtron-lens` | ✅ |
| Notifier | `quay.io/devtron/notifier` | `ghcr.io/h3xkatana/devtron-notifier` | ✅ |
| Chart Sync | `quay.io/devtron/chart-sync` | `ghcr.io/h3xkatana/devtron-chart-sync` | ✅ |
| Image Scanner | `quay.io/devtron/image-scanner` | `ghcr.io/h3xkatana/devtron-image-scanner` | ✅ |
| Inception | `quay.io/devtron/inception` | `ghcr.io/h3xkatana/devtron-inception` | 🔄 |
| Migrator | `quay.io/devtron/migrator` | `ghcr.io/h3xkatana/devtron-migrator` | 🔄 |

## Enterprise Services (No Public Source)

These services don't have public source repositories and must use upstream images:

| Service | Image | Note |
|---------|-------|------|
| Cost Sync | `quay.io/devtron/cost-sync` | FinOps cost management |
| Casbin | `quay.io/devtron/casbin` | Enterprise RBAC |
| Scoop | `quay.io/devtron/scoop` | Metrics collection |
| KRR | `quay.io/devtron/krr` | Kubernetes Resource Recommendations |
| Devtron Utils | `quay.io/devtron/devtron-utils` | Utility images |

## Deployment

### Using Helm

```bash
# Add the Devtron Helm repository
helm repo add devtron https://helm.devtron.ai

# Install with custom images
helm install devtron devtron/devtron \
  --namespace devtroncd \
  --create-namespace \
  -f custom-values.yaml
```

### Using the Charts Directory

```bash
# From the charts directory
helm install devtron ./charts/devtron \
  --namespace devtroncd \
  --create-namespace \
  -f custom-values.yaml
```

## Image Registry Access

Images are hosted on GitHub Container Registry (ghcr.io). To pull images:

```bash
# Public images - no authentication needed
docker pull ghcr.io/h3xkatana/devtron-dashboard:latest

# For private images, authenticate with GitHub PAT
echo $GITHUB_TOKEN | docker login ghcr.io -u H3xKatana --password-stdin
```

## Upstream Dependencies

The following services use upstream images (not Devtron-specific):

| Service | Image | Note |
|---------|-------|------|
| PostgreSQL | `postgres:14.9` | Database |
| Redis | `redis:7.0.5-alpine` | Cache |
| NATS | `nats:2.9.3-alpine` | Message queue |
| MinIO | `minio:RELEASE.2021-02-14T04-01-33Z` | Object storage |
| ArgoCD | `quay.io/argoproj/argocd:v2.13.3` | GitOps |
| Grafana | `grafana:7.3.1` | Monitoring |
| Dex | `dex:v2.30.2` | OIDC |

## Source Repositories

All custom-built images are built from official Devtron source repositories:

| Service | Source Repo |
|---------|-------------|
| Dashboard | `github.com/devtron-labs/dashboard` |
| Devtron API | `github.com/devtron-labs/devtron` |
| CI Runner | `github.com/devtron-labs/ci-runner` |
| KubeLink | `github.com/devtron-labs/kubelink` |
| KubeWatch | `github.com/devtron-labs/kubewatch` |
| Authenticator | `github.com/devtron-labs/authenticator` |
| Git Sensor | `github.com/devtron-labs/git-sensor` |
| Lens | `github.com/devtron-labs/lens` |
| Notifier | `github.com/devtron-labs/notifier` |
| Chart Sync | `github.com/devtron-labs/chart-sync` |
| Image Scanner | `github.com/devtron-labs/image-scanner` |
| Inception | `github.com/devtron-labs/inception` |
| Migrator | `github.com/devtron-labs/migrator` |
