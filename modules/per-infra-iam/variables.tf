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

variable "permissions_boundary" {
  description = "ARN of an IAM policy to attach as the permissions boundary of every role this module creates. Leave unset for no boundary. A boundary only caps a role — it grants nothing — so it must be a superset of every permission this module attaches, or the data plane will fail at runtime with AccessDenied."
  type        = string
  default     = null
}

variable "region" {
  description = "The AWS region to deploy the BYOC infrastructure into."
  type        = string
}

variable "spoken_name" {
  description = "The spoken name of the BYOC infrastructure, provided by ClickHouse."
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC the BYOC infrastructure is deployed into. Set it when the VPC is owned by another account and shared into this one through AWS RAM, so Karpenter is allowed to launch nodes into its subnets. Leave unset when this account owns the VPC."
  type        = string
  default     = null
}
