
## Task 4

Verify that the Hello World application is accessible from the test pod.

From the node, check the services:

```bash
kubectl get svc
```

You should see a service called `helloworld` listening on port `5000`.

Now, test connectivity:

```bash
kubectl exec -ti -n test test -- curl helloworld.default.svc.cluster.local:5000/hello
```

You should get a response similar to:

```text
Hello version: v1, instance: helloworld-v1-*****
```

**IMPORTANT:**

This works because by default mTLS is not enforced unless you explicitly enable it via PeerAuthentication. This means services can communicate over plain-text HTTP.
