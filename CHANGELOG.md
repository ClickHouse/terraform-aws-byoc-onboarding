# Changelog

All notable changes to this module are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [3.2.0] - 2026-12-29

### Changed

- Allow clickhouse-byoc tag only at create time
- Drop EC2 Modify actions and scope RunInstances to BYOC VPC

### Fixed

- Limit CloudWatch Logs reads to /aws/eks/clickhouse-cloud-*

## [3.1.1] - 2026-12-15

### Fixed

- Broken links in the READMEs on the Terraform Registry (the changelog and the
  `per-infra-iam` submodule).

## [3.1.0] - 2026-12-11

### Changed

- Move OIDC provider write permissions to the IAM extended policy
- Add IAM actions for aws-load-balancer-controller v3 and newer EBS CSI drivers
- Split generated AWS module into standard files

### Fixed

- Scope per-infra DataPlaneManagement S3 access to the infra region

## [3.0.0] - 2026-12-04

First release from this repository. The module code is unchanged from
v2.5.1 of terraform-byoc-onboarding; only the source address changes.

### Added

- CI checks for `terraform fmt`, `terraform validate` and TFLint, and validation of
  pull request titles against Conventional Commits.

### Changed

- The module moved from `modules/aws` of
  [terraform-byoc-onboarding](https://github.com/ClickHouse/terraform-byoc-onboarding)
  to the root of this repository, and `modules/aws-per-infra-iam` to
  `modules/per-infra-iam`. Use `source = "ClickHouse/byoc-onboarding/aws"` and
  `source = "ClickHouse/byoc-onboarding/aws//modules/per-infra-iam"` from the
  Terraform Registry.

## Earlier versions

Versions up to v2.5.1 were released from
[terraform-byoc-onboarding](https://github.com/ClickHouse/terraform-byoc-onboarding/releases).

[Unreleased]: https://github.com/ClickHouse/terraform-aws-byoc-onboarding/compare/v3.2.0...HEAD
[3.2.0]: https://github.com/ClickHouse/terraform-aws-byoc-onboarding/compare/v3.1.1...v3.2.0
[3.1.1]: https://github.com/ClickHouse/terraform-aws-byoc-onboarding/compare/v3.1.0...v3.1.1
[3.1.0]: https://github.com/ClickHouse/terraform-aws-byoc-onboarding/compare/v3.0.0...v3.1.0
[3.0.0]: https://github.com/ClickHouse/terraform-aws-byoc-onboarding/releases/tag/v3.0.0
