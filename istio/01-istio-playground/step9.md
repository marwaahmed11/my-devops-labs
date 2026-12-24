**Override the Policy for the Default Namespace**

Let's override this behavior for the `default` namespace, where the Hello World application lives.

Create a namespace-level `PeerAuthentication` policy in the `default` namespace with `PERMISSIVE` mode.

**Note:** A namespace-level policy does not require a workload selector. Any name can be used (the usual name is `default`).

**Create the PeerAuthentication Policy**
```yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: default
  namespace: default
spec:
  mtls:
    mode: PERMISSIVE
```

Apply the policy:

```bash
kubectl apply -f peer-authentication.yaml
```
