output "airflow" {
  description = "Map of attributes of the Helm release"
  value       = try(module.airflow[0], null)
}