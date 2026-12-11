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
  description = "Unique identifier for role assumption"
  type        = string
}

variable "include_iam_write_permissions" {
  default     = true
  description = "Whether to include IAM write permissions"
  type        = bool
}

variable "include_kms_permissions" {
  description = "Whether to include KMS permissions"
  type        = bool
  default     = false
}

variable "include_tde_permissions" {
  description = "Whether to let the ClickHouse Management Role provision the BYOC+TDE shared resources in this account: one TDE delegate IAM role and one default KMS key (KEK) per infra. Runtime Encrypt/Decrypt is NOT granted here — only the TDE delegate role can use the key, via the key policy."
  type        = bool
  default     = false
}

variable "include_vpc_write_permissions" {
  default     = true
  description = "Whether to include VPC write permissions"
  type        = bool
}

variable "permissions_boundary" {
  description = "ARN of an IAM policy to attach as the permissions boundary of the ClickHouse Management Role. Leave unset for no boundary. A boundary only caps the role — it grants nothing — so it must be a superset of every permission this module attaches, or ClickHouse Cloud will fail to manage your infrastructure."
  type        = string
  default     = null
}
