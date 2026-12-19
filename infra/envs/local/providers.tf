provider "kubernetes" {
  host                   = module.kind.endpoint
  cluster_ca_certificate = module.kind.cluster_ca_certificate
  client_certificate     = module.kind.client_certificate
  client_key             = module.kind.client_key
}

provider "helm" {
  kubernetes = {
    host                   = module.kind.endpoint
    cluster_ca_certificate = module.kind.cluster_ca_certificate
    client_certificate     = module.kind.client_certificate
    client_key             = module.kind.client_key
  }
}

