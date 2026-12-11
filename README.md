# ClickHouse BYOC AWS Onboarding — Management Role

[![Lint](https://github.com/ClickHouse/terraform-aws-byoc-onboarding/actions/workflows/lint.yaml/badge.svg)](https://github.com/ClickHouse/terraform-aws-byoc-onboarding/actions/workflows/lint.yaml)

> **GENERATED MODULE — do not edit.**
> This module is generated and published automatically by ClickHouse.
> Manual edits will be overwritten by the next sync.

This Terraform module provisions the `ClickHouseManagementRole` IAM role and its
policies in your AWS account. ClickHouse Cloud assumes this role to manage the
BYOC (Bring Your Own Cloud) infrastructure on your behalf. It grants the same
permission set as the CloudFormation onboarding template.

> [!IMPORTANT]
> Keep `byoc_env = "production"` (this is the default). Do **not** change it.
> `production` is the only supported value for customer onboarding. Setting any
> other value points the trust policy at a non-production ClickHouse account and
> will break onboarding.

## Usage

```hcl
module "clickhouse_onboarding" {
  source  = "ClickHouse/byoc-onboarding/aws"
  version = "<version>"

  # Required — provided by ClickHouse during BYOC onboarding
  external_id = "<external-id-provided-by-clickhouse>"
}

output "clickhouse_management_role_arn" {
  value = module.clickhouse_onboarding.clickhouse_management_role_arn
}
```

Replace `<version>` with the latest version from the
[Terraform Registry](https://registry.terraform.io/modules/ClickHouse/byoc-onboarding/aws)
or the [releases page](https://github.com/ClickHouse/terraform-aws-byoc-onboarding/releases)
— always use the latest release.

To source the module from GitHub instead of the registry, use
`source = "github.com/ClickHouse/terraform-aws-byoc-onboarding?ref=<version>"`
and drop the `version` argument.

The module is also published as a tarball at
`https://s3.us-east-2.amazonaws.com/clickhouse-public-resources.clickhouse.cloud/tf/byoc.tar.gz`,
which can be used as `source` directly; the registry module above is the
recommended source.

For bring-your-own-IAM onboarding, also apply the
[`per-infra-iam`](modules/per-infra-iam) submodule for each infra.

Report the `clickhouse_management_role_arn` output back to ClickHouse to
complete onboarding.

## Inputs

| Name                            | Description                                                                                                | Type     | Default                      | Required |
| ------------------------------- | ---------------------------------------------------------------------------------------------------------- | -------- | ---------------------------- | :------: |
| `external_id`                   | Unique identifier for role assumption, provided by ClickHouse.                                              | `string` | n/a                          |   yes    |
| `include_vpc_write_permissions` | Grant VPC create/delete permissions. Set `false` for bring-your-own-VPC onboarding.                          | `bool`   | `true`                       |    no    |
| `include_iam_write_permissions` | Grant IAM role, policy, instance profile and OIDC provider write permissions. Set `false` for bring-your-own-IAM onboarding. | `bool`   | `true`                       |    no    |
| `include_kms_permissions`       | Grant KMS permissions for EKS secret envelope encryption. Set `true` only if instructed to use ClickHouse-managed KMS keys. | `bool`   | `false`                      |    no    |
| `include_tde_permissions`       | Grant KMS permissions for provisioning the BYOC+TDE shared resources (one delegate IAM role + one default KMS key per infra, tag-scoped, no key use). Set `true` before enabling TDE for an infra. | `bool`   | `false`                      |    no    |
| `permissions_boundary`          | ARN of an IAM policy to attach as the permissions boundary of `ClickHouseManagementRole`. Set this if your organization mandates boundaries on every role. See the warning below.                  | `string` | `null` (no boundary)         |    no    |

> `byoc_env` exists for internal ClickHouse use only. Leave it at its default
> (`production`). See the note above.

## Permissions boundary

`permissions_boundary` attaches an existing IAM policy as the boundary of
`ClickHouseManagementRole`. A boundary **caps** the role and grants nothing, so
it must be a superset of every permission this module attaches — including the
optional groups you enable — or ClickHouse Cloud will be unable to manage your
infrastructure. Widen it whenever a new module release adds permissions.

Two limits are worth knowing before you rely on it:

- A boundary applies to roles only. The `ClickHouse-*-Policy` managed policies,
  the OIDC provider and any instance profiles this deployment creates are not
  boundable resources in AWS.
- Service-linked roles (`iam:CreateServiceLinkedRole` for `eks`,
  `eks-nodegroup` and `vpc-lattice`) cannot carry a boundary at all — AWS does
  not accept one on that API. An organization policy that requires a boundary on
  every `iam:Create*` call needs a carve-out for those.

## Outputs

| Name                             | Description                                                        |
| -------------------------------- | ------------------------------------------------------------------ |
| `clickhouse_management_role_arn` | ARN of the created management role — report back to ClickHouse.    |

## Requirements

| Name         | Version       |
| ------------ | ------------- |
| terraform    | `>= 1.3`      |
| aws provider | `>= 6.0, < 7` |

## Changelog

See [CHANGELOG.md](CHANGELOG.md) for the changes in each release.

## Development

The `*.tf` files and this README are generated by ClickHouse; open an issue
instead of a pull request to change them. CI runs `terraform fmt`,
`terraform validate` and [TFLint](https://github.com/terraform-linters/tflint)
on every pull request. To run the same checks locally:

```sh
terraform fmt -check -recursive
tflint --init
tflint --recursive --config "$PWD/.tflint.hcl"
```
