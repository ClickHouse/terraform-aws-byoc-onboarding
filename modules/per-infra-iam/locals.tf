# GENERATED FILE — DO NOT EDIT.
# This module is generated and published automatically by ClickHouse.
# Manual edits will be overwritten by the next sync.

locals {
  vpc_owner_account_id = coalesce(one(data.aws_vpc.vpc[*].owner_id), data.aws_caller_identity.caller.account_id)
  byoc_account_map = {
    dev        = 851725629656
    staging    = 767397831528
    production = 381492293576
  }
  dev_mgmt_base_name  = contains(["us-west-2"], var.region) ? "development-non-prod" : "dev-${var.region}"
  prod_mgmt_base_name = contains(["af-south-1", "ap-northeast-1", "ap-south-1", "ap-southeast-1", "ap-southeast-2", "ca-central-1", "eu-central-1", "eu-north-1", "eu-west-1", "eu-west-2", "us-east-1", "us-east-2", "us-west-2"], var.region) ? "prod-production-${var.region}" : "prod-${var.region}"
  data_plane_management_role_map = {
    dev        = "arn:aws:iam::662591887723:role/${local.dev_mgmt_base_name}-mgmt-DataPlaneMgmtRole"
    staging    = "arn:aws:iam::463754717262:role/non-prod-staging-${var.region}-mgmt-DataPlaneMgmtRole"
    production = "arn:aws:iam::426924874929:role/${local.prod_mgmt_base_name}-mgmt-DataPlaneMgmtRole"
  }
  argocd_byoc_role_map = {
    dev        = "arn:aws:iam::662591887723:role/${local.dev_mgmt_base_name}-mgmt-ArgoCDByocRole"
    staging    = "arn:aws:iam::463754717262:role/non-prod-staging-${var.region}-mgmt-ArgoCDByocRole"
    production = "arn:aws:iam::426924874929:role/${local.prod_mgmt_base_name}-mgmt-ArgoCDByocRole"
  }
}
