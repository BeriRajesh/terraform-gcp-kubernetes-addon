#-----------------Manifest to deploy YAML files----------------------

resource "kubectl_manifest" "this" {
  count     = length(var.yaml_body)
  yaml_body = element(var.yaml_body, count.index)
}

#-----------------GKE Add-ons----------------------


#-----------------Kubernetes Add-ons----------------------

module "airflow" {
  count                       = var.enable_airflow ? 1 : 0
  name                        = var.name
  source                      = "./airflow"
  airflow_chart_version       = var.airflow_chart_version
  helm_config                 = var.airflow_helm_config
  addon_context               = local.airflow_context
  create_kubernetes_namespace = var.create_kubernetes_namespace
  kubernetes_namespace        = var.kubernetes_namespace
}