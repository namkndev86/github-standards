# Getting Started

Welcome to the **GitHub Standards Toolkit**! This toolkit provides a comprehensive, production-ready set of GitHub configurations, templates, security policies, and automated workflows designed to standardize and bootstrap any new or existing software repository.

## 🎯 Objectives
- **Consistency**: Ensure all organization or personal repositories have identical label sets, issue forms, pull request descriptions, and coding standards.
- **Security**: Embed Dependabot, CodeQL static analysis, and security reporting protocols into every repository out-of-the-box.
- **Automation**: Automate label syncing, release note generation, PR title semantic validation, and stale issue/PR management.
- **Speed**: Bootstrapping takes less than 2 minutes using our interactive `bootstrap.sh` script.

---

## 📋 Prerequisites
To utilize this toolkit fully, you will need:
1. **GitHub Repository**: An existing or new repository where you want to apply these standards.
2. **Repository Permissions**: Maintainer or Admin permissions are required to sync labels, write workflows, and establish branch protection rules on GitHub.
3. **Bash Environment**: For running the scripts (Linux, macOS, or Git Bash/WSL on Windows).
4. **Python 3 (Optional)**: Used locally by the verification script to validate YAML files before push.

---

## 🚦 Quick Installation

### Step 1: Clone this Toolkit
Clone this standards toolkit to your local machine:
```bash
git clone https://github.com/your-org/github-standards.git
cd github-standards
```

### Step 2: Run the Bootstrapper
Run the interactive bootstrapper, and target it to your project's directory:
```bash
./scripts/bootstrap.sh
```
When prompted, specify the path to your repository and select which features you want to copy.

### Step 3: Verify Compliance
Navigate to your repository and run the verification script to verify all files are present and syntactically correct:
```bash
# Assuming github-standards is a sibling directory
../github-standards/scripts/verify.sh .
```

### Step 4: Local Git Hooks (Optional)
To check commit message semantic styling locally before committing, run:
```bash
../github-standards/scripts/install.sh
```

---

## 📖 Directory Guide
- [.github/labels/labels.yml](file:///home/namnk/ws/github/github-standards/.github/labels/labels.yml): Defines your Labels as Code.
- [.github/ISSUE_TEMPLATE/](file:///home/namnk/ws/github/github-standards/.github/ISSUE_TEMPLATE): Houses YAML forms for Bug Reports, Features, and Tasks.
- [.github/workflows/](file:///home/namnk/ws/github/github-standards/.github/workflows): Automations (CI/CD, Label sync, CodeQL, release-drafter).
- [templates/](file:///home/namnk/ws/github/github-standards/templates): Global templates (SECURITY.md, CONTRIBUTING.md, CODE_OF_CONDUCT.md, LICENSE.md).
