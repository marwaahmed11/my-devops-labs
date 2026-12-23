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

echo "Checking worker node..."

kubectl get nodes -o wide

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

istioctl install \
    --set profile=default \
    --set components.pilot.k8s.resources.requests.cpu=100m \
    --set components.pilot.k8s.resources.requests.memory=256Mi \
    --set components.pilot.k8s.resources.limits.cpu=500m \
    --set components.pilot.k8s.resources.limits.memory=512Mi \
    -y

echo "Waiting for Istiod..."

kubectl rollout status deployment/istiod \
    -n istio-system --timeout=300s

echo "Enabling Istio injection..."

kubectl label namespace default istio-injection=enabled --overwrite

echo "Checking Istio pods..."

kubectl get pods -n istio-system -o wide

echo "Checking Istio service..."

kubectl get svc -n istio-system

echo "Istio installation completed!"

echo SUCCESS > "$STATUS"
