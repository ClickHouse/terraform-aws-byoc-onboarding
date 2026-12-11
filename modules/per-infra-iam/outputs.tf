# GENERATED FILE — DO NOT EDIT.
# This module is generated and published automatically by ClickHouse.
# Manual edits will be overwritten by the next sync.

output "argocd_role_arn" {
  value = aws_iam_role.role_argocd.arn
}

output "ch_s3_role_arn" {
  value = aws_iam_role.role_clickhouse_s3_access.arn
}

output "data_plane_management_role_arn" {
  value = aws_iam_role.role_data_plane_management.arn
}

output "tde_delegate_role_arn" {
  value = aws_iam_role.role_tde_delegate.arn
}
