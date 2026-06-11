# common tags for all the resouces as per Annalect's tagging strategy

locals {
  tags_all = {
    Authorizers    = var.common_tags["Authorizers"]
    Client         = var.common_tags["Client"]
    Agency         = var.common_tags["Agency"]
    "Job Code"     = var.common_tags["Job_Code"]
    costcenter     = var.common_tags["costcenter"]
    Project        = var.common_tags["costcenter"]
    Hyperion       = var.common_tags["Hyperion"]
    access-project = var.common_tags["access-project"]
    access-team    = var.common_tags["access-team"]
    Application    = var.common_tags["access-project"]
  }
  tags_default = {
    Authorizers    = var.common_tags["Authorizers"]
    access-project = var.common_tags["access-project"]
    access-team    = var.common_tags["access-team"]
    costcenter     = var.common_tags["costcenter"]
    Project        = var.common_tags["costcenter"]
  }
  tags_infra = {
    Authorizers    = var.common_tags["Authorizers"]
    Client         = var.common_tags["Client"]
    Agency         = var.common_tags["Agency"]
    Client         = "internal"
    Agency         = "ANN"
    costcenter     = "annalect-internal-infra"
    Project        = "annalect-internal-infra"
    access-project = "infra"
    access-team    = "devops"
  }
  # tags_lambda = {
  #   Authorizers    = var.common_tags["Authorizers"]
  #   access-project = var.common_tags["access-project"]
  #   access-team    = var.common_tags["access-team"]
  #   costcenter     = var.common_tags["costcenter"]
  #   Project        = var.common_tags["costcenter"]
  # }
  # tags_ec2 = {
  #   Application           = var.common_tags["Application"]
  #   ServiceGroup          = var.common_tags["ServiceGroup"]
  #   tower                 = var.common_tags["Application"]
  #   monitoring            = var.common_tags["monitoring"]
  #   Approver              = var.common_tags["Approver"]
  #   Compliance            = var.common_tags["Compliance"]
  #   OS                    = var.common_tags["OS"]
  #   Owner                 = var.common_tags["Owner"]
  #   "Patch Group"         = var.common_tags["Patch_Group"]
  #   "Protection Tier"     = var.common_tags["Protection_Tier"]
  #   "Roll up"             = var.common_tags["Roll_up"]
  #   Scope                 = var.common_tags["Scope"]
  #   "Service Hours"       = var.common_tags["Service_Hours"]
  #   "Data Classification" = var.common_tags["Data_Classification"]
  #   Client                = var.common_tags["Client"]
  #   backup                = true
  # }
  # tags_workspaces = {
  #   Approver       = var.common_tags["Approver"]
  #   Compliance     = var.common_tags["Compliance"]
  #   OS             = var.common_tags["OS"]
  #   Owner          = var.common_tags["Owner"]
  #   access-project = var.common_tags["access-project"]
  #   access-team    = var.common_tags["access-team"]
  #   costcenter     = var.common_tags["costcenter"]
  #   Project        = var.common_tags["costcenter"]
  # }
  # tags_s3 = {
  #   "Data Retention" = "s3_lifecycle_rule"
  #   access-project   = coalesce(var.common_tags["access-project"], "internal")
  #   access-team      = coalesce(var.common_tags["access-team"], "devops")
  #   access-account   = local.aws_account_name
  #   Environment      = var.common_tags["Environment"]
  # }
  # tags_redshift = {
  #   "Data Classification" = var.common_tags["Data_Classification"]
  #   "Data Retention"      = var.common_tags["Data_Retention"]
  #   Owner                 = var.common_tags["Owner"]
  #   backup                = true
  #   access-project        = var.common_tags["access-project"]
  #   access-team           = var.common_tags["access-team"]
  #   costcenter            = var.common_tags["costcenter"]
  #   Project               = var.common_tags["costcenter"]
  # }
  # tags_rds = {
  #   "Data Classification" = var.common_tags["Data_Classification"]
  #   "Data Retention"      = var.common_tags["Data_Retention"]
  #   Owner                 = var.common_tags["Owner"]
  #   backup                = true
  #   access-project        = var.common_tags["access-project"]
  #   access-team           = var.common_tags["access-team"]
  #   costcenter            = var.common_tags["costcenter"]
  #   Project               = var.common_tags["costcenter"]
  # }
  # tags_ebs = {
  #   Application           = var.common_tags["Application"]
  #   "Data Classification" = var.common_tags["Data_Classification"]
  #   "Data Retention"      = var.common_tags["Data_Retention"]
  #   "Patch Group"         = var.common_tags["Patch_Group"]
  #   backup                = true
  #   access-project        = var.common_tags["access-project"]
  #   access-team           = var.common_tags["access-team"]
  #   costcenter            = var.common_tags["costcenter"]
  #   Project               = var.common_tags["costcenter"]
  # }
  # tags_glacier = {
  #   "Data Classification" = var.common_tags["Data_Classification"]
  #   "Data Retention"      = var.common_tags["Data_Retention"]
  #   access-project        = var.common_tags["access-project"]
  #   access-team           = var.common_tags["access-team"]
  #   costcenter            = var.common_tags["costcenter"]
  #   Project               = var.common_tags["costcenter"]
  # }
  # tags_subnet = {
  #   Placement      = var.common_tags["Placement"]
  #   access-project = var.common_tags["access-project"]
  #   access-team    = var.common_tags["access-team"]
  #   costcenter     = var.common_tags["costcenter"]
  #   Project        = var.common_tags["costcenter"]
  # }
  # tags_emr = {
  #   Authorizers    = var.common_tags["Authorizers"]
  #   access-project = var.common_tags["access-project"]
  #   access-team    = var.common_tags["access-team"]
  #   costcenter     = var.common_tags["costcenter"]
  #   Project        = var.common_tags["costcenter"]
  # }
  # tags_iam_user = {
  #   Client         = "internal"
  #   Agency         = "ANN"
  #   costcenter     = "annalect-internal-infra"
  #   Project        = "annalect-internal-infra"
  #   access-project = "infra"
  #   access-team    = "devops"
  #   user-type      = var.common_tags["user-type"]
  #   contact-email  = var.common_tags["contact-email"]
  # }
  # tags_iam = {
  #   Client         = "internal"
  #   Agency         = "ANN"
  #   costcenter     = "annalect-internal-infra"
  #   Project        = "annalect-internal-infra"
  #   access-project = "infra"
  #   access-team    = "devops"
  # }
  standard_tags_map = {
    default = merge(
      local.tags_default,
    )
    # infra = merge(
    #   local.tags_infra,
    # )
    # ec2 = merge(
    #   local.tags_ec2
    # )
    # emr = merge(
    #   local.tags_emr
    # )
    # s3 = merge(
    #   local.tags_s3
    # )
    # ebs = merge(
    #   local.tags_ebs
    # )
    # glacier = merge(
    #   local.tags_glacier
    # )
    # iam = merge(
    #   local.tags_iam
    # )
    # iam_user = merge(
    #   local.tags_iam_user
    # )
    # redshift = merge(
    #   local.tags_redshift
    # )
    # rds = merge(
    #   local.tags_rds
    # )
    # cloudfront = merge(
    #   local.tags_default
    # )
    # workspaces = merge(
    #   local.tags_workspaces
    # )
    # loadbalancer = merge(
    #   local.tags_default
    # )
    # ecs_cluster = merge(
    #   local.tags_default
    # )
    # ecs_service = merge(
    #   local.tags_default
    # )
    # ecs_task = merge(
    #   local.tags_default
    # )
    # lambda = merge(
    #   local.tags_lambda
    # )
  }
}