locals {

  gke_workload_pool    = var.gke_workload_pool != null ? var.gke_workload_pool : try(data.google_container_cluster.gke_cluster.workload_identity_config[0].workload_pool, "")
  gke_cluster_endpoint = var.gke_cluster_endpoint != null ? var.gke_cluster_endpoint : "https://${data.google_container_cluster.gke_cluster.endpoint}"
  gke_cluster_version  = var.gke_cluster_version != null ? var.gke_cluster_version : data.google_container_cluster.gke_cluster.min_master_version

  # Configuration for managing add-ons via ArgoCD.
  addon_context = {
    # aws_caller_identity_account_id = ""
    # aws_caller_identity_arn        = ""
    gke_cluster_endpoint = local.gke_cluster_endpoint
    # cloud_partition_id             = "gcp"
    gke_cluster_id      = var.gke_cluster_id
    gke_workload_pool   = local.gke_workload_pool
    gke_oidc_issuer_url = local.gke_workload_pool
    tags                = var.tags
  }

  airflow_context = merge(
    local.addon_context, {
      default_airflow_image_tag    = var.enable_airflow ? var.addon_context.default_airflow_image_tag : null    #"2.8.4-python3.9"
      airflow_executor             = var.enable_airflow ? var.addon_context.airflow_executor : null             #"CeleryExecutor"
      airflow_fernet_key           = var.enable_airflow ? var.addon_context.airflow_fernet_key : null           #""
      airflow_webserver_secret_key = var.enable_airflow ? var.addon_context.airflow_webserver_secret_key : null #""
      airflow_admin_username       = var.enable_airflow ? var.addon_context.airflow_admin_username : null       #"admin"
      airflow_admin_password       = var.enable_airflow ? var.addon_context.airflow_admin_password : null       #"ChangeMe-Admin-123!"
      airflow_admin_email          = var.enable_airflow ? var.addon_context.airflow_admin_email : null          #"admin@example.com"
      airflow_admin_first_name     = var.enable_airflow ? var.addon_context.airflow_admin_first_name : null     #"Airflow"
      airflow_admin_last_name      = var.enable_airflow ? var.addon_context.airflow_admin_last_name : null      #"Admin"
      airflow_scheduler_replicas   = var.enable_airflow ? var.addon_context.airflow_scheduler_replicas : null   #1
      airflow_web_replica_count    = var.enable_airflow ? var.addon_context.airflow_web_replica_count : null    #1
      airflow_worker_replica_count = var.enable_airflow ? var.addon_context.airflow_worker_replica_count : null #1
      # airflow_worker_cpu              = var.enable_airflow ? var.airflow_addon_context.airflow_worker_cpu : null
      # airflow_worker_memory           = var.enable_airflow ? var.airflow_addon_context.airflow_worker_memory : null
      triggerer_enabled            = var.enable_airflow ? var.addon_context.triggerer_enabled : null            #true
      airflow_web_service_type     = var.enable_airflow ? var.addon_context.airflow_web_service_type : null     #"ClusterIP"
      airflow_web_service_port     = var.enable_airflow ? var.addon_context.airflow_web_service_port : null     #8080
      dag_git_sync_enabled         = var.enable_airflow ? var.addon_context.dag_git_sync_enabled : null         #false
      dag_git_repo                 = var.enable_airflow ? var.addon_context.dag_git_repo : null                 #""
      dag_git_subpath              = var.enable_airflow ? var.addon_context.dag_git_subpath : null              #"dags"
      dag_git_branch               = var.enable_airflow ? var.addon_context.dag_git_branch : null               #"main"
      dag_git_sync_rev             = var.enable_airflow ? var.addon_context.dag_git_sync_rev : null             #"HEAD"
      dag_git_sync_wait            = var.enable_airflow ? var.addon_context.dag_git_sync_wait : null            #60
      ingress_enabled              = var.enable_airflow ? var.addon_context.ingress_enabled : null              #false
      ingress_class_name           = var.enable_airflow ? var.addon_context.ingress_class_name : null           #""
      ingress_path                 = var.enable_airflow ? var.addon_context.ingress_path : null                 #"/"
      ingress_host                 = var.enable_airflow ? var.addon_context.ingress_host : null                 #""
      airflow_service_account_name = var.enable_airflow ? var.addon_context.airflow_service_account_name : null #"airflow"
      gcp_service_account_email    = var.enable_airflow ? var.addon_context.gcp_service_account_email : null    #""
      enable_default_postgresql    = var.enable_airflow ? var.addon_context.enable_default_postgresql : null    #true
      enable_default_redis         = var.enable_airflow ? var.addon_context.enable_default_redis : null         #true
      # airflow_host_name               = var.enable_airflow ? var.airflow_addon_context.airflow_host_name : null
      # gitsync_dags_repo               = var.enable_airflow ? var.airflow_addon_context.gitsync_dags_repo : null
      # gitsync_dags_branch             = var.enable_airflow ? var.airflow_addon_context.gitsync_dags_branch : null
      # gitsync_plugins_repo            = var.enable_airflow ? var.airflow_addon_context.gitsync_plugins_repo : null
      # gitsync_plugins_branch          = var.enable_airflow ? var.airflow_addon_context.gitsync_plugins_branch : null
      # dags_path                       = var.enable_airflow ? var.airflow_addon_context.dags_path : null
      # dags_repo_identifier            = var.enable_airflow ? var.airflow_addon_context.dags_repo_identifier : null
      # plugins_path                    = var.enable_airflow ? var.airflow_addon_context.plugins_path : null
      # plugins_repo_identifier         = var.enable_airflow ? var.airflow_addon_context.plugins_repo_identifier : null
      # airflow_node_affinity_key       = var.enable_airflow ? var.airflow_addon_context.airflow_node_affinity_key : null
      # airflow_node_affinity_value     = var.enable_airflow ? var.airflow_addon_context.airflow_node_affinity_value : null
      # airflow_db_host_name            = var.enable_airflow ? var.airflow_addon_context.airflow_db_host_name : null
      # airflow_db_user_name            = var.enable_airflow ? var.airflow_addon_context.airflow_db_user_name : null
      # airflow_db_name                 = var.enable_airflow ? var.airflow_addon_context.airflow_db_name : null
      # airflow_service_acount_arn      = var.enable_airflow ? var.airflow_addon_context.airflow_service_acount_arn : null
      # airflow_web_cpu                 = var.enable_airflow ? var.airflow_addon_context.airflow_web_cpu : null
      # airflow_web_memory              = var.enable_airflow ? var.airflow_addon_context.airflow_web_memory : null
      # airflow_scheduler_cpu           = var.enable_airflow ? var.airflow_addon_context.airflow_scheduler_cpu : null
      # airflow_scheduler_memory        = var.enable_airflow ? var.airflow_addon_context.airflow_scheduler_memory : null
      # airflow_scheduler_replica_count = var.enable_airflow ? var.airflow_addon_context.airflow_scheduler_replica_count : null
      # airflow_redis_cpu               = var.enable_airflow ? var.airflow_addon_context.airflow_redis_cpu : null
      # airflow_redis_memory            = var.enable_airflow ? var.airflow_addon_context.airflow_redis_memory : null
      # airflow_tg_arn                  = var.enable_airflow ? var.airflow_addon_context.airflow_tg_arn : null
    }
  )
}
