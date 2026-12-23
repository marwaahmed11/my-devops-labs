#!/bin/bash

set -e

# Download Istio
curl -L https://istio.io/downloadIstio | sh -

# Find downloaded directory
ISTIO_DIR=$(find . -maxdepth 1 -type d -name 'istio-*' | head -n 1)

# Add istioctl to PATH
cp "$ISTIO_DIR/bin/istioctl" /usr/local/bin/istioctl

chmod +x /usr/local/bin/istioctl

# Verify
istioctl version --remote=false
