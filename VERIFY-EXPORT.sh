#!/usr/bin/env bash
# Re-verify this source export: every file must match MANIFEST.sha256.
# (MANIFEST.sha256 itself and this verifier are necessarily excluded from
# the manifest — they are the measurement tools, not the measured code.)
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
if [ ! -f MANIFEST.sha256 ]; then echo "FAIL: MANIFEST.sha256 missing"; exit 1; fi
if sha256sum -c MANIFEST.sha256 --quiet; then
  echo "OK: all $(grep -c '' MANIFEST.sha256) listed files match the manifest byte-for-byte."
else
  echo "FAIL: one or more files are missing or modified — see the mismatch above."
  exit 1
fi
