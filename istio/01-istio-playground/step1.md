# Istio Authentication Lab

## Task 1

Welcome to the Istio Authentication Lab.

By the end of this lab, you will be able to configure Authentication in the Istio Service Mesh.

Note that the default namespace has Istio injection enabled. To verify:

```bash
kubectl get ns --show-labels
```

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

## Task 3

Create a new namespace called `test` and run a pod named `test` using the nginx image in it.

Create the namespace:

```bash
kubectl create ns test
```

Create the pod:

```bash
kubectl run test --image nginx -n test
```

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

## Task 7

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

```text
Hello version: v1, instance: helloworld-v1-*****
```

## Lab Completed!

Congratulations! You have successfully configured STRICT mTLS authentication in Istio.

You have learned how to:

- Verify Istio sidecar injection.
- Deploy applications in an Istio-enabled namespace.
- Test communication between namespaces.
- Configure mesh-wide STRICT mTLS.
- Identify plaintext communication failures.
- Use istioctl analyze.
- Enable sidecar injection and restore secure communication.
