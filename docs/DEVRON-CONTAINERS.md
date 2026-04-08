# Devtron Enterprise - Container Image Classification

| Container | Image | Managed By | Source Repository | Public |
|-----------|-------|------------|-------------------|--------|
| **dashboard** | `quay.io/devtron/dashboard:62e65ef2-4b2d6d68-931-38143` | Devtron | https://github.com/devtron-labs/dashboard | Yes |
| **hyperion** | `quay.io/devtron/hyperion:c0bdac7b-759-38227` | Devtron | https://github.com/devtron-labs/devtron | Yes |
| **devtron** | `quay.io/devtron/devtron:c0bdac7b-930-38226` | Devtron | https://github.com/devtron-labs/devtron | Yes |
| **ci-runner** | `quay.io/devtron/ci-runner:f1033317-1020-36109` | Devtron | https://github.com/devtron-labs/ci-runner | Yes |
| **kubelink** | `quay.io/devtron/kubelink:2c31a453-314-38136` | Devtron | https://github.com/devtron-labs/kubelink | Yes |
| **kubewatch** | `quay.io/devtron/kubewatch:6b408df4-419-38172` | Devtron | https://github.com/devtron-labs/kubewatch | Yes |
| **gitsensor** | `quay.io/devtron/git-sensor:2c31a453-950-38181` | Devtron | https://github.com/devtron-labs/git-sensor | Yes |
| **lens** | `quay.io/devtron/lens:6b408df4-333-38167` | Devtron | https://github.com/devtron-labs/lens | Yes |
| **notifier** | `quay.io/devtron/notifier:5c4b5b3a-372-38155` | Devtron | https://github.com/devtron-labs/notifier | Yes |
| **chart-sync** | `quay.io/devtron/chart-sync:2c31a453-1021-38138` | Devtron | https://github.com/devtron-labs/chart-sync | Yes |
| **inception** | `quay.io/devtron/inception:7beef376-948-31378` | Devtron | https://github.com/devtron-labs/devtron | Yes |
| **casbin** | `quay.io/devtron/casbin:46ed7c67-c62c2b36-464-38140` | Devtron | https://github.com/devtron-labs/devtron | Yes |
| **cost-sync** | `quay.io/devtron/cost-sync:46ed7c67-1159-38183` | Devtron | https://github.com/devtron-labs/devtron | Yes |
| **scoop** | `quay.io/devtron/scoop:d829c010-955-35585` | Devtron | https://github.com/devtron-labs/scoop | Yes |
| **krr** | `quay.io/devtron/krr:d829c010-1113-35596` | Devtron | https://github.com/devtron-labs/krr | Yes |
| **migrator** | `quay.io/devtron/migrator:v4.16.2` | Devtron | https://github.com/devtron-labs/devtron | Yes |
| **devtron-utils** | `quay.io/devtron/devtron-utils:dup-chart-repo-v1.1.0` | Devtron | Internal | Limited |
| **ent-migrator** | `quay.io/devtron/devtron-utils:geni-v1.1.4` | Devtron | Internal | Limited |
| **minideb** | `bitnami/minideb:latest` | Devtron | https://github.com/bitnami/minideb | Yes |
| **ubuntu-k8s-utils** | `quay.io/devtron/ubuntu-k8s-utils:latest` | Devtron | Custom | Yes |
| **alpine-k8s-utils** | `quay.io/devtron/alpine-k8s-utils:latest` | Devtron | Custom | Yes |
| **centos-k8s-utils** | `quay.io/devtron/centos-k8s-utils:latest` | Devtron | Custom | Yes |
| **alpine-netshoot** | `nicolaka/netshoot:latest` | Devtron | https://github.com/nicolaka/netshoot | Yes |
| **k9s-k8s-utils** | `quay.io/devtron/k9s-k8s-utils:latest` | Devtron | Custom | Yes |
| **authenticator** | `quay.io/devtron/authenticator:e414faff-393-13273` | Devtron | https://github.com/devtron-labs/authenticator | Yes |
| **postgres** | `postgres:14.9` | Upstream | https://github.com/postgres/postgres | Yes |
| **postgres_exporter** | `prometheuscommunity/postgres-exporter:v0.10.1` | Upstream | https://github.com/prometheus-community/postgres_exporter | Yes |
| **minio** | `minio/minio:RELEASE.2021-02-14T04-01-33Z` | Upstream | https://github.com/minio/minio | Yes |
| **minio-mc** | `minio/mc:RELEASE.2021-02-14T04-28-06Z` | Upstream | https://github.com/minio/mc | Yes |
| **timescaledb-ha** | `timescale/timescaledb-ha:pg18` | Upstream | https://github.com/timescale/timescaledb | Yes |
| **nats** | `nats:2.9.3-alpine` | Upstream | https://github.com/nats-io/nats-server | Yes |
| **nats-reloader** | `nats/nats-server-config-reloader:0.6.2` | Upstream | https://github.com/nats-io/k8s | Yes |
| **nats-exporter** | `natsio/prometheus-nats-exporter:0.9.0` | Upstream | https://github.com/nats-io/prometheus-nats-exporter | Yes |
| **nats-box** | `natsio/nats-box:latest` | Upstream | https://github.com/nats-io/nats-box | Yes |
| **argocd** | `argoproj/argo-cd:v2.5.2` | Upstream | https://github.com/argoproj/argo-cd | Yes |
| **dex** | `dexidp/dex:v2.30.2` | Upstream | https://github.com/dexidp/dex | Yes |
| **redis** | `redis:7.0.5-alpine` | Upstream | https://github.com/redis/redis | Yes |
| **workflow-controller** | `argoproj/workflow-controller:v3.4.3` | Upstream | https://github.com/argoproj/argo-workflows | Yes |
| **argoexec** | `argoproj/argoexec:v3.4.3` | Upstream | https://github.com/argoproj/argo-workflows | Yes |
| **image-scanner** | `quay.io/devtron/image-scanner:2c31a453-109-38139` | Wrapper | https://github.com/aquasecurity/trivy | Yes |
| **trivy-db** | `aquasecurity/trivy-db:2` | Upstream | https://github.com/aquasecurity/trivy | Yes |
| **trivy-java-db** | `aquasecurity/trivy-java-db:1` | Upstream | https://github.com/aquasecurity/trivy | Yes |
| **grafana** | `grafana/grafana:7.3.1` | Upstream | https://github.com/grafana/grafana | Yes |
| **k8s-sidecar** | `kiwigrid/k8s-sidecar:1.1.0` | Upstream | https://github.com/kiwigrid/k8s-sidecar | Yes |
| **busybox** | `busybox:1.31.1` | Upstream | https://busybox.net/ | Yes |
| **bats** | `bats/bats:v1.4.1` | Upstream | https://github.com/bats-core/bats-core | Yes |
| **curl** | `curlimages/curl:7.73.0` | Upstream | https://github.com/curl/curl | Yes |
| **k8s-utils** | `tutum/curl:latest` | Upstream | https://github.com/tutumcloud/curl | Yes |
| **kubectl** | `kubernetes/kubectl:latest` | Upstream | https://github.com/kubernetes/kubernetes | Yes |

