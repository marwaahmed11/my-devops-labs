**Verify the Namespace-Level Override**

The Hello World endpoint should now become accessible again because the `PERMISSIVE` policy applied to the `default` namespace overrides the global `STRICT` policy.

Run the following command:

```bash
kubectl exec -ti -n test test -- curl --head http://helloworld.default.svc:5000/hello
```

**Expected Output:**

You should get a `200 OK` response, similar to:

```http
HTTP/1.1 200 OK
server: istio-envoy
content-type: text/html; charset=utf-8
x-envoy-decorator-operation: helloworld.default.svc.cluster.local:5000/*
```
