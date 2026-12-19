module "kind" {
  source = "../../modules/kind-cluster"
}

data "kubernetes_nodes" "all" {
  depends_on = [module.kind]
}
