#!/usr/bin/env bash

# GitHub Standards Toolkit Installer
# Sets up local git hooks (e.g. commit-msg linter for conventional commits) and helper utilities.

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}==========================================================${NC}"
echo -e "${BLUE}            LOCAL GIT STANDARDS HOOK INSTALLER            ${NC}"
echo -e "${BLUE}==========================================================${NC}\n"

# Verify we are in a Git repository
if [ ! -d ".git" ]; then
  echo -e "${RED}Error: This script must be run from the root of a Git repository.${NC}"
  exit 1
fi

HOOKS_DIR=".git/hooks"
COMMIT_MSG_HOOK="${HOOKS_DIR}/commit-msg"

echo -e "${BLUE}Installing local commit-msg git hook...${NC}"

# Write commit-msg hook
cat << 'EOF' > "${COMMIT_MSG_HOOK}"
#!/usr/bin/env bash

# local git hook to enforce Conventional Commits on local commits.
# Matches: feat(scope): subject, fix: subject, chore: subject, etc.

commit_msg_file=$1
commit_msg=$(cat "$commit_msg_file")

# Regular expression to match Conventional Commits specifications
CONVENTIONAL_REGEX="^(feat|fix|docs|refactor|perf|test|build|ci|chore|revert)(\([a-zA-Z0-9\.\-\_ ]+\))?!?: .+$"

if ! [[ "$commit_msg" =~ $CONVENTIONAL_REGEX ]]; then
  echo -e "\e[31mError: Commit message does not match Conventional Commits format!\e[0m"
  echo -e "Allowed prefixes: \e[33mfeat, fix, docs, refactor, perf, test, build, ci, chore, revert\e[0m"
  echo -e "Format: \e[32mtype(scope): subject\e[0m  or  \e[32mtype: subject\e[0m"
  echo -e "Example: \e[32mfeat(auth): add google sign-in option\e[0m"
  exit 1
fi
EOF

# Make hook executable
chmod +x "${COMMIT_MSG_HOOK}"

echo -e "${GREEN}✓ Local commit-msg git hook installed successfully at ${COMMIT_MSG_HOOK}!${NC}"
echo -e "${GREEN}✓ Local commits will now be validated against Conventional Commits before being allowed.${NC}\n"
