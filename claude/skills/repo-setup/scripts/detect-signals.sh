#!/usr/bin/env bash
# Detect the signals repo-setup needs.
#
# Usage: detect-signals.sh [repo-root]
#
# Output: one signal per line, four tab-separated fields:
#   Signal<TAB>key<TAB>value<TAB>reason (empty except for template)
# Keys: template (value simple or full, with the reason), spec_tool,
# openspec_dir, openspec_cli, openspec_skills, std_python, std_shell,
# std_markdown (file counts), std_openspec (yes or no).
# Exit 0 whenever the script ran.
#
# Notes: reads files only. Makes no network calls.
set -euo pipefail

repo_root="${1:-.}"
cd "$repo_root"

signal() {
  printf 'Signal\t%s\t%s\t\n' "$1" "$2"
}

yes_no() {
  if "$@" >/dev/null 2>&1; then echo yes; else echo no; fi
}

# OpenSpec 2.x installs its skills globally by default. A project install
# (skillsScope: project) puts them in .claude/skills or .agents/skills.
openspec_skills_installed() {
  local dir
  for dir in "$HOME/.claude/skills" "$HOME/.agents/skills" .claude/skills .agents/skills; do
    [[ -f "$dir/openspec-propose/SKILL.md" ]] && return 0
  done
  return 1
}

detect_spec_tool() {
  if [[ -d .specify ]]; then echo "Spec Kit (.specify/)"
  elif [[ -d .kiro/specs ]]; then echo "Kiro (.kiro/specs/)"
  elif [[ -d .taskmaster ]]; then echo "Task Master (.taskmaster/)"
  else echo none
  fi
}

pick_template() {
  local manifests marker
  for marker in pnpm-workspace.yaml lerna.json turbo.json nx.json; do
    if [[ -f "$marker" ]]; then
      echo "full	workspace config ($marker)"
      return
    fi
  done
  if [[ -f package.json ]] && grep -q '"workspaces"' package.json; then
    echo "full	workspace config (package.json workspaces)"
    return
  fi
  # The path test keeps root-level manifests out of the count.
  manifests="$(find . -maxdepth 3 \( -name .git -o -name node_modules -o -name dist -o -name vendor \) -prune -o \
    -type f -path './*/*' \
    \( -name package.json -o -name pyproject.toml -o -name go.mod -o -name Cargo.toml -o -name pom.xml -o -name build.gradle \) \
    -print | wc -l | tr -d ' ')"
  if (( manifests >= 2 )); then
    echo "full	$manifests package manifests below the root"
  else
    echo "simple	single package"
  fi
}

template_signal() {
  local choice reason
  IFS=$'\t' read -r choice reason < <(pick_template)
  printf 'Signal\ttemplate\t%s\t%s\n' "$choice" "$reason"
}

count_ext() {
  local files
  if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    files="$(git ls-files --cached --others --exclude-standard)"
  else
    files="$(find . \( -name .git -o -name node_modules -o -name dist -o -name vendor \) -prune -o -type f -print | sed 's|^\./||')"
  fi
  printf '%s\n' "$files" | grep -Ev '(^|/)(node_modules|dist|vendor)/' | grep -Ec "\.($1)$" || true
}

template_signal
signal std_python "$(count_ext 'py')"
signal std_shell "$(count_ext 'sh|bash')"
signal std_markdown "$(count_ext 'md')"
signal std_openspec "$(yes_no test -d openspec)"
signal spec_tool "$(detect_spec_tool)"
signal openspec_dir "$(yes_no test -d openspec)"
signal openspec_cli "$(yes_no command -v openspec)"
signal openspec_skills "$(yes_no openspec_skills_installed)"
exit 0
