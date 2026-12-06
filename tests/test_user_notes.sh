#!/usr/bin/env bash
# Tests for scripts/user-notes.sh
set -uo pipefail
cd "$(dirname "$0")/.."
S=./scripts/user-notes.sh
T=$(mktemp -d)
trap 'rm -rf "$T"' EXIT
pass=0; fail=0
ok() { if [ "$2" = "$3" ]; then pass=$((pass+1)); else fail=$((fail+1)); echo "FAIL: $1 (expected $3, got $2)"; fi; }

printf '# A\n\nbody one\n\n## My Notes\n\n<!-- USER-NOTES-START -->\nmy thought\n  indented line\n<!-- USER-NOTES-END -->\n' > "$T/old.md"
printf '# A\n\nbody REWRITTEN\n\n## My Notes\n\n<!-- USER-NOTES-START -->\nmy thought\n  indented line\n<!-- USER-NOTES-END -->\n' > "$T/same.md"
printf '# A\n\nbody\n\n<!-- USER-NOTES-START -->\nmy thought\n<!-- USER-NOTES-END -->\n' > "$T/lost-line.md"
printf '# A\n\nbody\n\n<!-- USER-NOTES-START -->\nmy thought\n  indented line \n<!-- USER-NOTES-END -->\n' > "$T/trailing-space.md"
printf '# A\n\nbody only\n' > "$T/none.md"
printf '# A\n<!-- USER-NOTES-START -->\nx\n' > "$T/unclosed.md"
printf '<!-- USER-NOTES-START -->\na\n<!-- USER-NOTES-END -->\n<!-- USER-NOTES-START -->\nb\n<!-- USER-NOTES-END -->\n' > "$T/double.md"

ok "extract returns block" "$($S extract "$T/old.md" | wc -l | tr -d ' ')" "4"
ok "extract keeps indentation" "$($S extract "$T/old.md" | sed -n 3p)" "  indented line"
ok "extract on page without block is empty" "$($S extract "$T/none.md" | wc -c | tr -d ' ')" "0"

$S verify "$T/old.md" "$T/same.md" 2>/dev/null; ok "verify: body rewritten, notes kept" "$?" "0"
$S verify "$T/old.md" "$T/lost-line.md" 2>/dev/null; ok "verify: line dropped" "$?" "1"
$S verify "$T/old.md" "$T/trailing-space.md" 2>/dev/null; ok "verify: whitespace change" "$?" "1"
$S verify "$T/old.md" "$T/none.md" 2>/dev/null; ok "verify: block removed" "$?" "1"
$S verify "$T/none.md" "$T/none.md" 2>/dev/null; ok "verify: no block on either side" "$?" "0"
$S extract "$T/unclosed.md" >/dev/null 2>&1; ok "extract: unclosed block rejected" "$?" "3"
$S extract "$T/double.md" >/dev/null 2>&1; ok "extract: duplicate block rejected" "$?" "3"
$S extract "$T/missing.md" >/dev/null 2>&1; ok "extract: missing file" "$?" "2"
$S 2>/dev/null; ok "no args" "$?" "2"

echo "user-notes: $pass passed, $fail failed"
[ "$fail" -eq 0 ]
