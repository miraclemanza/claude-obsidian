#!/usr/bin/env bash
# Protected user-notes block helper for wiki pages.
#
#   user-notes.sh extract <page>        print the block (markers included)
#   user-notes.sh verify  <old> <new>   exit 0 if the block is identical in both
#
# The block is everything from the USER-NOTES-START marker line through the
# USER-NOTES-END marker line. A page with no block extracts as empty.
set -euo pipefail

START='<!-- USER-NOTES-START -->'
END='<!-- USER-NOTES-END -->'

usage() {
  echo "usage: $0 extract <page> | verify <old> <new>" >&2
  exit 2
}

extract() {
  local file="$1"
  [ -f "$file" ] || { echo "not a file: $file" >&2; exit 2; }
  local starts ends
  starts=$(grep -cFx -- "$START" "$file" || true)
  ends=$(grep -cFx -- "$END" "$file" || true)
  if [ "$starts" -eq 0 ] && [ "$ends" -eq 0 ]; then
    return 0
  fi
  if [ "$starts" -ne 1 ] || [ "$ends" -ne 1 ]; then
    echo "malformed user-notes markers in $file (start=$starts end=$ends)" >&2
    exit 3
  fi
  awk -v s="$START" -v e="$END" '
    $0 == s { on = 1 }
    on { print }
    $0 == e { if (!on) exit 3; on = 0 }
  ' "$file"
}

[ $# -ge 1 ] || usage
case "$1" in
  extract)
    [ $# -eq 2 ] || usage
    extract "$2"
    ;;
  verify)
    [ $# -eq 3 ] || usage
    old=$(extract "$2"; echo x)
    new=$(extract "$3"; echo x)
    if [ "$old" = "$new" ]; then
      exit 0
    fi
    echo "user-notes block changed between $2 and $3" >&2
    exit 1
    ;;
  *) usage ;;
esac
