#!/bin/bash

echo "======================================"
echo "       ISTIO PLAYGROUND"
echo "======================================"

echo "Preparing Kubernetes and Istio..."

STATUS=/tmp/istio-install.status

for i in $(seq 1 600); do
    if [ -f "$STATUS" ]; then
        break
    fi
    sleep 1
done

if [ ! -f "$STATUS" ]; then
    echo "ERROR: Installation timed out."
    echo "Check the Killercoda Creator Debug section."
    exit 1
fi

cat /tmp/istio-install.log

if [ "$(cat "$STATUS")" != "SUCCESS" ]; then
    echo "ERROR: Istio installation failed."
    exit 1
fi

echo ""
echo "======================================"
echo "       ENVIRONMENT READY!"
echo "======================================"

echo "istioctl:"
istioctl version --remote=false

echo ""
echo "Kubernetes:"
kubectl get nodes

echo ""
echo "Istio:"
kubectl get pods -n istio-system
