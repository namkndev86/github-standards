# Implementation Plan: GitHub Standards Toolkit (`github-standards`)

This implementation plan outlines the steps and configurations required to build a reusable, production-ready GitHub Standards Toolkit. The toolkit is designed to be easily bootstrapped into new or existing projects.

---

## Proposed Changes

We will construct a comprehensive, clean, and modular repository structure in the root `/home/namnk/ws/github/github-standards`.

### 1. Repository Layout Configuration

We will create the following files and directories:

#### [NEW] [.github/labels/labels.yml](file:///home/namnk/ws/github/github-standards/.github/labels/labels.yml)
Contains "Labels as Code" compatible with `EndBug/label-sync`. It will include all specified categories (Feature, Bug, Hotfix, etc.) with consistent HSL/hex colors, custom descriptions, and emojis.

#### [NEW] [.github/ISSUE_TEMPLATE/config.yml](file:///home/namnk/ws/github/github-standards/.github/ISSUE_TEMPLATE/config.yml)
Disables blank issues and configures default options.
```yaml
blank_issues_enabled: false
contact_links:
  - name: GitHub Discussions
    url: https://github.com/{{ owner }}/{{ repo }}/discussions
    about: Please ask questions and discuss ideas there!
```

#### [NEW] [.github/ISSUE_TEMPLATE/bug_report.yml](file:///home/namnk/ws/github/github-standards/.github/ISSUE_TEMPLATE/bug_report.yml)
GitHub Issue Form for structured bug reports. Fields:
- Summary/Title
- Description
- Steps to Reproduce
- Expected vs. Actual Behavior
- Environment Details (OS, Node version, Browser, etc.)
- Screenshots/Logs
- Checklist (e.g., searched existing issues)

#### [NEW] [.github/ISSUE_TEMPLATE/feature_request.yml](file:///home/namnk/ws/github/github-standards/.github/ISSUE_TEMPLATE/feature_request.yml)
GitHub Issue Form for structured feature requests. Fields:
- Is your feature request related to a problem?
- Describe the solution you'd like.
- Describe alternatives you've considered.
- Additional context.

#### [NEW] [.github/ISSUE_TEMPLATE/task.yml](file:///home/namnk/ws/github/github-standards/.github/ISSUE_TEMPLATE/task.yml)
GitHub Issue Form for project tasks/chore tracking. Fields:
- Task Description
- Acceptance Criteria (Checklist)
- Implementation Details
- Dependencies

#### [NEW] [.github/PULL_REQUEST_TEMPLATE.md](file:///home/namnk/ws/github/github-standards/.github/PULL_REQUEST_TEMPLATE.md)
Professional Pull Request template incorporating:
- PR description / link to issues
- Type of change (feat, fix, docs, refactor, perf, etc.)
- How has this been tested? (Unit tests, integration, manual)
- Visual changes (screenshots/GIFs)
- Checklist (linted, tests passing, docs updated)

#### [NEW] [.github/CODEOWNERS](file:///home/namnk/ws/github/github-standards/.github/CODEOWNERS)
Reusable CODEOWNERS template with detailed comments explaining pattern matches (`*`, docs, workflows).

#### [NEW] [.github/dependabot.yml](file:///home/namnk/ws/github/github-standards/.github/dependabot.yml)
Dependabot setup matching:
- npm/yarn (weekly updates, grouped updates)
- GitHub Actions (weekly updates, grouped updates)
- Target branch and commit styling preferences.

---

### 2. GitHub Actions Workflows

We will populate the `.github/workflows/` directory:

#### [NEW] [sync-labels.yml](file:///home/namnk/ws/github/github-standards/.github/workflows/sync-labels.yml)
Runs `EndBug/label-sync` automatically when `labels.yml` changes on the main/default branch.

#### [NEW] [pr-title.yml](file:///home/namnk/ws/github/github-standards/.github/workflows/pr-title.yml)
Validates PR titles to comply with Conventional Commits (using `amannn/action-semantic-pull-request`).

#### [NEW] [release-drafter.yml](file:///home/namnk/ws/github/github-standards/.github/workflows/release-drafter.yml)
Uses `release-drafter/release-drafter` to automatically categorize pull requests and draft releases.

#### [NEW] [stale.yml](file:///home/namnk/ws/github/github-standards/.github/workflows/stale.yml)
Uses `actions/stale` to mark issues/PRs stale after 30 days of inactivity, and close them after 7 more days.

#### [NEW] [codeql.yml](file:///home/namnk/ws/github/github-standards/.github/workflows/codeql.yml)
Standard static analysis (CodeQL) configuration for security scanning.

#### [NEW] [dependency-review.yml](file:///home/namnk/ws/github/github-standards/.github/workflows/dependency-review.yml)
Performs vulnerability scans on any newly introduced dependencies.

#### [NEW] [ci-template.yml](file:///home/namnk/ws/github/github-standards/.github/workflows/ci-template.yml)
A boilerplate reusable workflow for Continuous Integration (Lint, Test, Build) with clean comments showing how developers can plug in their own commands.

