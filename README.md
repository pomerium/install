# install

Installation configuration for Pomerium: Helm charts, Kustomize manifests and Terraform modules.

| Directory                                            | Description                                             |
| ---------------------------------------------------- | ------------------------------------------------------- |
| `zero/helm`                                          | Helm chart for Pomerium Zero                            |
| `enterprise/kustomize`                               | Kustomize manifests for Pomerium Enterprise             |
| `enterprise/terraform/kubernetes`                    | Terraform module for Pomerium Enterprise on Kubernetes  |
| `ingress-controller/terraform`                       | Terraform module for the Pomerium Ingress Controller    |
| `recipe/ingress-controller-enterprise-terraform-gke` | Terraform recipe combining the two modules above on GKE |

## Branches

This repository is not tagged. Instead, every Pomerium minor release has a release branch, named like the release branches in the other Pomerium repositories:

- `main` tracks the next release and may change at any time.
- `0-34-0`, `0-35-0`, ... hold the configuration for that release. The latest commit on the branch is the supported configuration, and picks up patch releases and fixes.

Reference a release branch when installing from this repository, for example:

```shell
kubectl apply -k github.com/pomerium/install//enterprise/kustomize/core?ref=0-34-0
```

```hcl
module "pomerium_ingress_controller" {
  source = "git::https://github.com/pomerium/install//ingress-controller/terraform?ref=0-34-0"
}
```

### Making a release

1. On `main`, set the versions in the `Makefile`, run `make update`, and merge.
2. Create the release branch from `main`, e.g. `git push origin main:0-35-0`.

The Helm chart is published from release branches whenever its version in `zero/helm/Chart.yaml` hasn't been published yet.

### Backporting

To apply a merged pull request to a release branch, label it `backport <branch>` (e.g. `backport 0-34-0`). A pull request against that branch is opened automatically. Patch releases are made the same way: backport a `make update` with the new versions.
