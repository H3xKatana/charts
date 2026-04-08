#!/bin/bash
# Image mapping from quay.io/devtron to ghcr.io/h3xkatana

# Services we've built from source (have public repos)
declare -A IMAGE_MAP=(
    ["dashboard"]="devtron-dashboard"
    ["devtron"]="devtron-api"
    ["hyperion"]="devtron-api"
    ["ci-runner"]="devtron-ci-runner"
    ["authenticator"]="devtron-authenticator"
    ["kubelink"]="devtron-kubelink"
    ["kubewatch"]="devtron-kubewatch"
    ["git-sensor"]="devtron-gitsensor"
    ["lens"]="devtron-lens"
    ["notifier"]="devtron-notifier"
    ["chart-sync"]="devtron-chart-sync"
    ["image-scanner"]="devtron-image-scanner"
    ["inception"]="devtron-inception"
    ["migrator"]="devtron-migrator"
)

# Services without public source (enterprise only)
declare -A ENTERPRISE_ONLY=(
    ["cost-sync"]="cost-sync"
    ["casbin"]="casbin"
    ["scoop"]="scoop"
    ["krr"]="krr"
    ["devtron-utils"]="devtron-utils"
)

echo "=== Custom Built Images (ghcr.io/h3xkatana) ==="
for img in "${!IMAGE_MAP[@]}"; do
    echo "  $img -> ${IMAGE_MAP[$img]}"
done

echo ""
echo "=== Enterprise Only (must use quay.io/devtron) ==="
for img in "${!ENTERPRISE_ONLY[@]}"; do
    echo "  $img"
done
