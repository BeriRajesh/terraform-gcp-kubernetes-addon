variable "yaml_body" {
  type        = list(any)
  default     = []
  description = ""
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


variable "airflow_chart_version" {
  description = "Should the module create the namespace"
  type        = any
  default     = null
}

variable "gke_cluster_id" {
  description = "GKE cluster ID"
  type        = string
}

variable "eks_cluster_domain" {
  description = "The domain for the EKS cluster"
  type        = string
  default     = ""
}

variable "eks_worker_security_group_id" {
  description = "EKS Worker Security group Id created by EKS module"
  type        = string
  default     = ""
}

variable "data_plane_wait_arn" {
  description = "Addon deployment will not proceed until this value is known. Set to node group/Fargate profile ARN to wait for data plane to be ready before provisioning addons"
  type        = string
  default     = ""
}

variable "auto_scaling_group_names" {
  description = "List of self-managed node groups autoscaling group names"
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Additional tags (e.g. `map('BusinessUnit`,`XYZ`)"
  type        = map(string)
  default     = {}
}

variable "gke_cluster_name" {
  description = "GKE cluster name"
  type        = string
  default     = null
}

variable "gke_cluster_location" {
  description = "GKE cluster location (region or zone)"
  type        = string
  default     = null
}

variable "gcp_project_id" {
  description = "GCP project ID hosting the GKE cluster"
  type        = string
  default     = null
}

variable "gke_workload_pool" {
  description = "GKE Workload Identity pool (for example: my-project.svc.id.goog)"
  type        = string
  default     = null
}

variable "gke_cluster_endpoint" {
  description = "GKE Kubernetes API server endpoint"
  type        = string
  default     = null
}

variable "gke_cluster_version" {
  description = "GKE Kubernetes cluster version"
  type        = string
  default     = null
}

variable "kubernetes_namespace" {
  description = "Kubernetes Namespace name"
  type        = string
  default     = ""
}

#-----------Apache Airflow ADDON-------------
variable "enable_airflow" {
  description = "Enable Airflow add-on"
  type        = bool
  default     = false
}

variable "airflow_helm_config" {
  description = "Apache Airflow v2 Helm Chart config"
  type        = any
  default     = {}
}

# variable "airflow_addon_context" {
#   description = "Airflow Addon Context"
#   type        = any
#   default     = {}
# }

variable "addon_context" {
  description = "Input configuration for the addon"
  type = object({
    default_airflow_image_tag    = string
    airflow_executor             = string
    airflow_fernet_key           = string
    airflow_webserver_secret_key = string
    airflow_admin_username       = string
    airflow_admin_password       = string
    airflow_admin_email          = string
    airflow_admin_first_name     = string
    airflow_admin_last_name      = string
    airflow_scheduler_replicas   = string
    airflow_web_replica_count    = string
    airflow_worker_replica_count = string
    triggerer_enabled            = string
    airflow_web_service_type     = string
    airflow_web_service_port     = string
    dag_git_sync_enabled         = string
    dag_git_repo                 = string
    dag_git_subpath              = string
    dag_git_branch               = string
    dag_git_sync_rev             = string
    dag_git_sync_wait            = string
    ingress_enabled              = string
    ingress_class_name           = string
    ingress_path                 = string
    ingress_host                 = string
    airflow_service_account_name = string
    gcp_service_account_email    = string
    enable_default_postgresql    = string
    enable_default_redis         = string
    # airflow_worker_cpu           = string
    # airflow_worker_memory        = string
  })
}