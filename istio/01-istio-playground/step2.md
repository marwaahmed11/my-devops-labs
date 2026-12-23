
## Task 2

Deploy the Hello World application in the default namespace using the YAML file below:

```bash
kubectl apply -f https://raw.githubusercontent.com/istio/istio/release-1.26/samples/helloworld/helloworld.yaml
```

After deployment, check the pods with:

```bash
kubectl get pods -n default
```

When they are ready, each pod shows `2/2` containers: the app and the Istio sidecar.
