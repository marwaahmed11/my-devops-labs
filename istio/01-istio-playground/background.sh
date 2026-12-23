#!/bin/bash

set -Ee

LOG=/tmp/istio-install.log
STATUS=/tmp/istio-install.status

exec > "$LOG" 2>&1

rm -f "$STATUS"

trap 'echo FAILED > "$STATUS"; echo "Istio installation failed"' ERR

echo "Waiting for Kubernetes..."

until kubectl get nodes 2>/dev/null | grep -q Ready; do
    sleep 5
done

echo "Kubernetes is ready!"

echo "Downloading Istio..."

WORKDIR=$(mktemp -d)
cd "$WORKDIR"

curl -L https://istio.io/downloadIstio | sh -

ISTIO_DIR=$(find "$WORKDIR" -maxdepth 1 -type d -name 'istio-*' | head -n 1)

if [ -z "$ISTIO_DIR" ]; then
    echo "Istio download failed"
    exit 1
fi

echo "Installing istioctl..."

install -m 0755 "$ISTIO_DIR/bin/istioctl" /usr/local/bin/istioctl

echo "Checking istioctl..."

istioctl version --remote=false

echo "Installing Istio control plane..."

istioctl install --set profile=default -y

echo "Waiting for Istio..."

kubectl rollout status deployment/istiod \
    -n istio-system --timeout=300s

kubectl set resources deployment istiod -n istio-system   --requests=cpu=100m,memory=128Mi

echo "Checking Istio pods..."

kubectl get pods -n istio-system

echo "Istio installation completed!"

echo SUCCESS > "$STATUS"
