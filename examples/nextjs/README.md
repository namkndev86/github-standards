# Next.js Standards Integration Example

This example demonstrates how to integrate the GitHub Standards Toolkit into a Next.js project.

## Project Structure

A typical Next.js project integrating these standards looks like this:

```text
nextjs-project/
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
│   │   └── ci.yml             # Customized from ci-template.yml
│   ├── PULL_REQUEST_TEMPLATE.md
│   ├── CODEOWNERS
│   └── dependabot.yml
├── pages/ or src/app/
├── package.json
└── README.md
```

## Sample `package.json`

Ensure your `package.json` includes the standard lint, format, and test scripts expected by `ci.yml`:

```json
{
  "name": "nextjs-standard-example",
  "version": "1.0.0",
  "private": true,
  "scripts": {
    "dev": "next dev",
    "build": "next build",
    "start": "next start",
    "lint": "next lint",
    "format:check": "prettier --check .",
    "format": "prettier --write .",
    "test": "jest"
  },
  "dependencies": {
    "next": "^14.2.0",
    "react": "^18.3.0",
    "react-dom": "^18.3.0"
  },
  "devDependencies": {
    "typescript": "^5.0.0",
    "prettier": "^3.0.0",
    "jest": "^29.0.0"
  }
}
```

## Setup Command

To apply standards to this Next.js project, run:
```bash
# From within the target nextjs-project directory
path/to/github-standards/scripts/bootstrap.sh
```
Choose Options: 1, 2, 3, 5, 6, 7.
Then, copy `ci-template.yml` to `ci.yml` and ensure it runs `npm run lint` and `npm run test`.
