#!/usr/bin/env bash
# Report the status of each repo-setup component, for the status board.
#
# Usage: component-status.sh [repo-root]
#
# Output: one component per line, four tab-separated fields:
#   Component<TAB>name<TAB>status<TAB>detail
# status is ok, absent, misconfigured, differs or n/a. Rows come in board order:
# CLAUDE.md, .claude/, .gitignore, docs layout, standards, git workflow,
# commit-message skill, agent skills, OpenSpec. After the rows it prints the Signal lines of detect-signals.sh unchanged. Exit 0 whenever the
# script ran.
#
# Notes: reads files only and makes no network calls. Content quality of CLAUDE.md belongs to repo-context-audit, so CLAUDE.md is
# ok whenever it exists. openspec validate is not run here.
set -euo pipefail

script_dir="$(cd "$(dirname "$0")" && pwd)"
# shellcheck source=lib.sh
source "$script_dir/lib.sh"

repo_root="${1:-.}"
cd "$repo_root"

row() {
  printf 'Component\t%s\t%s\t%s\n' "$1" "$2" "$3"
}

# Run detect-signals.sh once.
signals="$("$script_dir/detect-signals.sh" .)"

signal_value() {
  local key="$1"
  awk -F'\t' -v key="$key" '$2 == key { print $3 }' <<<"$signals"
}

claude_md_row() {
  if [[ -f CLAUDE.md ]]; then
    row "CLAUDE.md" ok "$(wc -l < CLAUDE.md | tr -d ' ') lines"
  else
    row "CLAUDE.md" absent "no CLAUDE.md"
  fi
}

# Folder and settings.json only. Rules and references files are not checked
# here: repo-context-audit owns them.
claude_dir_row() {
  if [[ ! -d .claude ]]; then
    row ".claude/" absent "no .claude/ folder"
  elif [[ ! -f .claude/settings.json ]]; then
    row ".claude/" misconfigured "settings.json missing"
  elif ! json_valid .claude/settings.json; then
    row ".claude/" misconfigured "settings.json is not valid JSON"
  else
    row ".claude/" ok "settings.json in place"
  fi
}

gitignore_row() {
  local entry missing=()
  if [[ ! -f .gitignore ]]; then
    row ".gitignore" absent "no .gitignore"
    return
  fi
  for entry in "${GITIGNORE_REQUIRED_ENTRIES[@]}"; do
    grep -qxF -- "$entry" .gitignore || missing+=("$entry")
  done
  if (( ${#missing[@]} > 0 )); then
    row ".gitignore" misconfigured "missing: ${missing[*]}"
  else
    row ".gitignore" ok "required entries present"
  fi
}

docs_row() {
  local missing=() found=0
  if [[ -d docs/adr ]]; then found=$((found + 1)); else missing+=("adr/"); fi
  if [[ -f docs/CONTRIBUTING.md || -f CONTRIBUTING.md || -f .github/CONTRIBUTING.md ]]; then
    found=$((found + 1))
  else
    missing+=("contributing guide")
  fi
  if [[ -f GLOSSARY.md || -f GLOSSARY-MAP.md ]]; then
    found=$((found + 1))
  else
    missing+=("GLOSSARY.md")
  fi
  if (( found == 0 )); then
    row "docs layout" absent "docs/adr/, contributing guide, GLOSSARY.md"
  elif (( ${#missing[@]} > 0 )); then
    row "docs layout" misconfigured "missing: ${missing[*]}"
  else
    row "docs layout" ok "docs/adr/, contributing guide, GLOSSARY.md"
  fi
}

# Standards are copies of templates. ok needs one standard file and a
# CLAUDE.md pointer to docs/standards.
standards_row() {
  local count=0
  [[ -d docs/standards ]] && count="$(find docs/standards -maxdepth 1 -name '*-standard.md' | wc -l | tr -d ' ')"
  if (( count == 0 )); then
    row "standards" absent "no docs/standards/ files"
  elif ! grep -q 'docs/standards' CLAUDE.md 2>/dev/null; then
    row "standards" misconfigured "$count standards, no CLAUDE.md pointer"
  else
    row "standards" ok "$count standards, CLAUDE.md pointer present"
  fi
}

# The git workflow is a CLAUDE.md section with seven labelled fields. absent: no
# section. misconfigured: a label is missing. Field values are not judged here.
git_workflow_row() {
  local label missing=()
  if ! grep -q '^## Git Workflow' CLAUDE.md 2>/dev/null; then
    row "git workflow" absent "no ## Git Workflow section in CLAUDE.md"
    return
  fi
  for label in Integration Merges Branches Authority Tickets Commits Daemon; do
    grep -q "^- \*\*${label}:\*\*" CLAUDE.md || missing+=("$label")
  done
  if (( ${#missing[@]} > 0 )); then
    row "git workflow" misconfigured "missing fields: ${missing[*]}"
  else
    row "git workflow" ok "all seven fields present"
  fi
}

# The repo owns its copy of the skill. Present means ok, with a note when a
# tracker is configured but its doc names no ticket ID convention.
commit_message_row() {
  local skill=.claude/skills/commit-message/SKILL.md doc=docs/agents/issue-tracker.md
  if [[ ! -f "$skill" ]]; then
    row "commit-message skill" absent "no local copy"
  elif [[ -f "$doc" ]] && ! grep -qi 'ticket id' "$doc"; then
    row "commit-message skill" ok "copy present, $doc has no Ticket ID line"
  else
    row "commit-message skill" ok "copy present"
  fi
}

# The agent-skills config is written by /setup-matt-pocock-skills.
agent_skills_row() {
  if [[ -f docs/agents/issue-tracker.md ]] && grep -q '^## Agent skills' CLAUDE.md 2>/dev/null; then
    row "agent skills" ok "docs/agents/ and CLAUDE.md block present"
  elif [[ -d docs/agents ]] || grep -q '^## Agent skills' CLAUDE.md 2>/dev/null; then
    row "agent skills" misconfigured "docs/agents/ or the CLAUDE.md block is missing"
  else
    row "agent skills" absent "no issue tracker config"
  fi
}

openspec_row() {
  local tool
  tool="$(signal_value spec_tool)"
  if [[ -d openspec ]]; then
    if [[ "$(signal_value openspec_skills)" == yes ]]; then
      row "OpenSpec" ok "openspec/ present"
    else
      row "OpenSpec" misconfigured "openspec/ present, openspec skills not installed"
    fi
  elif [[ "$tool" != none ]]; then
    row "OpenSpec" n/a "$tool detected"
  else
    row "OpenSpec" absent "no spec tool"
  fi
}

claude_md_row
claude_dir_row
gitignore_row
docs_row
standards_row
git_workflow_row
commit_message_row
agent_skills_row
openspec_row
# Pass the signals through so the caller need not run detect-signals.sh again.
printf '%s\n' "$signals"
exit 0
