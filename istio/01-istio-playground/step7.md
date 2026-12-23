Run:

```bash
istioctl analyze -n test
```

Expected output:

```text
Info [IST0102] (Namespace test) The namespace is not enabled for Istio injection. Run 'kubectl label namespace test istio-injection=enabled' to enable it, or 'kubectl label namespace test istio-injection=disabled' to explicitly mark it as not needing injection.
```

### How do we fix this?

If your first instinct is to enable Istio Injection on the test namespace, delete the test pod and recreate it; you would be 100% correct.

Let's enable Istio Injection on the test namespace, and then delete and recreate the test pod.

Enable Istio Injection:

```bash
kubectl label namespace test istio-injection=enabled
```

Delete the existing pod:

```bash
kubectl delete pod test -n test
```

Recreate the pod:

```bash
kubectl run test --image nginx -n test
```

Verify the pod:

```bash
kubectl get pods -n test
```

Wait until the pod shows `2/2` containers ready.

Finally, test connectivity again:

```bash
kubectl exec -ti -n test test -- curl http://helloworld.default.svc.cluster.local:5000/hello
```

Expected response:
```bash
Hello version: v1, instance: helloworld-v1-74b848c749-krsb2
```
