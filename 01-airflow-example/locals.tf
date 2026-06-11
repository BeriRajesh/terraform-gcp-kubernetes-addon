locals {
  tags = {}

  airflow_manifest = {
    airflow-fernet-key        = ""
    airflow-password          = ""
    airflow-secret-key        = ""
    airflow-app-user-password = ""
    airflow-redis-password    = ""
    id_ed25519                = ""
    id_ed25519_pub            = ""
    known_hosts               = ""
  }

  kubernetes_namespace = var.namespace

  airflow_addon_context = {
    default_airflow_image_tag    = "2.8.4-python3.9"
    airflow_executor             = "CeleryExecutor"
    airflow_fernet_key           = ""
    airflow_webserver_secret_key = ""
    airflow_admin_username       = "admin"
    airflow_admin_password       = "change-me"
    airflow_admin_email          = "admin@example.com"
    airflow_admin_first_name     = "Airflow"
    airflow_admin_last_name      = "Admin"
    airflow_scheduler_replicas   = "1"
    airflow_web_replica_count    = "1"
    airflow_worker_replica_count = "1"
    triggerer_enabled            = "true"
    airflow_web_service_type     = "ClusterIP"
    airflow_web_service_port     = "8080"
    dag_git_sync_enabled         = "false"
    dag_git_repo                 = var.dag_git_repo
    dag_git_subpath              = "dags"
    dag_git_branch               = var.dag_git_branch
    dag_git_sync_rev             = "HEAD"
    dag_git_sync_wait            = "60"
    ingress_enabled              = "false"
    ingress_class_name           = ""
    ingress_path                 = "/"
    ingress_host                 = ""
    airflow_service_account_name = var.airflow_service_account_name
    gcp_service_account_email    = var.gcp_service_account_email
    enable_default_postgresql    = "true"
    enable_default_redis         = "true"
  }
}
