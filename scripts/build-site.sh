#!/bin/sh
# The build Brimble runs for vanta-mobile.xyz, from the repo root.
#
# `/` is `index.html` from this repository: the marketing page, served as it is.
# `/app/` is the wallet, which is built in maxxexee/vanta-mobile and published
# there as the `web-build` release asset. Downloading that asset is the whole
# wiring: this repository never rebuilds the app, so there is no second
# toolchain and no copy of the app that can go stale on its own.
set -eu

cd "$(dirname "$0")/.."

APP_TARBALL_URL=${APP_TARBALL_URL:-https://github.com/maxxexee/vanta-mobile/releases/download/web-build/vanta-web-dist.tgz}

rm -rf dist
mkdir -p dist/app

cp index.html dist/index.html
curl -fsSL "$APP_TARBALL_URL" | tar -xz -C dist/app

test -f dist/index.html || { echo "no landing page in dist/" >&2; exit 1; }
test -f dist/app/index.html || { echo "no wallet in dist/app/" >&2; exit 1; }
echo "built the landing page and the wallet into dist/app"
