# Shared facts for the repo-setup scripts. Source it; do not run it.
#
# One definition of what a healthy .gitignore holds, so component-status.sh
# and check-structure.sh cannot drift apart.

# shellcheck disable=SC2034  # used by the scripts that source this file
GITIGNORE_REQUIRED_ENTRIES=('.env' '.env.*' '*.local.*')

# json_valid FILE: succeed when FILE parses as JSON.
json_valid() {
  python3 -c 'import json,sys; json.load(open(sys.argv[1]))' "$1" 2>/dev/null
}
