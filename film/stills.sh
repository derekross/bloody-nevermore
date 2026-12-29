#!/bin/sh
# Builds the film and tiles stills into one picture: film/stills.sh out.png 1s,2.5s,4s [width]
set -e
here=$(cd "$(dirname "$0")" && pwd)
"$here/make.sh" > "${TMPDIR:-/tmp}/film-build.log" 2>&1 || { tail -60 "${TMPDIR:-/tmp}/film-build.log"; exit 1; }
t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
cd "${STUDIO:-$HOME/Projects/bloodshot}"
./target/rewritten --stills "$t" --at "$2" 2>&1 | grep -vE "trace:|compute:|stills:" || true
set -- "$1" "$2" "${3:-960}" $(ls -v "$t"/*.png)
out=$1 w=$3; shift 3
[ $# -gt 0 ] && [ -f "$1" ] || { echo "no stills" >&2; exit 1; }
n=$#; i=0; for f in "$@"; do ln -s "$f" "$t/s$(printf %03d $i).png"; i=$((i+1)); done
cols=2; [ "$n" -eq 1 ] && cols=1
ffmpeg -v error -y -i "$t/s%03d.png" -vf "scale=$w:-1,tile=${cols}x$(((n+cols-1)/cols))" -frames:v 1 "$out"
