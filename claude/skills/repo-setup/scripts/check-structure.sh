#!/usr/bin/env bash
# Check the structural facts of a repo's Claude setup.
#
# Usage: check-structure.sh [repo-root]
#
# Output: one finding per line, four tab-separated fields:
#   group<TAB>file<TAB>message<TAB>fix
# group is Problems, Gaps, Suggestions or Info. Exit 0 whenever the script ran.
#
# Notes: reads files only. Makes no network calls. Info lines list docs folders
# that exist, so the skill can offer only the absent ones. Rules and references
# files are not checked here: repo-context-audit owns them.
set -euo pipefail

script_dir="$(cd "$(dirname "$0")" && pwd)"
# shellcheck source=lib.sh
source "$script_dir/lib.sh"

repo_root="${1:-.}"
cd "$repo_root"

finding() {
  local group="$1" file="$2" message="$3" fix="$4"
  printf '%s\t%s\t%s\t%s\n' "$group" "$file" "$message" "$fix"
}

check_settings() {
  if [[ ! -f .claude/settings.json ]]; then
    finding Gaps .claude/settings.json "settings.json is missing" "copy the template"
    return
  fi
  if ! json_valid .claude/settings.json; then
    finding Problems .claude/settings.json "settings.json is not valid JSON" "fix the syntax"
  fi
}

check_gitignore() {
  local entry
  if [[ ! -f .gitignore ]]; then
    finding Problems .gitignore ".gitignore is missing" "create it with the required entries"
    return
  fi
  for entry in "${GITIGNORE_REQUIRED_ENTRIES[@]}"; do
    grep -qxF -- "$entry" .gitignore ||
      finding Problems .gitignore "required entry missing: $entry" "add $entry"
  done
  if ! grep -qxE 'secrets/\*{0,2}' .gitignore; then
    finding Suggestions .gitignore "recommended entry missing: secrets/" "add secrets/"
  fi
}

report_docs_folders() {
  [[ -d docs/adr ]] && finding Info "docs/adr/" "exists" ""
  [[ -d docs/standards ]] && finding Info "docs/standards/" "exists" ""
  return 0
}

check_settings
check_gitignore
report_docs_folders
exit 0
