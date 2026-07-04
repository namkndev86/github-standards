# Vite React Standards Integration Example

This example demonstrates how to integrate the GitHub Standards Toolkit into a Vite-based React application.

## Project Structure

```text
react-vite-project/
├── .github/
│   ├── labels/
│   │   └── labels.yml
│   ├── ISSUE_TEMPLATE/
│   │   ├── bug_report.yml
│   │   ├── feature_request.yml
│   │   ├── task.yml
│   │   └── config.yml
│   ├── workflows/
│   │   ├── sync-labels.yml
│   │   ├── pr-title.yml
│   │   ├── release-drafter.yml
│   │   ├── stale.yml
│   │   ├── codeql.yml
│   │   ├── dependency-review.yml
│   │   └── ci.yml
│   ├── PULL_REQUEST_TEMPLATE.md
│   ├── CODEOWNERS
│   └── dependabot.yml
├── src/
├── package.json
└── README.md
```

## Sample `package.json`

```json
{
  "name": "react-vite-standard-example",
  "version": "1.0.0",
  "type": "module",
  "scripts": {
    "dev": "vite",
    "build": "tsc && vite build",
    "lint": "eslint . --ext ts,tsx --report-unused-disable-directives --max-warnings 0",
    "format:check": "prettier --check .",
    "format": "prettier --write .",
    "test": "vitest run"
  },
  "dependencies": {
    "react": "^18.3.0",
    "react-dom": "^18.3.0"
  },
  "devDependencies": {
    "@types/react": "^18.3.0",
    "@types/react-dom": "^18.3.0",
    "typescript": "^5.0.0",
    "vite": "^5.2.0",
    "eslint": "^8.57.0",
    "prettier": "^3.2.0",
    "vitest": "^1.4.0"
  }
}
```

## Setup Command

To apply standards to this Vite React project, run:
```bash
path/to/github-standards/scripts/bootstrap.sh
```
Choose Options: 1, 2, 3, 5, 6, 7.
Then update `.github/workflows/ci-template.yml` (copied as `ci.yml`) to use `vitest run` instead of the generic test script.
