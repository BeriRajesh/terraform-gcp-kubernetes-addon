locals {
  gke_host = "https://${data.google_container_cluster.gke_cluster.endpoint}"
}

provider "google" {
  project = var.project_id
  access_token = "ya29.a0ATkoCc7po_lT-DU_Qpx2PhTZyf-vPcKORym01wRpHJ36dU5-BlK8QRtVxWVpXxdVnCtakXVY48IkCcGpEKzBunoWNwlq48ZUshKrAl7FYo6kJRHlNPvPCcAxWFLfk9xVCph5LWHuDcqa85bHACXG2eJ_RTwy03a3KfdTs8i0Bz1gpfiL4-5hGR9yJOKLSIRYeWdBcek9PK2fZ6BrlaIjZStPiAmQyXtmI5xPWoKyFyNaQv0CPz14Byi7QbiJ6H6RBpYEfQVvPu5Fq8blmQFKWy5vYwkzNEidIhBXvnB979dBfrFklGGT8y3-W1WbttMd2StuBloS6KwQ8uyxFx1rcaCVP_BcZKYtBgUwbs97aCgYKAd8SARYSFQHGX2Mih_VSyrI8lBiCVOsl5bNG7A0367"
}

provider "kubernetes" {
  host                   = local.gke_host
  token                  = data.google_client_config.current.access_token
  cluster_ca_certificate = base64decode(data.google_container_cluster.gke_cluster.master_auth[0].cluster_ca_certificate)
}

provider "helm" {
  kubernetes {
    host                   = local.gke_host
    token                  = data.google_client_config.current.access_token
    cluster_ca_certificate = base64decode(data.google_container_cluster.gke_cluster.master_auth[0].cluster_ca_certificate)
  }
}

provider "kubectl" {
  load_config_file       = false
  host                   = local.gke_host
  token                  = data.google_client_config.current.access_token
  cluster_ca_certificate = base64decode(data.google_container_cluster.gke_cluster.master_auth[0].cluster_ca_certificate)
}
