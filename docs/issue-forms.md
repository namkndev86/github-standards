# GitHub Issue Forms

We use modern GitHub Issue Forms (configured in YAML) rather than standard markdown templates. Issue forms provide a structured user interface with input validation, dropdowns, checkbox selections, and placeholders. This structure ensures users provide the context necessary for developers to act.

---

## 🚫 Disabling Blank Issues

To maintain high-quality issue tracking, we disable blank/unstructured issues using [.github/ISSUE_TEMPLATE/config.yml](file:///home/namnk/ws/github/github-standards/.github/ISSUE_TEMPLATE/config.yml):

```yaml
blank_issues_enabled: false
```

Users are directed to either:
1. **GitHub Discussions**: For general questions, community support, and ideas.
2. **Security Advisories**: For reporting private vulnerabilities.
3. **Structured templates**: Bug, feature, or task forms.

---

## 📋 Configured Forms

### 1. Bug Report (`bug_report.yml`)
- **Purpose**: Collect reproducible steps and environment details for bugs.
- **Fields**:
  - `Summary` (Text input, required)
  - `Steps to Reproduce` (Textarea, required)
  - `Expected Behavior` (Textarea, required)
  - `Actual Behavior` (Textarea, required)
  - `Environment Details` (OS, node version, library version, required)
  - `Context, Logs, and Screenshots` (Drag-and-drop file area, optional)
  - `Validation Checklist` (Confirming they checked existing issues, required)

### 2. Feature Request (`feature_request.yml`)
- **Purpose**: Structure new features and enhancements.
- **Fields**:
  - `Summary` (Text input, required)
  - `Problem Statement` (What problem is this solving? Required)
  - `Proposed Solution` (How should it work? Required)
  - `Alternatives Considered` (Optional)
  - `Additional Context` (Mockups, screenshots, optional)
  - `Validation Checklist` (Required)

### 3. Task / Chore (`task.yml`)
- **Purpose**: Track repository maintenance, chores, refactorings, or specific backlog items.
- **Fields**:
  - `Task Summary` (Text input, required)
  - `Description` (Why are we doing this? Required)
  - `Acceptance Criteria` (Markdown checklist, required)
  - `Implementation Details` (Optional)
  - `Dependencies & Blockers` (Optional)

---

## 🛠 Customizing Issue Forms

You can modify these forms directly under `.github/ISSUE_TEMPLATE/`.

### Example: Adding a Dropdown for Severity
To add a dropdown to select severity in `bug_report.yml`, append the following to the `body` list:

```yaml
  - type: dropdown
    id: severity
    attributes:
      label: "Severity"
      description: "How critical is this bug to your workflow?"
      options:
        - "Low"
        - "Medium"
        - "High"
        - "Critical"
    validations:
      required: true
```

For more field options (e.g. text inputs, textareas, checkboxes, dropdowns), consult the [GitHub Issue Forms Syntax Guide](https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/syntax-for-issue-forms).
