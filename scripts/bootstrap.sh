#!/usr/bin/env bash

# GitHub Standards Toolkit Bootstrap Script
# Enables copying specific standards and templates to target repositories with safety prompts.

set -euo pipefail

# ANSI color codes for rich visual terminal outputs
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Print banner
echo -e "${BLUE}"
echo "=========================================================="
echo "         GITHUB STANDARDS TOOLKIT BOOTSTRAPPER            "
echo "=========================================================="
echo -e "${NC}"

# Source directory resolution (directory where this script's repo is located)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

# Ask for target directory
echo -e "${CYAN}Where is the target repository located?${NC}"
read -rp "Target path [default: .]: " TARGET_PATH
TARGET_PATH="${TARGET_PATH:-.}"

# Resolve absolute path of target
if ! TARGET_DIR="$(cd "${TARGET_PATH}" && pwd 2>/dev/null)"; then
  echo -e "${RED}Error: Target path '${TARGET_PATH}' does not exist.${NC}"
  exit 1
fi

echo -e "${GREEN}Target repository set to: ${TARGET_DIR}${NC}\n"

# Verify target directory is a git repository or ask to proceed
if [ ! -d "${TARGET_DIR}/.git" ]; then
  echo -e "${YELLOW}Warning: Target directory does not appear to be a Git repository (.git not found).${NC}"
  read -rp "Do you want to continue anyway? (y/N): " proceed
  if [[ ! "${proceed}" =~ ^[Yy]$ ]]; then
    echo -e "${RED}Aborted.${NC}"
    exit 0
  fi
fi

# Function to safely copy a file
safe_copy() {
  local src="$1"
  local dest="$2"

  # Ensure destination parent directory exists
  mkdir -p "$(dirname "$dest")"

  if [ -f "$dest" ]; then
    echo -e "${YELLOW}File already exists: $(basename "$dest") at $(dirname "$dest")${NC}"
    read -rp "Overwrite? (y/N): " choice
    if [[ "${choice}" =~ ^[Yy]$ ]]; then
      cp "$src" "$dest"
      echo -e "${GREEN}✓ Overwritten: $dest${NC}"
    else
      echo -e "${BLUE}ℹ Skipped: $dest${NC}"
    fi
  else
    cp "$src" "$dest"
    echo -e "${GREEN}✓ Copied: $dest${NC}"
  fi
}

# Choices initialization
choose_labels=false
choose_issues=false
choose_pr=false
choose_owners=false
choose_actions=false
choose_dependabot=false
choose_templates=false

# Interactive selections
echo -e "${CYAN}Please select the standards you want to install:${NC}"

read -rp "1. Sync Labels & Code Config (Labels as Code)? (y/N): " yn; [[ "$yn" =~ ^[Yy]$ ]] && choose_labels=true
read -rp "2. Structured Issue Forms (Bug, Feature, Task)? (y/N): " yn; [[ "$yn" =~ ^[Yy]$ ]] && choose_issues=true
read -rp "3. Pull Request Template? (y/N): " yn; [[ "$yn" =~ ^[Yy]$ ]] && choose_pr=true
read -rp "4. CODEOWNERS configuration? (y/N): " yn; [[ "$yn" =~ ^[Yy]$ ]] && choose_owners=true
read -rp "5. GitHub Action Workflows (stale, release-drafter, ci, etc.)? (y/N): " yn; [[ "$yn" =~ ^[Yy]$ ]] && choose_actions=true
read -rp "6. Dependabot auto-update configuration? (y/N): " yn; [[ "$yn" =~ ^[Yy]$ ]] && choose_dependabot=true
read -rp "7. Standard Repository Guides (Security, Contributing, License, Readme template)? (y/N): " yn; [[ "$yn" =~ ^[Yy]$ ]] && choose_templates=true

echo -e "\n${MAGENTA}Starting installation of selected components...${NC}\n"

# 1. Labels
if [ "$choose_labels" = true ]; then
  echo -e "${CYAN}--> Copying Labels...${NC}"
  safe_copy "${REPO_ROOT}/.github/labels/labels.yml" "${TARGET_DIR}/.github/labels/labels.yml"
fi

