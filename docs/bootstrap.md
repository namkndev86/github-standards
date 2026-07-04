# Scripts & Bootstrapping

This repository provides automation scripts to set up, integrate, and verify standards compliance in existing or new codebases.

---

## 🚀 Bootstrap Script (`bootstrap.sh`)

`scripts/bootstrap.sh` is an interactive CLI bootstrapper. It queries the target repository path and displays sequential prompts to install selected configuration assets.

### Safety Guards
- **No force overwrite**: The script detects if a target file already exists and explicitly prompts you to confirm overwriting it.
- **Git Repo Validation**: Checks if target is a valid Git directory and raises warnings if it cannot find `.git`.

### Example Run
1. Execute the bootstrapper:
   ```bash
   ./scripts/bootstrap.sh
   ```
2. Terminal interaction:
   ```text
   ==========================================================
            GITHUB STANDARDS TOOLKIT BOOTSTRAPPER            
   ==========================================================

   Where is the target repository located?
   Target path [default: .]: ../my-awesome-app
   Target repository set to: /home/user/ws/my-awesome-app

   Please select the standards you want to install:
   1. Sync Labels & Code Config (Labels as Code)? (y/N): y
   2. Structured Issue Forms (Bug, Feature, Task)? (y/N): y
   3. Pull Request Template? (y/N): y
   4. CODEOWNERS configuration? (y/N): n
   5. GitHub Action Workflows (stale, release-drafter, ci, etc.)? (y/N): y
   6. Dependabot auto-update configuration? (y/N): y
   7. Standard Repository Guides (Security, Contributing, License)? (y/N): y

   Starting installation of selected components...
   ...
   ✓ Copied: /home/user/ws/my-awesome-app/.github/labels/labels.yml
   ...
   ==========================================================
               STANDARDS BOOTSTRAP COMPLETED!                
   ==========================================================
   ```

---

## 🛠 Local Hook Installer (`install.sh`)

`scripts/install.sh` configures local developer environment validation rules.

### Action
It copies a custom `commit-msg` git hook into the target `.git/hooks/` folder.
Whenever a developer runs `git commit`, the hook validates that the commit message format complies with Conventional Commits regex standards:
`^(feat|fix|docs|refactor|perf|test|build|ci|chore|revert)(\([a-zA-Z0-9\.\-\_ ]+\))?!?: .+$`

If the message fails compliance, the commit is aborted and a clear error is shown with allowed prefix descriptors.

---

## 🔎 Compliance Verifier (`verify.sh`)

`scripts/verify.sh` runs a checklist validation on files and directories to ensure all standards are correct before pushing or publishing changes.

### Running Verification
Verify the current directory:
```bash
./scripts/verify.sh
```

Verify a sibling directory:
```bash
./scripts/verify.sh ../my-awesome-app
```

### Checks Performed
1. **Core Layout**: Verifies target houses `.github/CODEOWNERS` and `.github/dependabot.yml`.
2. **Labels**: Checks presence of `.github/labels/labels.yml`.
3. **Templates**: Validates existence of PR templates, issue templates, and `config.yml`.
4. **Action Workflows**: Verifies all workflows are present.
5. **YAML Validity**: If Python 3 is available on the machine, compiles and runs safe parsers to test syntax correctness of all YAML files.
