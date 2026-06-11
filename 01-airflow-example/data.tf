data "google_client_config" "current" {}

data "google_container_cluster" "gke_cluster" {
  name     = var.cluster_name
  location = var.cluster_location
  project  = var.project_id
}

data "kubectl_path_documents" "docs" {
  pattern = "./manifests/*.yaml"
  vars = {
    airflow-fernet-key        = local.airflow_manifest["airflow-fernet-key"]
    airflow-password          = local.airflow_manifest["airflow-password"]
    airflow-secret-key        = local.airflow_manifest["airflow-secret-key"]
    airflow-app-user-password = local.airflow_manifest["airflow-app-user-password"]
    airflow-redis-password    = local.airflow_manifest["airflow-redis-password"]
    id_ed25519                = local.airflow_manifest["id_ed25519"]
    id_ed25519_pub            = local.airflow_manifest["id_ed25519_pub"]
    known_hosts               = local.airflow_manifest["known_hosts"]
    kubernetes_namespace      = local.kubernetes_namespace
    airflow_logs_path         = ""
  }
}
