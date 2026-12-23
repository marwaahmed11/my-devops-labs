
## Task 5

Enabling Istio Injection into the `test` namespace would result in the services communicating via mTLS.

However, let's enforce this so that no matter what, mTLS would always be used.

Create and apply a global (mesh-wide) PeerAuthentication policy that enforces STRICT mTLS mode.

A policy is mesh-wide when it is in Istio's root namespace, `istio-system`, and has no workload selector. The usual name for it is `default`.

Create a file named `peer-authentication.yaml`:

```yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: default
  namespace: istio-system
spec:
  mtls:
    mode: STRICT
```

Apply the policy:

```bash
kubectl apply -f peer-authentication.yaml
```


## Lab Completed!
