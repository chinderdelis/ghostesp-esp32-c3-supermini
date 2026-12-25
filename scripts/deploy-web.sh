#!/usr/bin/env bash
# Publish the web flasher on Cloudflare Pages with the images built in dist/.
# Needs wrangler, already logged in to the Cloudflare account.
set -euo pipefail
cd "$(dirname "$0")/.."
cp dist/supermini-oled-FULL.bin dist/supermini-plain-FULL.bin web/firmware/
wrangler pages deploy web --project-name ghostesp-c3-supermini --branch main --commit-dirty=true
