output "release_metadata" {
  description = "Map of attributes of the Helm release metadata"
  value       = module.helm_addon.release_metadata
}

# output "irsa_arn" {
#   description = "IAM role ARN for the service account"
#   value       = null
# }

# output "irsa_name" {
#   description = "IAM role name for the service account"
#   value       = null
# }

output "service_account" {
  description = "Name of Kubernetes service account"
  value       = null
}
