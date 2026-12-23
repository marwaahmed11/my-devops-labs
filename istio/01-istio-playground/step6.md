
## Task 6

Verify that the helloworld endpoint is now inaccessible from the test pod due to mTLS enforcement.

To do so, run:

```bash
kubectl exec -ti -n test test -- curl --head http://helloworld.default.svc:5000/hello
```

You should see a connection error similar to:

```text
curl: (56) Recv failure: Connection reset by peer
command terminated with exit code 56
```

**IMPORTANT:**

This is happening because Istio Injection is not enabled on the test namespace, so traffic from the test pod to the helloworld endpoint is going over plaintext.

But the PeerAuthentication policy is enforcing that all traffic must be mTLS encrypted.


```text
Hello version: v1, instance: helloworld-v1-*****
```
