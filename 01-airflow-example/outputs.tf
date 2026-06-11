output "gke_cluster_id" {
  description = "ID of the target GKE cluster"
  value       = data.google_container_cluster.gke_cluster.id
}

output "gke_cluster_name" {
  description = "Name of the target GKE cluster"
  value       = data.google_container_cluster.gke_cluster.name
}

output "gke_cluster_location" {
  description = "Location of the target GKE cluster"
  value       = data.google_container_cluster.gke_cluster.location
}

output "airflow" {
  description = "Airflow addon deployment output"
  value       = module.kubernetes_addons.airflow
}
