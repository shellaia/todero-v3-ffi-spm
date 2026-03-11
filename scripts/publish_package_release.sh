#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "usage: $0 <version|tag>" >&2
  echo "example: $0 v0.0.50" >&2
  exit 1
fi

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

INPUT="$1"
if [[ "$INPUT" == v* ]]; then
  TAG="$INPUT"
else
  TAG="v${INPUT}"
fi
VERSION="${TAG#v}"
ASSET_URL="https://github.com/shellaia/todero-protocol-native/releases/download/${TAG}/v3_ffi.xcframework.zip"

if [[ "$(git branch --show-current)" != "main" ]]; then
  echo "error: must run from main branch" >&2
  exit 1
fi

if ! git diff --quiet || ! git diff --cached --quiet; then
  echo "error: tracked changes must be committed before publishing" >&2
  git status --short >&2
  exit 1
fi

"$ROOT/scripts/update_package.sh" "$VERSION" "$ASSET_URL"

git add Package.swift
git commit -m "chore(release): update package for ${TAG}"
git push origin main
git tag "$TAG"
git push origin "$TAG"

echo "published ${TAG}"
