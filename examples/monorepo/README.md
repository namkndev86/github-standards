# Monorepo Standards Integration Example

This example demonstrates how to integrate the GitHub Standards Toolkit into a Monorepo structured project (e.g. `pnpm` workspaces, `Turborepo`, or `Lerna`).

## Project Structure

In a monorepo, standards are placed at the root level, but configurations (such as Dependabot or CODEOWNERS) are customized to monitor individual packages.

```text
monorepo-project/
├── .github/
│   ├── CODEOWNERS             # Paths point to respective team owners
│   ├── dependabot.yml         # Monitors packages/ dirs separately
│   └── ...
├── apps/
│   ├── web/                   # Frontend app (e.g. Next.js)
│   └── api/                   # Backend app (e.g. NestJS)
├── packages/
│   ├── ui/                    # Shared design system components
│   └── tsconfig/              # Shared TypeScript configurations
├── package.json
├── pnpm-workspace.yaml
├── turbo.json
└── README.md
```

## Customizing `CODEOWNERS` for Monorepos

Monorepos typically partition code ownership by folder:

```text
# Global fallback
*                        @devops-lead

# Applications
/apps/web/               @org/frontend-team
/apps/api/               @org/backend-team

# Core shared libraries
/packages/ui/            @org/design-system-team
/packages/tsconfig/      @org/devops-lead
```

## Customizing `dependabot.yml` for Monorepos

For monorepos, Dependabot needs config lines matching each module:

```yaml
version: 2
updates:
  # Root dependencies
  - package-ecosystem: "npm"
    directory: "/"
    schedule:
      interval: "weekly"
    groups:
      root-dependencies:
        patterns: ["*"]

  # Web frontend app
  - package-ecosystem: "npm"
    directory: "/apps/web"
    schedule:
      interval: "weekly"
    groups:
      web-dependencies:
        patterns: ["*"]

  # API backend app
  - package-ecosystem: "npm"
    directory: "/apps/api"
    schedule:
      interval: "weekly"
    groups:
      api-dependencies:
        patterns: ["*"]

  # UI Design System
  - package-ecosystem: "npm"
    directory: "/packages/ui"
    schedule:
      interval: "weekly"
    groups:
      ui-dependencies:
        patterns: ["*"]
```

## Setup Command

Apply standards at the root:
```bash
path/to/github-standards/scripts/bootstrap.sh
```
Choose all options, and manually configure `.github/CODEOWNERS` and `.github/dependabot.yml` based on the patterns above.
