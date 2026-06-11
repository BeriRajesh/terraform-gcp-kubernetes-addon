variable "helm_config" {
  description = "Helm provider config for the airflow."
  type        = any
  default     = {}
}

variable "kubernetes_namespace" {
  description = "Kubernetes Namespace name"
  type        = string
  default     = null
}

variable "name" {
  description = "Name of airflow"
  type        = string
  default     = null
}

variable "create_kubernetes_namespace" {
  description = "Should the module create the namespace"
  type        = bool
  default     = null
}

variable "airflow_chart_name" {
  description = "Should the module create the namespace"
  type        = any
  default     = null
}

variable "airflow_chart_version" {
  description = "Should the module create the namespace"
  type        = any
  default     = null
}

# variable "addon_context" {
#   description = "Input configuration for the addon"
#   type = object({
#     default_airflow_image_tag    = string
#     airflow_executor             = string
#     airflow_fernet_key           = string
#     airflow_webserver_secret_key = string
#     airflow_admin_username       = string
#     airflow_admin_password       = string
#     airflow_admin_email          = string
#     airflow_admin_first_name     = string
#     airflow_admin_last_name      = string
#     airflow_scheduler_replicas   = string
#     airflow_worker_replica_count             = string
#     triggerer_enabled            = string
#     airflow_web_service_type     = string
#     airflow_web_service_port     = string
#     dag_git_sync_enabled         = string
#     dag_git_repo                 = string
#     dag_git_subpath              = string
#     dag_git_branch               = string
#     dag_git_sync_rev             = string
#     dag_git_sync_wait            = string
#     ingress_enabled              = string
#     ingress_class_name           = string
#     ingress_path                 = string
#     ingress_host                 = string
#     airflow_service_account_name = string
#     managed_identity_client_id   = string
#     enable_default_postgresql    = string
#     enable_default_redis         = string
#     # aws_caller_identity_account_id  = string
#     # aws_caller_identity_arn         = string
#     # aws_eks_cluster_endpoint        = string
#     # aws_partition_id                = string
#     #aws_region_name                 = string
#     eks_cluster_id                  = string
#     eks_oidc_issuer_url             = string
#     eks_oidc_provider_arn           = string
#     tags                            = map(string)
#     airflow_host_name               = string
#     gitsync_dags_repo               = string
#     gitsync_dags_branch             = string
#     gitsync_plugins_repo            = string
#     gitsync_plugins_branch          = string
#     dags_path                       = string
#     airflow_node_affinity_key       = string
#     airflow_node_affinity_value     = string
#     dags_repo_identifier            = string
#     plugins_path                    = string
#     plugins_repo_identifier         = string
#     airflow_db_host_name            = string
#     airflow_db_user_name            = string
#     airflow_db_name                 = string
#     airflow_service_acount_arn      = string
#     airflow_web_cpu                 = string
#     airflow_web_memory              = string
#     airflow_web_replica_count       = string
#     airflow_scheduler_cpu           = string
#     airflow_scheduler_memory        = string
#     airflow_scheduler_replica_count = string
#     airflow_worker_cpu              = string
#     airflow_worker_memory           = string
#     airflow_worker_replica_count    = string
#     airflow_redis_cpu               = string
#     airflow_redis_memory            = string
#     airflow_tg_arn                  = string
#   })
# }

variable "addon_context" {
  description = "Input configuration for the addon"
  type        = any
}