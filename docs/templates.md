# Pull Request & Global Templates

This document details the layout and implementation of templates, CODEOWNERS rules, and community documents.

---

## 📝 Pull Request Template

Our [PULL_REQUEST_TEMPLATE.md](file:///home/namnk/ws/github/github-standards/.github/PULL_REQUEST_TEMPLATE.md) ensures all developers provide critical context when submitting code.

Key Sections:
1. **Description**: Direct link to target issues (e.g. `Fixes #12`).
2. **Type of Change**: Categorization using checkboxes (bug fix, new feature, breaking change).
3. **How Has This Been Tested?**: Documentation of unit tests, integration tests, or manual steps.
4. **Visual Changes**: A markdown table layout to compare Before/After screenshots or recordings.
5. **Checklist**: Standards checklist (no residual debug outputs, linting passed, testing updated).
6. **Deployment Notes**: Notice of any DB migrations, environment variables, or config changes.

---

## 👥 CODEOWNERS

The [CODEOWNERS](file:///home/namnk/ws/github/github-standards/.github/CODEOWNERS) file maps specific file paths to users or organization teams. When a PR alters files matching these patterns, GitHub automatically requests reviews from the respective owners.

### Rules of Precedence
Rules are evaluated sequentially from top to bottom. The *last* matching rule takes precedence.

```text
# Global owner (all files)
*                       @global-admin

# Specific directory owned by the DevOps team
/.github/workflows/     @devops-leads

# Specific file owned by Security
/SECURITY.md            @security-officer
```

---

## 🤝 Community Templates (`templates/`)

These templates are available under the `/templates/` directory and can be customized and copied to your repository root during the bootstrapping phase:

1. **SECURITY.md**: Configures policies for reporting security vulnerabilities responsibly. Encourages developers to submit private security draft advisories instead of public issues.
2. **CONTRIBUTING.md**: Contains guidelines for developer environments, git flow, commit style conventions, and branching policies.
3. **CODE_OF_CONDUCT.md**: Contributor Covenant code of conduct to ensure a welcoming community environment.
4. **LICENSE.md**: MIT License boilerplate. Make sure to replace `[year]` and `[fullname]` with the correct holder names.
5. **README.template.md**: A premium README file template complete with status badges, directory maps, installations steps, and licensing markers.