---

### 3. Documentation System

We will create a structured, professional set of markdown files in the `docs/` directory to document each aspect of the toolkit:

#### [NEW] [getting-started.md](file:///home/namnk/ws/github/github-standards/docs/getting-started.md)
Introduction, basic setup steps, and prerequisites.

#### [NEW] [labels.md](file:///home/namnk/ws/github/github-standards/docs/labels.md)
Explains the "Labels as Code" system, categories (feature, bug, hotfix, priority, status), and how the syncing workflow acts.

#### [NEW] [issue-forms.md](file:///home/namnk/ws/github/github-standards/docs/issue-forms.md)
Details the structured issue forms (bug, feature, task) and why blank issues are disabled.

#### [NEW] [workflows.md](file:///home/namnk/ws/github/github-standards/docs/workflows.md)
Outlines all the automated GitHub Action workflows, their triggers, actions used, and how to customize.

#### [NEW] [templates.md](file:///home/namnk/ws/github/github-standards/docs/templates.md)
Covers CODEOWNERS, Pull Request templates, and standard repository files (License, Security, contributing guides).

#### [NEW] [bootstrap.md](file:///home/namnk/ws/github/github-standards/docs/bootstrap.md)
Usage documentation for `scripts/bootstrap.sh` and verification commands.

#### [NEW] [customization.md](file:///home/namnk/ws/github/github-standards/docs/customization.md)
Advanced configurations (e.g. extending labels, tweaking dependabot groups, tailoring CI to specific frameworks).

---

### 4. Setup Templates & Top-Level Files

To enable bootstrap scripts to copy correct templates:

#### [NEW] [SECURITY.md](file:///home/namnk/ws/github/github-standards/templates/SECURITY.md)
Template outlining security reporting procedures and supported versions.

#### [NEW] [CONTRIBUTING.md](file:///home/namnk/ws/github/github-standards/templates/CONTRIBUTING.md)
Guideline template for open-source and internal contributors.

#### [NEW] [CODE_OF_CONDUCT.md](file:///home/namnk/ws/github/github-standards/templates/CODE_OF_CONDUCT.md)
Contributor Covenant Code of Conduct.

#### [NEW] [LICENSE.md](file:///home/namnk/ws/github/github-standards/templates/LICENSE.md)
MIT License template with placeholders.

#### [NEW] [README.template.md](file:///home/namnk/ws/github/github-standards/templates/README.template.md)
Bootstrap-ready project README template with badges, quick start, development guides, and structure.

#### [NEW] [CHANGELOG.md](file:///home/namnk/ws/github/github-standards/CHANGELOG.md)
Initial empty changelog tracking releases of the toolkit.

#### [NEW] [LICENSE](file:///home/namnk/ws/github/github-standards/LICENSE)
MIT License for this toolkit repository.

#### [NEW] [README.md](file:///home/namnk/ws/github/github-standards/README.md)
Premium, visually striking, and production-grade README documenting the toolkit (featuring an overview, features, repository structure diagram, quick start, usage guide, etc.).

---

### 5. Scripts

To provide automated workflows for setting up and verifying standards:

#### [NEW] [bootstrap.sh](file:///home/namnk/ws/github/github-standards/scripts/bootstrap.sh)
An interactive bash CLI script that allows a developer to select which components to copy into a target directory. Features:
- Visual selection using checkboxes or prompts.
- Target directory validation.
- Safe-copy protection: warns and prompts before overwriting any existing file.
- Support for dry-runs or quiet modes.

#### [NEW] [install.sh](file:///home/namnk/ws/github/github-standards/scripts/install.sh)
Sets up standard Git hooks (e.g., commit-msg hooks for validating conventional PR titles locally).

#### [NEW] [verify.sh](file:///home/namnk/ws/github/github-standards/scripts/verify.sh)
A validation script that runs lint/syntax checks on YAML configs (e.g. actions, dependabot, issue templates) and verifies repository compliance.

---

### 6. Integration Examples

We will build folders with dummy/minimal configs representing target architectures:
- `examples/nextjs/` (Next.js config demonstrating placement of standards)
- `examples/react/` (Vite-based react standard layout)
- `examples/nestjs/` (NestJS structure with backend actions)
- `examples/monorepo/` (Lerna/Turborepo standard with package paths in CODEOWNERS)

---

## Verification Plan

### Automated Verification
1. **YAML Validation**: Use local check commands or shell tests in `scripts/verify.sh` to validate that all YAML files are syntax-valid.
2. **Bootstrap Dry-Run**: Run the bootstrap script in a test subdirectory to confirm it copies files correctly, handles directory creation, and prompts before overwriting existing files.
3. **Commit-msg Validation**: Test `scripts/install.sh` hooks against compliant and non-compliant commit messages.

### Manual Verification
1. Inspect the visual structure and CLI behavior of `bootstrap.sh`.
2. Inspect markdown documentation and links to verify navigation.
