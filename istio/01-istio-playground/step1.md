Welcome to the Istio Authentication Lab.

By the end of this lab, you will be able to configure Authentication in the Istio Service Mesh.

Note that the default namespace has Istio injection enabled. To verify:

```bash
kubectl get ns default --show-labels
```
Enable istio injection in the default namespace.

```bash
kubectl label namespace default istio-injection=enabled
```
