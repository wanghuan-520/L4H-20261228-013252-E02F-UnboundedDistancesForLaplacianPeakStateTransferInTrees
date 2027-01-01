#!/bin/sh
set -eu
proofdir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
if [ "$#" -ne 1 ]; then
    echo "Usage: sh replay-lean.sh /path/to/topic/lean/environment" >&2
    exit 2
fi
cd "$1"
leanpath=$(lake env printenv LEAN_PATH)
build=$(mktemp -d)
trap 'rm -rf "$build"' 0
export LEAN_PATH="$build:$leanpath"
lean --version
for module in FluxProjection DepthTrace; do
    lean -j1 --root="$proofdir" --trust=0 -DwarningAsError=true \
        -o "$build/$module.olean" "$proofdir/$module.lean"
    leanchecker -v "$module"
done
