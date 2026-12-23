#!/bin/bash

set -e

echo "================================"
echo " Installing Istio CLI"
echo "================================"

# Download Istio
curl -L https://istio.io/downloadIstio | sh -

# Find Istio directory
ISTIO_DIR=$(find . -maxdepth 1 -type d -name 'istio-*' | head -n 1)

# Install istioctl
cp "$ISTIO_DIR/bin/istioctl" /usr/local/bin/istioctl

chmod +x /usr/local/bin/istioctl

# Verify installation
echo "Checking istioctl..."

istioctl version --remote=false

echo "Istio CLI installation completed!"
