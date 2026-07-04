# NestJS Standards Integration Example

This example demonstrates how to integrate the GitHub Standards Toolkit into a NestJS backend application.

## Project Structure

```text
nestjs-project/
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
├── test/
├── package.json
└── README.md
```

## Sample `package.json`

```json
{
  "name": "nestjs-standard-example",
  "version": "1.0.0",
  "private": true,
  "scripts": {
    "build": "nest build",
    "format": "prettier --write \"src/**/*.ts\" \"test/**/*.ts\"",
    "format:check": "prettier --check \"src/**/*.ts\" \"test/**/*.ts\"",
    "start": "nest start",
    "start:dev": "nest start --watch",
    "lint": "eslint \"{src,apps,libs,test}/**/*.ts\" --fix",
    "test": "jest",
    "test:cov": "jest --coverage",
    "test:e2e": "jest --config ./test/jest-e2e.json"
  },
  "dependencies": {
    "@nestjs/common": "^10.0.0",
    "@nestjs/core": "^10.0.0",
    "reflect-metadata": "^0.2.0",
    "rxjs": "^7.8.0"
  },
  "devDependencies": {
    "@nestjs/cli": "^10.0.0",
    "@nestjs/testing": "^10.0.0",
    "@types/jest": "^29.5.0",
    "jest": "^29.5.0",
    "prettier": "^3.0.0",
    "typescript": "^5.1.0"
  }
}
```

## Setup Command

To apply standards to this NestJS project, run:
```bash
path/to/github-standards/scripts/bootstrap.sh
```
Choose Options: 1, 2, 3, 4 (NestJS projects often use CODEOWNERS to tag backend teams), 5, 6, 7.
Ensure you update the `ci.yml` template to run standard test commands (like `npm run test` and `npm run test:e2e`).