# 2. Issue Forms
if [ "$choose_issues" = true ]; then
  echo -e "${CYAN}--> Copying Issue Forms...${NC}"
  safe_copy "${REPO_ROOT}/.github/ISSUE_TEMPLATE/config.yml" "${TARGET_DIR}/.github/ISSUE_TEMPLATE/config.yml"
  safe_copy "${REPO_ROOT}/.github/ISSUE_TEMPLATE/bug_report.yml" "${TARGET_DIR}/.github/ISSUE_TEMPLATE/bug_report.yml"
  safe_copy "${REPO_ROOT}/.github/ISSUE_TEMPLATE/feature_request.yml" "${TARGET_DIR}/.github/ISSUE_TEMPLATE/feature_request.yml"
  safe_copy "${REPO_ROOT}/.github/ISSUE_TEMPLATE/task.yml" "${TARGET_DIR}/.github/ISSUE_TEMPLATE/task.yml"
fi

# 3. Pull Request Template
if [ "$choose_pr" = true ]; then
  echo -e "${CYAN}--> Copying Pull Request Template...${NC}"
  safe_copy "${REPO_ROOT}/.github/PULL_REQUEST_TEMPLATE.md" "${TARGET_DIR}/.github/PULL_REQUEST_TEMPLATE.md"
fi

# 4. CODEOWNERS
if [ "$choose_owners" = true ]; then
  echo -e "${CYAN}--> Copying CODEOWNERS...${NC}"
  safe_copy "${REPO_ROOT}/.github/CODEOWNERS" "${TARGET_DIR}/.github/CODEOWNERS"
fi

# 5. Actions / Workflows
if [ "$choose_actions" = true ]; then
  echo -e "${CYAN}--> Copying GitHub Actions Workflows...${NC}"
  safe_copy "${REPO_ROOT}/.github/workflows/sync-labels.yml" "${TARGET_DIR}/.github/workflows/sync-labels.yml"
  safe_copy "${REPO_ROOT}/.github/workflows/pr-title.yml" "${TARGET_DIR}/.github/workflows/pr-title.yml"
  safe_copy "${REPO_ROOT}/.github/workflows/release-drafter.yml" "${TARGET_DIR}/.github/workflows/release-drafter.yml"
  safe_copy "${REPO_ROOT}/.github/release-drafter.yml" "${TARGET_DIR}/.github/release-drafter.yml"
  safe_copy "${REPO_ROOT}/.github/workflows/stale.yml" "${TARGET_DIR}/.github/workflows/stale.yml"
  safe_copy "${REPO_ROOT}/.github/workflows/codeql.yml" "${TARGET_DIR}/.github/workflows/codeql.yml"
  safe_copy "${REPO_ROOT}/.github/workflows/dependency-review.yml" "${TARGET_DIR}/.github/workflows/dependency-review.yml"
  safe_copy "${REPO_ROOT}/.github/workflows/ci-template.yml" "${TARGET_DIR}/.github/workflows/ci-template.yml"
fi

# 6. Dependabot
if [ "$choose_dependabot" = true ]; then
  echo -e "${CYAN}--> Copying Dependabot Config...${NC}"
  safe_copy "${REPO_ROOT}/.github/dependabot.yml" "${TARGET_DIR}/.github/dependabot.yml"
fi

# 7. Standard Guides / Templates
if [ "$choose_templates" = true ]; then
  echo -e "${CYAN}--> Copying Repository templates...${NC}"
  safe_copy "${REPO_ROOT}/templates/SECURITY.md" "${TARGET_DIR}/SECURITY.md"
  safe_copy "${REPO_ROOT}/templates/CONTRIBUTING.md" "${TARGET_DIR}/CONTRIBUTING.md"
  safe_copy "${REPO_ROOT}/templates/CODE_OF_CONDUCT.md" "${TARGET_DIR}/CODE_OF_CONDUCT.md"
  safe_copy "${REPO_ROOT}/templates/LICENSE.md" "${TARGET_DIR}/LICENSE.md"
  
  echo -e "${YELLOW}Do you want to copy the README.template.md as the main README.md?${NC}"
  read -rp "Copy to README.md? (y/N): " copy_readme
  if [[ "$copy_readme" =~ ^[Yy]$ ]]; then
    safe_copy "${REPO_ROOT}/templates/README.template.md" "${TARGET_DIR}/README.md"
  fi
fi

echo -e "\n${GREEN}==========================================================${NC}"
echo -e "${GREEN}            STANDARDS BOOTSTRAP COMPLETED!                ${NC}"
echo -e "${GREEN}==========================================================${NC}\n"
echo -e "Next steps:"
echo -e "1. Open ${YELLOW}CODEOWNERS${NC} and update the owner username/team."
echo -e "2. Verify all path settings in ${YELLOW}.github/dependabot.yml${NC} match target ecosystem directories."
echo -e "3. Push the files to your repository to activate issue forms, dependabot, and workflows."