---

## Summary

| Category | Count |
|----------|-------|
| **Managed by Devtron** | 24 images |
| **Upstream (Open Source)** | 22 images |
| **Devtron Wrapper** | 1 image |
| **Total** | **47 images** |

---

## Legend

| Symbol | Meaning |
|--------|---------|
| Devtron | Full Devtron ownership, custom code |
| Yes | Publicly available |
| Upstream | Open source project not managed by Devtron |
| Wrapper | Devtron wrapper around upstream (Trivy) |
| Limited | Internal utility, not fully open source |
| Custom | Devtron-built custom image |

---

## Public Registries Used

| Registry | URL | Used For |
|----------|-----|----------|
| Docker Hub | https://hub.docker.com | postgres, redis, busybox, nats, curl |
| quay.io | https://quay.io | argocd, argoproj, devtron images |
| ghcr.io | https://github.com/orgs/packages | (if needed) |
| gcr.io | https://gcr.io | trivy databases |
| docker.io | https://docker.io | minio, timescaledb |
| k8s.gcr.io | https://kubernetes.io | kubectl |

---

## Devtron-Labs Source Repositories

| Component | GitHub Repo |
|-----------|-------------|
| Dashboard | https://github.com/devtron-labs/dashboard |
| Main API (hyperion) | https://github.com/devtron-labs/devtron |
| CI Runner | https://github.com/devtron-labs/ci-runner |
| KubeLink | https://github.com/devtron-labs/kubelink |
| KubeWatch | https://github.com/devtron-labs/kubewatch |
| Git Sensor | https://github.com/devtron-labs/git-sensor |
| Lens | https://github.com/devtron-labs/lens |
| Notifier | https://github.com/devtron-labs/notifier |
| Chart Sync | https://github.com/devtron-labs/chart-sync |
| Scoop | https://github.com/devtron-labs/scoop |
| KRR | https://github.com/devtron-labs/krr |
| Charts | https://github.com/devtron-labs/charts |
| Authenticator | https://github.com/devtron-labs/authenticator |
