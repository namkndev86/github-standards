# GitHub Actions Workflows

Automate the repository compliance, code quality, release management, and hygiene using our built-in workflows under `.github/workflows/`.

---

## 🛠 Workflow Catalog

### 1. Sync Labels (`sync-labels.yml`)
- **Purpose**: Automates the creation and modification of labels in the repository matching `labels.yml`.
- **Triggers**: Pushes to `main`/`master` changing `.github/labels/labels.yml`, or via manual `workflow_dispatch`.
- **Permissions**: `issues: write`.
- **Primary action**: `EndBug/label-sync@v2`.

### 2. PR Title Validation (`pr-title.yml`)
- **Purpose**: Enforces Conventional Commits formatting on pull request titles to enable automated changelog generation.
- **Triggers**: Opened, edited, synchronized, or reopened pull requests.
- **Permissions**: `pull-requests: read`, `statuses: write`.
- **Primary action**: `amannn/action-semantic-pull-request@v5`.

### 3. Release Drafter (`release-drafter.yml`)
- **Purpose**: Automatically updates a draft release containing a structured changelog grouped by label categories.
- **Triggers**: Push to `main`/`master`, or pull requests activity.
- **Permissions**: `contents: write`, `pull-requests: write`.
- **Primary action**: `release-drafter/release-drafter@v6`.
- **Configuration**: Managed in [.github/release-drafter.yml](file:///home/namnk/ws/github/github-standards/.github/release-drafter.yml).

### 4. Stale Items Manager (`stale.yml`)
- **Purpose**: Marks inactive issues and PRs stale after 30 days and auto-closes them after another 7 days.
- **Triggers**: Daily scheduler (midnight UTC), or via manual `workflow_dispatch`.
- **Permissions**: `issues: write`, `pull-requests: write`.
- **Primary action**: `actions/stale@v9`.
- **Exemptions**: Exempts items labeled with `🚧 status: in-progress` or `🚫 status: blocked`.

### 5. Security Scanning (`codeql.yml`)
- **Purpose**: Performs static application security testing (SAST) using GitHub's CodeQL analysis engine.
- **Triggers**: Push/PR to `main`/`master`, or weekly schedule (Thursday 18:30 UTC).
- **Permissions**: `actions: read`, `contents: read`, `security-events: write`.
- **Primary action**: `github/codeql-action/*`.

### 6. Dependency Review (`dependency-review.yml`)
- **Purpose**: Analyzes pull requests for additions or updates of packages containing known vulnerabilities.
- **Triggers**: Pull requests updating package lock files (`package.json`, `package-lock.json`, etc.).
- **Permissions**: `contents: read`.
- **Primary action**: `actions/dependency-review-action@v4`.

### 7. Continuous Integration Template (`ci-template.yml`)
- **Purpose**: Standard build, test, and lint validation template.
- **Triggers**: Push/PRs to target branches (`main`, `master`, `dev`).
- **Jobs**:
  - `lint`: Checks code styling (`npm run lint`, formatting).
  - `test`: Executes unit test runner (`npm run test`).
  - `build`: Validates compilation success (`npm run build`).

---

## 🔒 Security & Permissions

Modern GitHub security practices dictate configuring minimal workflow tokens. We explicitely configure the `permissions` block in each workflow.
For instance:
```yaml
permissions:
  contents: read
  security-events: write
```
Do not grant global admin permissions to workflows; always restrict scopes as shown in the template files.
