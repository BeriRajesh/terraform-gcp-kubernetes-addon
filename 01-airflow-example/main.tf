# Only for default terraform blocks, such as backend. Create seperate tf file(s) for source or module block(s). Use locals.tf for data block.

# Terraform Remote State
# terraform {
#   cloud {
#     organization = "omg-ann"
#     workspaces {
#       name = "ann41influencer-aue1-env-prod-services-influencer-eks01-addons-airflow02"
#     }
#   }
#   # backend "s3" {}
# }

# Terraform data sources


# Terraform data blocks - uncomment required data block(s) or add another data block as necessary

## The data block to retrieve state data for secure baseline from a Terraform backend
