# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-07-04

### Added
- **Core Infrastructure**:
  - Reusable labels-as-code configuration in `.github/labels/labels.yml` compatible with `EndBug/label-sync`.
  - Issue template configurations disabling blank issues.
  - Interactive issue forms: `bug_report.yml`, `feature_request.yml`, and `task.yml`.
  - Production-ready, visual `PULL_REQUEST_TEMPLATE.md`.
  - Highly commented default `CODEOWNERS` template.
  - Dependabot setup targeting npm and GitHub Actions with weekly grouped updates.
- **Action Workflows**:
  - `sync-labels.yml` workflow automating label setups.
  - `pr-title.yml` semantic PR title validator.
  - `release-drafter.yml` and its configuration rules `release-drafter.yml`.
  - `stale.yml` workflow for automated queue grooming.
  - `codeql.yml` static application security analyzer setup.
  - `dependency-review.yml` PR security scanner.
  - Reusable CI pipeline blueprint in `ci-template.yml`.
- **Global Templates**:
  - Standard markdown layouts for `SECURITY.md`, `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, and `LICENSE.md`.
  - Scalable README template (`README.template.md`).
- **Interactive Scripts**:
  - `bootstrap.sh` interactive project standards installer.
  - `install.sh` git hooks configuration installer.
  - `verify.sh` compliance and linting validator script.
- **Ecosystem Integration Examples**:
  - Documented structures for Next.js, Vite React, NestJS, and Monorepos.
- **System Documentation**:
  - Comprehensive guides covering getting started, labels, issue forms, workflows, templates, bootstrapping, and customizations under `docs/`.
