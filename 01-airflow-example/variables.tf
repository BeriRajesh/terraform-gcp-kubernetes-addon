variable "project_id" {
  description = "GCP project ID containing the GKE cluster"
  type        = string
}

variable "cluster_name" {
  description = "GKE cluster name"
  type        = string
}

variable "cluster_location" {
  description = "GKE cluster location (region or zone)"
  type        = string
}

variable "namespace" {
  description = "Namespace for Airflow deployment"
  type        = string
  default     = "airflow"
}

variable "create_namespace" {
  description = "Whether Terraform should create the namespace"
  type        = bool
  default     = false
}

variable "helm_release_name" {
  description = "Helm release name for Airflow"
  type        = string
  default     = "airflow"
}

variable "airflow_chart_version" {
  description = "Version of airflow-helm chart"
  type        = string
  default     = "1.18.0"
}

variable "airflow_service_account_name" {
  description = "Kubernetes service account name for Airflow"
  type        = string
  default     = "airflow"
}

variable "gcp_service_account_email" {
  description = "GCP service account email for GKE Workload Identity"
  type        = string
  default     = ""
}

variable "dag_git_repo" {
  description = "Git repository for Airflow DAG sync"
  type        = string
  default     = ""
}

variable "dag_git_branch" {
  description = "Git branch for DAG sync"
  type        = string
  default     = "main"
}

variable "common_tags" {
  description = "Common tags map used by legacy shared locals"
  type        = map(any)
  default = {
    Authorizers    = ""
    Client         = ""
    Agency         = ""
    Job_Code       = ""
    costcenter     = ""
    Hyperion       = ""
    access-project = ""
    access-team    = ""
  }
}
