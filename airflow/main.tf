locals {
  name = try(length(var.kubernetes_namespace) > 0 ? var.kubernetes_namespace : "airflow")

  # https://github.com/bitnami/charts/tree/main/bitnami/airflow
  default_helm_config = {
    name             = var.name #"airflow-bitnami"
    chart            = "airflow"
    repository       = "https://airflow-helm.github.io/charts"
    version          = var.airflow_chart_version #"22.4.2"
    namespace        = var.kubernetes_namespace
    create_namespace = var.create_kubernetes_namespace
    values = sensitive([templatefile("${path.module}/values.yaml", {
      default_airflow_image_tag    = var.addon_context.default_airflow_image_tag    #"2.8.4-python3.9"
      airflow_executor             = var.addon_context.airflow_executor             #"CeleryExecutor"
      airflow_fernet_key           = var.addon_context.airflow_fernet_key           #""
      airflow_webserver_secret_key = var.addon_context.airflow_webserver_secret_key #""
      airflow_admin_username       = var.addon_context.airflow_admin_username       #"admin"
      airflow_admin_password       = var.addon_context.airflow_admin_password       #"ChangeMe-Admin-123!"
      airflow_admin_email          = var.addon_context.airflow_admin_email          #"admin@example.com"
      airflow_admin_first_name     = var.addon_context.airflow_admin_first_name     #"Airflow"
      airflow_admin_last_name      = var.addon_context.airflow_admin_last_name      #"Admin"
      airflow_scheduler_replicas   = var.addon_context.airflow_scheduler_replicas   #1
      airflow_web_replica_count    = var.addon_context.airflow_web_replica_count    #1
      airflow_worker_replica_count = var.addon_context.airflow_worker_replica_count #1
      triggerer_enabled            = var.addon_context.triggerer_enabled            #true
      airflow_web_service_type     = var.addon_context.airflow_web_service_type     #"ClusterIP"
      airflow_web_service_port     = var.addon_context.airflow_web_service_port     #8080
      dag_git_sync_enabled         = var.addon_context.dag_git_sync_enabled         #false
      dag_git_repo                 = var.addon_context.dag_git_repo                 #""
      dag_git_subpath              = var.addon_context.dag_git_subpath              #"dags"
      dag_git_branch               = var.addon_context.dag_git_branch               #"main"
      dag_git_sync_rev             = var.addon_context.dag_git_sync_rev             #"HEAD"
      dag_git_sync_wait            = var.addon_context.dag_git_sync_wait            #60
      ingress_enabled              = var.addon_context.ingress_enabled              #false
      ingress_class_name           = var.addon_context.ingress_class_name           #""
      ingress_path                 = var.addon_context.ingress_path                 #"/"
      ingress_host                 = var.addon_context.ingress_host                 #""
      airflow_service_account_name = var.addon_context.airflow_service_account_name #"airflow"
      gcp_service_account_email    = var.addon_context.gcp_service_account_email    #""
      enable_default_postgresql    = var.addon_context.enable_default_postgresql    #true
      enable_default_redis         = var.addon_context.enable_default_redis         #true
      airflow_db_host_name         = ""
      airflow_db_name              = ""
      airflow_db_user_name         = ""
      # MY_USERNAME                  = ""
      # MY_PASSWORD                  = ""
      # AWS_KEY_ID                   = ""
      # AWS_ACCESS_KEY               = ""
      # MY_VALUE                     = ""

      # airflow_host_name               = var.addon_context.airflow_host_name
      # gitsync_dags_repo               = var.addon_context.gitsync_dags_repo
      # gitsync_dags_branch             = var.addon_context.gitsync_dags_branch
      # gitsync_plugins_repo            = var.addon_context.gitsync_plugins_repo
      # gitsync_plugins_branch          = var.addon_context.gitsync_plugins_branch
      # dags_path                       = var.addon_context.dags_path
      # dags_repo_identifier            = var.addon_context.dags_repo_identifier
      # plugins_path                    = var.addon_context.plugins_path
      # plugins_repo_identifier         = var.addon_context.plugins_repo_identifier
      # airflow_db_host_name            = var.addon_context.airflow_db_host_name
      # airflow_db_user_name            = var.addon_context.airflow_db_user_name
      # airflow_db_name                 = var.addon_context.airflow_db_name
      # airflow_node_affinity_key       = var.addon_context.airflow_node_affinity_key
      # airflow_node_affinity_value     = var.addon_context.airflow_node_affinity_value
      # airflow_service_acount_arn      = var.addon_context.airflow_service_acount_arn
      # airflow_web_cpu                 = var.addon_context.airflow_web_cpu
      # airflow_web_memory              = var.addon_context.airflow_web_memory
      # airflow_web_replica_count       = var.addon_context.airflow_web_replica_count
      # airflow_scheduler_cpu           = var.addon_context.airflow_scheduler_cpu
      # airflow_scheduler_memory        = var.addon_context.airflow_scheduler_memory
      # airflow_scheduler_replica_count = var.addon_context.airflow_scheduler_replica_count
      # airflow_worker_cpu              = var.addon_context.airflow_worker_cpu
      # airflow_worker_memory           = var.addon_context.airflow_worker_memory
      # airflow_worker_replica_count    = var.addon_context.airflow_worker_replica_count
      # airflow_redis_cpu               = var.addon_context.airflow_redis_cpu
      # airflow_redis_memory            = var.addon_context.airflow_redis_memory
    })])
    description = "Apache Airflow v2 Helm chart deployment configuration"
  }

  helm_config = merge(local.default_helm_config, var.helm_config)
}

#-------------------------------------------------
#Airflow Helm Add-on
#-------------------------------------------------
module "helm_addon" {
  source = "../helm-addon"

  helm_config   = local.helm_config
  addon_context = var.addon_context
  depends_on = [
    resource.kubernetes_namespace_v1.this,
  ]
}

resource "kubernetes_namespace_v1" "this" {
  count = var.create_kubernetes_namespace && var.kubernetes_namespace != "kube-system" ? 1 : 0
  metadata {
    name = local.name
  }

  timeouts {
    delete = "15m"
  }

  lifecycle {
    ignore_changes = [
      metadata[0].labels,
      metadata[0].annotations,
    ]
  }
}
