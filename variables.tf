# GENERATED FILE — DO NOT EDIT.
# This module is generated and published automatically by ClickHouse.
# Manual edits will be overwritten by the next sync.

variable "byoc_env" {
  default     = "production"
  description = "The ClickHouse BYOC environment. External customers must leave this at \"production\" (the default) and must not change it; dev and staging are for internal ClickHouse use only."
  type        = string
  validation {
    error_message = "byoc_env must be one of: dev, staging, or production"
    condition     = contains(["dev", "staging", "production"], var.byoc_env)
  }
}

variable "external_id" {
  description = "Unique identifier for role assumption, provided by ClickHouse."
  type        = string
}

variable "include_iam_write_permissions" {
  default     = true
  description = "Grant write permissions for IAM roles, policies, instance profiles and OIDC providers. Set false for bring-your-own-IAM onboarding."
  type        = bool
}

variable "include_kms_permissions" {
  description = "Grant KMS permissions for envelope encryption of EKS secrets. Set true only if ClickHouse instructs you to use ClickHouse-managed KMS keys."
  type        = bool
  default     = false
}

variable "include_tde_permissions" {
  description = "Grant permissions to provision the shared resources for Transparent Data Encryption (TDE): one delegate IAM role and one default KMS key per BYOC infrastructure, both scoped by tag. The management role cannot use the key itself; only the TDE delegate role can, through the key policy. Set true before enabling TDE for a BYOC infrastructure."
  type        = bool
  default     = false
}

variable "include_vpc_write_permissions" {
  default     = true
  description = "Grant VPC create and delete permissions. Set false for bring-your-own-VPC onboarding."
  type        = bool
}

variable "permissions_boundary" {
  description = "ARN of an IAM policy to attach as the permissions boundary of ClickHouseManagementRole. Leave unset for no boundary. A boundary only caps the role — it grants nothing — so it must be a superset of every permission this module attaches, or ClickHouse Cloud will fail to manage your infrastructure."
  type        = string
  default     = null
}

variable "vpc_ids" {
  default = [
  ]
  description = "IDs of the VPCs that the BYOC infrastructure uses, for bring-your-own-VPC onboarding. When set, ClickHouse can launch EC2 instances only in these VPCs. Used only when include_vpc_write_permissions is false."
  type        = list(string)
  validation {
    error_message = "Each vpc_ids entry must be a VPC ID, such as vpc-0abc1234."
    condition     = alltrue([for id in var.vpc_ids : can(regex("^vpc-[0-9a-f]+$", id))])
  }
}
