module "kubernetes_addons" {
  source = "./.."
  name   = var.helm_release_name

  gke_cluster_name      = data.google_container_cluster.gke_cluster.name
  gke_cluster_location  = var.cluster_location
  gcp_project_id        = var.project_id
  gke_cluster_id        = data.google_container_cluster.gke_cluster.id
  gke_cluster_endpoint  = "https://${data.google_container_cluster.gke_cluster.endpoint}"
  gke_workload_pool     = try(data.google_container_cluster.gke_cluster.workload_identity_config[0].workload_pool, "")
  gke_cluster_version   = data.google_container_cluster.gke_cluster.min_master_version
  enable_airflow        = true
  airflow_chart_version = var.airflow_chart_version
  yaml_body             = data.kubectl_path_documents.docs.documents

  addon_context               = local.airflow_addon_context
  create_kubernetes_namespace = var.create_namespace
  kubernetes_namespace        = local.kubernetes_namespace

  tags       = local.tags
  depends_on = [data.kubectl_path_documents.docs]
}
