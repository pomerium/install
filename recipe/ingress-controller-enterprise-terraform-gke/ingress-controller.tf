
module "pomerium_ingress_controller" {
  source = "../../ingress-controller/terraform"

  enable_databroker = true
  image_tag         = var.ingress_controller_image_tag

  use_clustered_databroker          = var.use_clustered_databroker
  clustered_databroker_cluster_size = var.clustered_databroker_cluster_size
}
