# Changelog

All notable changes to this module are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed

- Split generated AWS module into standard files, generate changelog
- Regenerated the root module (`ClickHouseManagementRole` version `2.1.60-4812f0d`) and `modules/per-infra-iam` (version `2.1.60-f737ecd`) from the ClickHouse onboarding sources.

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

[Unreleased]: https://github.com/ClickHouse/terraform-aws-byoc-onboarding/compare/v3.0.0...HEAD
[3.0.0]: https://github.com/ClickHouse/terraform-aws-byoc-onboarding/releases/tag/v3.0.0
