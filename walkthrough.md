# Walkthrough: GitHub Standards Toolkit (`github-standards`)

I have successfully structured and built the `github-standards` repository from scratch. It is now a fully functional, enterprise-grade, reusable toolkit ready to bootstrap any new or existing software repository.

Below is a detailed breakdown of the deliverables, directory explanations, manual setup configurations, future roadmap, and recommendations.

---

## 📂 Repository Tree

Here is the complete structure of the repository:

```text
github-standards/
├── .github/
│   ├── labels/
│   │   └── labels.yml
│   │
│   ├── ISSUE_TEMPLATE/
│   │   ├── bug_report.yml
│   │   ├── feature_request.yml
│   │   ├── task.yml
│   │   └── config.yml
│   │
│   ├── workflows/
│   │   ├── sync-labels.yml
│   │   ├── pr-title.yml
│   │   ├── release-drafter.yml
│   │   ├── stale.yml
│   │   ├── codeql.yml
│   │   ├── dependency-review.yml
│   │   └── ci-template.yml
│   │
│   ├── release-drafter.yml
│   ├── PULL_REQUEST_TEMPLATE.md
│   ├── CODEOWNERS
│   └── dependabot.yml
│
├── docs/
│   ├── getting-started.md
│   ├── labels.md
│   ├── issue-forms.md
│   ├── workflows.md
│   ├── templates.md
│   ├── bootstrap.md
│   └── customization.md
│
├── scripts/
│   ├── bootstrap.sh
│   ├── install.sh
│   └── verify.sh
│
├── templates/
│   ├── SECURITY.md
│   ├── CONTRIBUTING.md
│   ├── CODE_OF_CONDUCT.md
│   ├── LICENSE.md
│   └── README.template.md
│
├── examples/
│   ├── nextjs/
│   │   └── README.md
│   ├── react/
│   │   └── README.md
│   ├── nestjs/
│   │   └── README.md
│   └── monorepo/
│       └── README.md
│
├── CHANGELOG.md
├── LICENSE
└── README.md
```

---

## 📖 Directory & File Explanations

1. **[.github/labels/labels.yml](file:///home/namnk/ws/github/github-standards/.github/labels/labels.yml)**: Manages "Labels as Code". Fully defines HSL/hex-tailored color codes, descriptions, and emojis for 17 standard label categories, 4 priorities, and 4 work statuses. Compatible with `EndBug/label-sync`.
2. **[.github/ISSUE_TEMPLATE/](file:///home/namnk/ws/github/github-standards/.github/ISSUE_TEMPLATE)**: Houses structured GitHub Issue Forms (`bug_report.yml`, `feature_request.yml`, and `task.yml`) with user prompts and checklists, alongside `config.yml` to disable noisy blank issues.
3. **[.github/workflows/](file:///home/namnk/ws/github/github-standards/.github/workflows)**:
   - `sync-labels.yml`: Syncs labels to GitHub on modification of `labels.yml`.
   - `pr-title.yml`: Enforces Semantic/Conventional PR titles.
   - `release-drafter.yml`: Drafts release notes compiled from merged PR categories.
   - `stale.yml`: Cleans stale issues/PRs after 30 days of inactivity.
   - `codeql.yml`: Code security and vulnerability scanner.
   - `dependency-review.yml`: Scans newly added packages for vulnerabilities.
   - `ci-template.yml`: Standard pipeline boilerplate for Lint/Test/Build.
4. **[.github/PULL_REQUEST_TEMPLATE.md](file:///home/namnk/ws/github/github-standards/.github/PULL_REQUEST_TEMPLATE.md)**: Standardizes PR submissions with description formats, visual diff tables, and standard check lists.
5. **[.github/CODEOWNERS](file:///home/namnk/ws/github/github-standards/.github/CODEOWNERS)**: Predefined rules linking file paths to specific review teams.
6. **[.github/dependabot.yml](file:///home/namnk/ws/github/github-standards/.github/dependabot.yml)**: Grouped weekly updates for npm packages and GitHub Actions.
7. **[docs/](file:///home/namnk/ws/github/github-standards/docs)**: In-depth markdown guides outlining getting started, label definitions, workflows, customizing templates, and scripts.
8. **[scripts/](file:///home/namnk/ws/github/github-standards/scripts)**:
   - `bootstrap.sh`: Interactive Bash wizard to selectively copy standards into your target repo. Safe-guards files from accidental overrides.
   - `install.sh`: Sets up a local Conventional Commit message git hook.
   - `verify.sh`: Validates YAML correctness and checks if crucial standards are present.
9. **[templates/](file:///home/namnk/ws/github/github-standards/templates)**: Reusable global markdown documents (`SECURITY.md`, `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `LICENSE.md`, and a premium `README.template.md`).
10. **[examples/](file:///home/namnk/ws/github/github-standards/examples)**: Practical guides demonstrating integration patterns in Next.js, Vite React, NestJS, and Monorepos.

---

## 🛠 Manual Setup Requirements

To activate all automations on a target repository after bootstrapping:
1. **GitHub Settings**:
   - Go to **Settings > Actions > General > Workflow permissions** and ensure it is set to **Read and write permissions** (needed for `stale` and `release-drafter` workflows to write tickets/draft releases).
   - Go to **Settings > Rules > Rulesets** and create a branch protection ruleset for your default branch (`main`/`master`). Set **Require status checks to pass before merging** and choose `Validate PR Title` and `Analyze (javascript)` (if CodeQL is running) as required checks.
2. **Update Placeholders**:
   - Update placeholders in `.github/CODEOWNERS` (replace `@username-placeholder` with actual GitHub usernames or teams).
   - Update placeholders in `SECURITY.md` (contact email), `CODE_OF_CONDUCT.md` (contact email), and `LICENSE.md` (holder name/year).

---

## 🗺 Future Roadmap

- **Headless Bootstrap**: Add a `--silent` flag to `scripts/bootstrap.sh` to copy configurations in automated setup/CI pipelines.
- **Auditing Tool**: Extend `scripts/verify.sh` to call GitHub APIs and verify remote branch protections, repository secrets, and environment rules.
- **IDE Snippets**: Add local configuration recipes for VSCode (`.vscode/settings.json`, `.vscode/extensions.json`) to enforce editor-level rules.
- **Docker & Kubernetes Presets**: Add workflows and configurations for Dockerfile builds and Helm/K8s deployment descriptors.

---

## ⚙ Recommendations for Maintaining this Toolkit

1. **Lock Workflow Action Versions**: Always pin third-party actions in your workflows (e.g. `actions/checkout@v4`, `actions/stale@v9`) to prevent upstream breaking changes from disrupting your developer CI pipelines.
2. **Periodic Audits**: Update the base dependencies (like Node/npm ecosystem rules in `ci-template.yml` or matrix lists in `codeql.yml`) when Node LTS versions increment.
3. **Internal Feedback Loop**: Have teams create PRs to this standards repository when they identify improvements to label setups or issue layouts, keeping the toolkit updated.
