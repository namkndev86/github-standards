# GitHub Standards Toolkit

[![Status Check](https://img.shields.io/badge/Status-Production--Ready-brightgreen.svg?style=flat-square)](#)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=flat-square)](LICENSE)
[![Conventional Commits](https://img.shields.io/badge/Conventional%20Commits-1.0.0-yellow.svg?style=flat-square)](https://conventionalcommits.org)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg?style=flat-square)](CONTRIBUTING.md)

A highly reusable, scalable, and enterprise-ready toolkit to bootstrap GitHub repository standards and engineering best practices in less than two minutes.

This toolkit serves as a single source of truth for repository health, automation, security scanning, and developer experience. It is designed to be easily integrated into personal projects, open-source repositories, startups, and enterprise applications.

---

## 🚀 Features

- **Labels as Code**: Predefined set of HSL/hex-optimized labels (Features, Bugs, Priorities, and Statuses) compatible with automated syncing.
- **GitHub Issue Forms**: Modern YAML-based issue interfaces for bug reports, feature requests, and internal task descriptions, disabling noisy blank issues.
- **Pull Request Template**: Professional checklist-oriented PR layout complete with visual diff comparison models and deployment logs.
- **Automated Workflows**:
  - `sync-labels`: Syncs labels to GitHub based on pushes.
  - `pr-title`: Enforces Conventional Commits on PR titles.
  - `release-drafter`: Auto-drafts releases and categorizes changelogs.
  - `stale`: Auto-manages stagnant issues and PR queues.
  - `codeql`: Static security vulnerability detection scanner.
  - `dependency-review`: Blocks merging of insecure packages.
  - `ci-template`: Flexible, boilerplate CI pipeline for linting, testing, and building.
- **Interactive Bootstrapper**: Terminal-based script `bootstrap.sh` to selectively copy components without overwriting existing files.
- **Git Hook Installer**: Automatically configure local commit validators matching repository requirements.

---

## 📦 Repository Structure

The toolkit follows a clean, modular structure:

```text
github-standards/
├── .github/                      # GitHub configuration directories
│   ├── labels/
│   │   └── labels.yml            # Labels as code configuration
│   ├── ISSUE_TEMPLATE/           # Structured issue templates
│   │   ├── bug_report.yml        # Bug reporting interface form
│   │   ├── feature_request.yml   # Feature requesting interface form
│   │   ├── task.yml              # Internal developer chores tracking form
│   │   └── config.yml            # Form settings (disables blank issues)
│   ├── workflows/                # Automated GitHub Actions
│   │   ├── sync-labels.yml       # Label synchronization script
│   │   ├── pr-title.yml          # Semantic PR title verification
│   │   ├── release-drafter.yml   # Release note compiler action
│   │   ├── stale.yml             # Dormant issue/PR cleanup action
│   │   ├── codeql.yml            # CodeQL security scanner
│   │   ├── dependency-review.yml # Vulnerability scanner on PRs
│   │   └── ci-template.yml       # Standard Lint/Test/Build CI runner
│   ├── PULL_REQUEST_TEMPLATE.md  # Standard pull request description
│   ├── CODEOWNERS                # Code reviewer assignments
│   └── dependabot.yml            # Grouped weekly dependency updates
├── docs/                         # In-depth architectural documentation
│   ├── getting-started.md        # Basic install and requirements guide
│   ├── labels.md                 # Label list and syncing instructions
│   ├── issue-forms.md            # YAML Form components guide
│   ├── workflows.md              # GitHub Action pipelines guide
│   ├── templates.md              # PR template and CODEOWNERS guide
│   ├── bootstrap.md              # Scripts usage guide
│   └── customization.md          # Customization and extension parameters
├── scripts/                      # Setup and verification scripts
│   ├── bootstrap.sh              # Interactive CLI bootstrap script
│   ├── install.sh                # Local Git hooks configuration script
│   └── verify.sh                 # Standards compliance checker
├── templates/                    # Global markdown assets
│   ├── SECURITY.md               # Private security report policy
│   ├── CONTRIBUTING.md           # Guidelines for code contributions
│   ├── CODE_OF_CONDUCT.md        # Code of Conduct pledge guidelines
│   ├── LICENSE.md                # MIT License template
│   └── README.template.md        # Premium project README template
├── examples/                     # Ecosystem integration examples
│   ├── nextjs/                   # Next.js configurations example
│   ├── react/                    # React (Vite) configurations example
│   ├── nestjs/                   # NestJS configurations example
│   └── monorepo/                 # Workspace monorepo example
├── CHANGELOG.md                  # Release version tracking log
├── LICENSE                       # MIT License for this toolkit
└── README.md                     # Main documentation layout
```

---

## 🚦 Quick Start

### Installation

1. **Clone this repository:**
   ```bash
   git clone https://github.com/your-org/github-standards.git
   cd github-standards
   ```

2. **Make scripts executable:**
   ```bash
   chmod +x scripts/*.sh
   ```

---

## 🛠 Usage

### 1. Bootstrapping a New or Existing Project
To configure a project directory, execute the interactive bootstrapper and input the path to your project:
```bash
./scripts/bootstrap.sh
```
Follow the terminal prompt menus to select and copy configurations:
- Labels Configuration
- Issue Forms
- PR Template
- CODEOWNERS
- Workflows (stale, release-drafter, CI, etc.)
- Dependabot config
- Global templates (SECURITY.md, CONTRIBUTING.md, LICENSE.md, README.md)

### 2. Verifying Standards Compliance
Verify if a target directory meets the repository standard requirements:
```bash
./scripts/verify.sh /path/to/target-project
```

### 3. Setting Up Local Git Hooks
Install local commit hooks in your target project to validate commit messages locally:
```bash
# Run this command from within your target project directory
/path/to/github-standards/scripts/install.sh
```

---

## 📚 Documentation
Review our detailed documentation files inside the [docs/](docs) directory:
*   [Getting Started Guide](docs/getting-started.md)
*   [Labels as Code Details](docs/labels.md)
*   [Issue Forms Guide](docs/issue-forms.md)
*   [Actions Workflows Guide](docs/workflows.md)
*   [Templates and CODEOWNERS](docs/templates.md)
*   [Bootstrapping Scripts](docs/bootstrap.md)
*   [Advanced Customization Guide](docs/customization.md)

---

## 💡 Supported GitHub Features
*   **GitHub Issue Forms**: Dynamic inputs, checkboxes, and validations.
*   **Labels Sync**: Automates synchronization of labels via Git push events.
*   **Conventional PR Titles**: Validates titles to enforce clean versioning.
*   **Release Drafter**: Compiles PR summaries into release drafts.
*   **Stale Groomer**: Marks/closes stale tickets automatically.
*   **CodeQL Scanning**: Static scanning of security issues.
*   **Dependabot**: Groups and tracks package dependency versions.

---

## 🗺 Roadmap
- [ ] Add support for pnpm/yarn berry lock validation in `dependency-review.yml`.
- [ ] Provide configuration presets for Rust, Go, and Python environments.
- [ ] Implement a CLI option in `bootstrap.sh` to run in a non-interactive, headless mode (e.g. `--silent`).
- [ ] Provide Slack/Discord webhook alerts templates inside the actions folder.
- [ ] Create custom GitHub Actions for standard project auditing.

---

## 🤝 Contributing
Contributions are what make the open source community such an amazing place to learn, inspire, and create. Feel free to fork the project and open a pull request. Make sure to review [CONTRIBUTING.md](CONTRIBUTING.md) for contribution guidelines.

## 📄 License
This toolkit is distributed under the MIT License. See [LICENSE](LICENSE) for details.
