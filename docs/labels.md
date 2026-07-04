# Labels as Code

This repository manages GitHub labels via configuration, treating them as code. This ensures consistency across multiple repositories without having to manually click and set colors in the GitHub UI.

## 🗂 Label Design System

Our label layout is split into three main dimensions: **Categories/Types**, **Priorities**, and **Statuses**.

### 1. Categories & Types
Categorize the nature of the issue or pull request.

| Label | Description | Hex Color |
| :--- | :--- | :--- |
| `✨ feature` | New feature or requests | `a2eeef` |
| `🐛 bug` | Something isn't working as expected | `d73a4a` |
| `🔥 hotfix` | Critical bug fix that needs immediate deployment | `e99695` |
| `♻ refactor` | Code restructuring without feature/bug changes | `1d76db` |
| `⚡ performance` | Code change that improves performance | `8f52f8` |
| `🔒 security` | Vulnerability fix or security improvement | `e11d21` |
| `📚 documentation` | Improvements or additions to documentation | `0075ca` |
| `🎨 ui` | Visual design or styling changes | `bfdadc` |
| `🎬 animation` | Page transitions or element animations | `fef2c0` |
| `✨ micro-interaction` | Interactive visual feedback details | `c5def5` |
| `💻 frontend` | Client-side code changes | `f9d0c4` |
| `⚙ backend` | Server-side code changes | `cfd3d7` |
| `🗄 database` | Database schema or query changes | `bfd4f2` |
| `🌍 i18n` | Internationalization and translation changes | `d4c5f9` |
| `🧪 testing` | Adding missing tests or correcting existing tests | `fbca04` |
| `🚀 deployment` | Deployment pipeline, infrastructure, or release changes | `0e8a16` |
| `🏷 chore` | Other changes that don't modify src or test files | `b60205` |

### 2. Priorities
Signify urgency levels for tickets.

| Label | Description | Hex Color |
| :--- | :--- | :--- |
| `🟢 priority: low` | Low priority issue or task | `c2e0c6` |
| `🟡 priority: medium` | Medium priority issue or task | `fef2c0` |
| `🟠 priority: high` | High priority issue or task | `f8a978` |
| `🔴 priority: critical` | Critical priority issue or task needing immediate attention | `e11d21` |

### 3. Statuses
Define the progress state of the issue or pull request.

| Label | Description | Hex Color |
| :--- | :--- | :--- |
| `🚧 status: in-progress` | Work on this is actively underway | `fef2c0` |
| `👀 status: needs-review` | Ready for code review or design feedback | `c5def5` |
| `✅ status: ready` | Reviewed, approved, and ready to merge or deploy | `0e8a16` |
| `🚫 status: blocked` | Progress is blocked by an external dependency or decision | `b60205` |

---

## 🔄 How it Works: Syncing labels

Label synchronization is automated via GitHub Actions utilizing `EndBug/label-sync`.

1. **Local Modification**: Edit [.github/labels/labels.yml](file:///home/namnk/ws/github/github-standards/.github/labels/labels.yml).
2. **Push/Commit**: Push your changes to the default branch (`main` or `master`).
3. **Action Execution**: The `.github/workflows/sync-labels.yml` workflow triggers automatically.
4. **API Update**: The action calls GitHub's Label API to add new labels, edit description/colors, and optionally prune obsolete labels.

### Deleting Unconfigured Labels
By default, the sync workflow is configured with `delete-other-labels: false` to prevent accidental deletion of existing labels in target repositories. 
If you want to enforce strict labels-as-code (removing any label not declared in `labels.yml`), set this to `true` in [.github/workflows/sync-labels.yml](file:///home/namnk/ws/github/github-standards/.github/workflows/sync-labels.yml).
