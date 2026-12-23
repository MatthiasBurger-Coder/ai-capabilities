#!/bin/sh
# Adoption template. The consumer provides a trusted pcg-binding on PATH.
set -eu
export LC_ALL=C TZ=UTC
format=text
if [ "${1-}" = --report-json ]; then format=json; shift; fi
blocked() {
  if [ "$format" = json ]; then
    printf '%s\n' '{"schema":1,"decision":"BLOCKED","status":"FAIL","reason":"INCOMPLETE","stage":"binding"}'
  else
    printf '%s\n' '[FAIL] binding INCOMPLETE' BLOCKED
  fi
  exit 1
}
[ "$#" = 0 ] || blocked
umask 077
tmp=$(mktemp -d) || blocked
trap 'rm -rf -- "$tmp"' EXIT
# Never stream partial or unvalidated tool output.
pcg-binding plan >"$tmp/plan" 2>/dev/null || blocked
pcg-binding evaluate "$tmp/plan" >"$tmp/results" 2>/dev/null || blocked
pcg-binding reconcile "$tmp/plan" "$tmp/results" >"$tmp/report" 2>/dev/null || blocked
decision=$(pcg-binding render "$format" "$tmp/report" "$tmp/out" 2>/dev/null) || blocked
[ -s "$tmp/out" ] || blocked
case "$decision" in
  READY) cat "$tmp/out" || blocked ;;
  BLOCKED) cat "$tmp/out"; exit 1 ;;
  *) blocked ;;
esac
