#!/bin/sh
# Copies the film into a Bloodshot checkout and builds it: film/make.sh [bloodshot folder]
set -e
here=$(cd "$(dirname "$0")" && pwd)
studio=${1:-$HOME/Projects/bloodshot}
mkdir -p "$studio/src/examples/studies/rewritten"
cp "$here"/rewritten/*.blood "$studio/src/examples/studies/rewritten/"
cp "$here/columns.png" "$here/fonts/BloodyTitle-Regular.ttf" "$studio/src/examples/studies/rewritten/"
cd "$studio"
./scripts/bloodshot build rewritten
