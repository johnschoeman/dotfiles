#!/usr/bin/env bash
# Measure the deterministic facts about a repo's Claude-facing context.
#
# Usage: measure-context.sh [repo-root]
#
# Output: first one Area line per area, in board order, four tab-separated
# fields:
#   Area<TAB>name<TAB>status<TAB>detail
# name is CLAUDE.md, READMEs, rules or references. status is ok, problems, gaps
# or suggestions, by the worst finding in that area. detail is the finding count.
# Then one finding per line, four tab-separated fields:
#   group<TAB>file<TAB>message<TAB>fix
# group is Problems, Gaps or Suggestions. A link finding names file:line.
# Exit 0 whenever the script ran.
#
# Notes: reads files only. Makes no network calls. Uses tracked files when the
# directory is a git repo, so untracked worktrees and build output stay out.
set -euo pipefail

SIZE_LIMIT=200

repo_root="${1:-.}"
cd "$repo_root"

finding() {
  local group="$1" file="$2" message="$3" fix="$4"
  printf '%s\t%s\t%s\t%s\n' "$group" "$file" "$message" "$fix"
}

list_files() {
  if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    git ls-files --cached --others --exclude-standard
  else
    find . -type f -not -path './.git/*' -not -path '*/node_modules/*' | sed 's|^\./||'
  fi
}

check_claude_size() {
  local lines
  if [[ ! -f CLAUDE.md ]]; then
    finding Gaps CLAUDE.md "CLAUDE.md is missing" "copy claude-template-simple.md or claude-template-full.md from the repo-setup skill"
    return
  fi
  lines="$(wc -l < CLAUDE.md | tr -d ' ')"
  if (( lines > SIZE_LIMIT )); then
    finding Problems CLAUDE.md "CLAUDE.md has $lines lines, over the $SIZE_LIMIT-line target" \
      "move detail to .claude/references/ and link it"
  fi
}

# An empty rules or references file is a Gap. Quality is judged by the skill.
check_context_files() {
  local file
  for file in .claude/rules/*.md .claude/references/*.md; do
    [[ -f "$file" ]] || continue
    if ! grep -q '[^[:space:]]' "$file"; then
      finding Gaps "$file" "file is empty" "fill it in or delete it"
    fi
  done
}

check_readmes() {
  local files dir
  files="$(list_files)"
  # Top-level directories that hold tracked files but no README.md
  printf '%s\n' "$files" | awk -F/ 'NF>1 && $1 !~ /^\./ {print $1}' | sort -u |
    while IFS= read -r dir; do
      case "$dir" in node_modules|dist|vendor|build) continue ;; esac
      if ! printf '%s\n' "$files" | grep -qix "$dir/README.md"; then
        finding Suggestions "$dir/" "directory has no README.md" "add a README.md that indexes the directory"
      fi
    done
}

check_links() {
  local file dir link target
  list_files | grep -E '(^|/)(README|CLAUDE)\.md$' |
    while IFS= read -r file; do
      dir="$(dirname "$file")"
      grep -on ']([^)]*)' "$file" 2>/dev/null | sed -e 's/:](/\t/' -e 's/)$//' |
        while IFS=$'\t' read -r lineno link; do
          case "$link" in http*|mailto:*|\#*|'') continue ;; esac
          target="${link%%#*}"
          [[ -z "$target" ]] && continue
          if [[ ! -e "$dir/$target" ]]; then
            finding Problems "$file:$lineno" "broken relative link: $link" "fix or remove the link"
          fi
        done
    done
}

# Print the Area lines, then the findings.
print_report() {
  local findings="$1"
  awk -F'\t' -v OFS='\t' '
    function area(file) {
      if (file ~ /^CLAUDE\.md/) return "CLAUDE.md"
      if (file ~ /^\.claude\/rules\//) return "rules"
      if (file ~ /^\.claude\/references\//) return "references"
      return "READMEs"
    }
    function rank(g) { return g == "Problems" ? 3 : g == "Gaps" ? 2 : 1 }
    NF >= 4 {
      a = area($2); n[a]++
      if (rank($1) > worst[a]) worst[a] = rank($1)
    }
    END {
      split("CLAUDE.md READMEs rules references", order, " ")
      for (i = 1; i <= 4; i++) {
        a = order[i]
        st = worst[a] == 3 ? "problems" : worst[a] == 2 ? "gaps" : worst[a] == 1 ? "suggestions" : "ok"
        detail = n[a] ? n[a] " finding" (n[a] > 1 ? "s" : "") : "no findings"
        print "Area", a, st, detail
      }
    }' <<<"$findings"
  [[ -z "$findings" ]] || printf '%s\n' "$findings"
}

all_findings="$(
  check_claude_size || true
  check_context_files || true
  check_readmes || true
  check_links || true
)"
print_report "$all_findings"
exit 0
