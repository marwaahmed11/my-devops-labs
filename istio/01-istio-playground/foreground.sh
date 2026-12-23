#!/bin/bash

echo "Welcome to Istio Playground!"

echo "Checking Kubernetes..."

kubectl get nodes

echo "Checking Istio CLI..."

istioctl version --remote=false
