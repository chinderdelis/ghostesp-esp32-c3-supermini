#!/usr/bin/env bash
# Clone GhostESP at the locked commit and apply the patches.
set -euo pipefail
cd "$(dirname "$0")/.."
commit=$(sed -n 's/^commit=//p' upstream.lock)
repo=$(sed -n 's/^repo=//p' upstream.lock)
if [ -e GhostESP-src ]; then
    echo "GhostESP-src already exists; remove it to start over." >&2
    exit 1
fi
git clone "https://github.com/$repo.git" GhostESP-src
git -C GhostESP-src checkout -q -b esp32c3-supermini "$commit"
./scripts/apply-patches.sh
