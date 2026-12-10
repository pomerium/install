This Terraform module installs the Pomerium Ingress Controller.

Docs: https://www.pomerium.com/docs/deploying/k8s/install

```terraform
module "pomerium_ingress_controller" {
    source = "git::https://github.com/pomerium/install//ingress-controller/terraform?ref=REF"
}
```

Where `REF` is a release branch matching your Pomerium version (e.g. `0-34-0`), `main`, or an individual commit.

