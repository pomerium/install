# Pomerium Enterprise (Kustomize)

Kustomize manifests for deploying Pomerium Enterprise alongside the
[Pomerium Ingress Controller](https://github.com/pomerium/ingress-controller).
See the [Enterprise install guide](https://www.pomerium.com/docs/deploy/enterprise/install)
for a full walkthrough.

| Directory         | Description                                                                                 |
| ----------------- | ------------------------------------------------------------------------------------------- |
| `core`            | Ingress Controller with the databroker exposed (and auto-TLS) so the console can reach it.  |
| `console`         | Enterprise Console `Deployment`, `Service` and `pomerium-enterprise` namespace.             |
| `ic-console`      | `core` + `console`, with the Ingress Controller syncing routes from the console's API.      |
| `config-template` | Starter `ConfigMap`, `Secret` and `Ingress` for the console. Copy and edit before applying. |

```console
kubectl apply -k github.com/pomerium/install//enterprise/kustomize/core?ref=0-34-0
kubectl apply -k github.com/pomerium/install//enterprise/kustomize/console?ref=0-34-0
```

Use the release branch matching your Pomerium version as `ref` (see
[Branches](../../README.md#branches)). Image tags and the Ingress Controller ref
are kept in sync with the versions in the top-level `Makefile` by `make update`.
