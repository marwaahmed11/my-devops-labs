**To demonstrate a namespace-level override:**

1. Remove Istio Injection from the `test` namespace.
2. Recreate the test pod without a sidecar.

**Verify Traffic Is Denied**

Traffic is now denied again because of the global `PeerAuthentication` policy in place.

Run the following command:

```bash
kubectl exec -ti -n test test -- curl --head http://helloworld.default.svc:5000/hello
```

**Expected Output:**

```text
curl: (56) Recv failure: Connection reset by peer
command terminated with exit code 56
```
