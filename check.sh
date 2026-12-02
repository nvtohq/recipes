#!/bin/bash
# Checks every recipe's syntax and header, and every skill's front matter.
# Uses shellcheck as well when it is installed.
set -euo pipefail
cd "$(dirname "$0")"

fail=0
bad() { printf 'FAIL %s: %s\n' "$1" "$2"; fail=1; }

for f in recipes/*.sh; do
  bash -n "$f" || bad "$f" "syntax error"
  [ "$(head -n 1 "$f")" = "#!/bin/bash" ] || bad "$f" "first line must be #!/bin/bash"
  grep -q '^set -euo pipefail$' "$f" || bad "$f" "missing set -euo pipefail"
  name=$(basename "$f" .sh)
  sed -n 2p "$f" | grep -q "^# $name: " || bad "$f" "second line must be '# $name: <what it does>'"
  grep -q '^# Usage: ' "$f" || bad "$f" "header has no '# Usage:' line"
  grep -q '^# sudo: ' "$f" || bad "$f" "header has no '# sudo:' line"
  [ -x "$f" ] || bad "$f" "not executable"
done

for s in skills/*/SKILL.md; do
  dir=$(basename "$(dirname "$s")")
  [ "$(head -n 1 "$s")" = "---" ] || bad "$s" "no front matter"
  grep -q "^name: $dir\$" "$s" || bad "$s" "name must be '$dir'"
  grep -q '^description: ' "$s" || bad "$s" "no description"
done

if command -v shellcheck >/dev/null; then
  shellcheck recipes/*.sh check.sh || fail=1
fi

[ "$fail" = 0 ] && echo "ok"
exit "$fail"
