# Contributing Guidelines

Thank you for your interest in contributing to this project! We welcome and appreciate contributions of all kinds, whether it's reporting bugs, suggesting features, updating documentation, or submitting code changes.

Please take a moment to review this document to ensure a smooth contribution workflow.

## Code of Conduct

By participating in this project, you agree to abide by our [Code of Conduct](CODE_OF_CONDUCT.md).

## How Can I Contribute?

### 1. Reporting Bugs
Before opening a bug report, search existing issues to see if it has already been reported. If not, file a new bug report using our [Bug Report Form](.github/ISSUE_TEMPLATE/bug_report.yml).

### 2. Suggesting Features
Have an idea to make the project better? Use the [Feature Request Form](.github/ISSUE_TEMPLATE/feature_request.yml) to submit your suggestion.

### 3. Submitting Pull Requests
- Fork the repository and create a branch from `main` or `master`.
- Keep your branch updated with the upstream repository.
- Ensure your PR title adheres to [Conventional Commits](#conventional-commits) (e.g., `feat: add user authentication`).
- Make sure all tests pass and there are no linting errors.
- Reference the issue number that your PR resolves in the description (e.g., `Fixes #42`).

---

## Technical Standards

### Conventional Commits

We enforce the Conventional Commits specification for PR titles and commit messages.

Format: `<type>(<scope>): <description>`

Allowed types:
- `feat`: A new feature
- `fix`: A bug fix
- `docs`: Documentation updates
- `refactor`: Code restructuring without fixing a bug or adding a feature
- `perf`: Code changes that improve performance
- `test`: Adding or correcting tests
- `build`: Changes that affect the build system or external dependencies
- `ci`: Changes to CI/CD configuration files and scripts
- `chore`: General chores, configurations, or non-source modifications
- `revert`: Reverting a previous commit

Example:
> `feat(auth): support multi-factor authentication`

### Git Branching Strategy
We recommend using the following branch naming prefix structure:
- `feature/...` for new features
- `bugfix/...` or `hotfix/...` for fixes
- `docs/...` for documentation improvements
- `refactor/...` or `chore/...` for structural/maintenance work

### Code Quality Checklist
Before submitting a PR:
1. Run local linters: `npm run lint` (or equivalent).
2. Run formatters: `npm run format` (or equivalent).
3. Run tests: `npm run test` (or equivalent).
4. Do not commit debug tools (like `console.log`, `debugger`, or commented-out large blocks of code).
