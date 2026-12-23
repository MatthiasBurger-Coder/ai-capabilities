#!/bin/sh
# Adoption template. Read one verified scope request on stdin.
set -eu
export LC_ALL=C
case "$#" in
  1) [ "$1" = full ] || exit 1
     exec pcg-binding directives full ;;
  3) [ "$1" = diff ] || exit 1
     base=$(git rev-parse --verify --end-of-options "$2^{commit}") || exit 1
     head=$(git rev-parse --verify --end-of-options "$3^{commit}") || exit 1
     [ "$base" = "$2" ] && [ "$head" = "$3" ] || exit 1
     exec pcg-binding directives diff "$base" "$head" ;;
  *) exit 1 ;;
esac
