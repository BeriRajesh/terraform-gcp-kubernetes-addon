## GKE Airflow Example

This example deploys Apache Airflow to an existing GKE cluster using the parent module.

### Prerequisites

- Terraform `>= 1.3`
- `gcloud` authenticated to the target project
- A reachable existing GKE cluster

### Example `terraform.tfvars`

```hcl
project_id                   = "my-gcp-project"
cluster_name                 = "my-gke-cluster"
cluster_location             = "us-central1"
namespace                    = "airflow"
create_namespace             = true
helm_release_name            = "airflow"
airflow_chart_version        = "1.18.0"
airflow_service_account_name = "airflow"
gcp_service_account_email    = "airflow-sa@my-gcp-project.iam.gserviceaccount.com"
dag_git_repo                 = "git@github.com:my-org/airflow-dags.git"
dag_git_branch               = "main"
```

### Deploy

```bash
terraform init
terraform plan
terraform apply
```
