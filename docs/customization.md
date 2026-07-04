# Advanced Customization Guide

This guide describes how to customize this toolkit's configurations to align with specific organizational ecosystems, frameworks, and policies.

---

## 🎨 Modifying Labels as Code

To edit or expand the project label system:
1. Open [.github/labels/labels.yml](file:///home/namnk/ws/github/github-standards/.github/labels/labels.yml).
2. To add a label, append an item:
   ```yaml
   - name: "⚡ priority: urgent"
     color: "d93f0b"
     description: "Needs resolving within 24 hours"
   ```
3. Colors must be six-character hex codes (omitting the `#` symbol).
4. Run `verify.sh` to check for format alignment before commit.

---

## 🛠 Tweaking Dependabot Settings

If you maintain a multi-package repository (monorepo) or use package managers other than npm:
1. Open [.github/dependabot.yml](file:///home/namnk/ws/github/github-standards/.github/dependabot.yml).
2. Adjust or add elements under `updates`:
   ```yaml
     # Example: Add Cargo (Rust) support
     - package-ecosystem: "cargo"
       directory: "/"
       schedule:
         interval: "weekly"
   ```
3. To customize the schedule timezone or update limits, modify the `schedule` or `open-pull-requests-limit` keys.
4. If you have private registries, configure the `registries` root key as detailed in [GitHub's private registries documentation](https://docs.github.com/en/code-security/dependabot/dependabot-version-updates/configuration-options-for-the-dependabot.yml-file#registries).

---

## 📋 Adjusting PR Title Guidelines

If your organization allows scopes or custom prefixes:
1. Open [.github/workflows/pr-title.yml](file:///home/namnk/ws/github/github-standards/.github/workflows/pr-title.yml).
2. Modify the `types` block under `with`:
   ```yaml
     with:
       types: |
         feat
         fix
         docs
         perf
         custom-prefix # Add your own
   ```
3. If you require scopes to always be present, toggle `requireScope: true`.

---

## 🚀 Tailoring Release Drafter Groups

To alter the sections in drafted releases:
1. Open [.github/release-drafter.yml](file:///home/namnk/ws/github/github-standards/.github/release-drafter.yml).
2. Customize `categories`. You can map specific label groups under headings:
   ```yaml
   categories:
     - title: "🛡 Security fixes"
       labels:
         - "🔒 security"
   ```
3. Adjust target version triggers in `version-resolver` (e.g. configuring which labels trigger major, minor, or patch releases).

---

## 🔒 CodeQL Matrix Changes

If your code targets languages other than JavaScript:
1. Open [.github/workflows/codeql.yml](file:///home/namnk/ws/github/github-standards/.github/workflows/codeql.yml).
2. Add your target languages to the matrix:
   ```yaml
     strategy:
       matrix:
         language: [ 'javascript', 'python', 'go' ]
   ```
3. If compiling languages (like Java, C++, or C#) requires special compiler tasks, remove the `autobuild` action block and configure manual building commands.

---

## ⚙ Continuous Integration Anpassungen (CI-template)

To configure `ci-template.yml` for Node/Next/React/NestJS:
- **Linting**: Swap out `npm run lint` for your custom linter or formatting tools (e.g. `npx eslint` or `eslint-config-next`).
- **Caching**: If utilizing `pnpm` or `yarn`, adjust the `cache` property under `actions/setup-node`.
- **Matrixing**: For multi-version Node validation, implement matrix steps:
  ```yaml
    strategy:
      matrix:
        node-version: [18.x, 20.x, 22.x]
  ```
