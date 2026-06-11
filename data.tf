data "google_client_config" "current" {}

resource "time_sleep" "dataplane" {
  create_duration = "10s"

  triggers = {
    data_plane_wait_arn = var.data_plane_wait_arn # this waits for the data plane to be ready
    gke_cluster_id      = var.gke_cluster_id      # this ties it to downstream resources
  }
}

# data "aws_eks_cluster" "eks_cluster" {
#   # this makes downstream resources wait for data plane to be ready
#   name = time_sleep.dataplane.triggers["aks_cluster_id"]
# }

data "google_container_cluster" "gke_cluster" {
  name     = var.gke_cluster_name
  location = var.gke_cluster_location
  project  = var.gcp_project_id
}