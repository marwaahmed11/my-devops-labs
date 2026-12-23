# Task 1: Verify Istio Environment

Your environment should have Kubernetes and Istio CLI installed.

## Step 1: Check Kubernetes

Run:

    kubectl get nodes

Verify that your Kubernetes node is Ready.

## Step 2: Check istioctl

Run:

    istioctl version --remote=false

## Step 3: Explore Istio commands

Run:

    istioctl --help

## Step 4: Check Istio installation

Run:

    istioctl install --set profile=demo

This installs the Istio control plane into your Kubernetes cluster.

## Expected Result

Istio should be installed successfully.

Verify using:

    kubectl get pods -n istio-system
