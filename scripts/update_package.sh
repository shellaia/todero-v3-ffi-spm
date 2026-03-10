#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "usage: $0 <version> <asset-url>" >&2
  exit 1
fi

VERSION="$1"
ASSET_URL="$2"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp "${TMPDIR:-/tmp}/v3ffi.XXXXXX.zip")"
trap 'rm -f "$TMP"' EXIT

curl -L "$ASSET_URL" -o "$TMP"
CHECKSUM="$(swift package --package-path "$ROOT" compute-checksum "$TMP")"

python3 - <<PY
from pathlib import Path
import re
root = Path(r"$ROOT")
path = root / "Package.swift"
text = path.read_text(encoding="utf-8")
text = re.sub(r'https://github\.com/shellaia/todero-protocol-native/releases/download/v[^/]+/v3_ffi\.xcframework\.zip', '$ASSET_URL', text)
text = re.sub(r'checksum: "[0-9a-f]{64}"', 'checksum: "$CHECKSUM"', text)
path.write_text(text, encoding='utf-8')
PY

echo "updated Package.swift for ${VERSION}"
