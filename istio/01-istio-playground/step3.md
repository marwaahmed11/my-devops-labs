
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

