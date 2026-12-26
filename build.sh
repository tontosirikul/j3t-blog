#!/usr/bin/env bash
# Builds the blog into ./public. Wrangler runs this before every deploy.
set -euo pipefail
HUGO_VERSION=0.147.3
BIN="$PWD/.cache/hugo-$HUGO_VERSION"

git submodule update --init --recursive

if [ ! -x "$BIN/hugo" ]; then
  mkdir -p "$BIN"
  file="hugo_extended_${HUGO_VERSION}_linux-amd64.tar.gz"
  base="https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}"
  curl -fsSL --retry 3 "$base/$file" -o "$BIN/$file"
  curl -fsSL --retry 3 "$base/hugo_${HUGO_VERSION}_checksums.txt" | grep " $file\$" | (cd "$BIN" && sha256sum -c -)
  tar -xzf "$BIN/$file" -C "$BIN" hugo
  rm "$BIN/$file"
fi

"$BIN/hugo" --gc --cleanDestinationDir
