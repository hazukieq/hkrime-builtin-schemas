#!/usr/bin/env bash
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ANDROID_ASSETS="${1:-/home/hazukie/Projects/common/trime-workspace/hkrime/app/src/main/assets/hkrime}"
"${ROOT_DIR}/script/audit-and-pack.sh" /tmp/hkrime-builtin-schemas-check.tar.xz
rm -f /tmp/hkrime-builtin-schemas-check.tar.xz /tmp/hkrime-builtin-schemas-check.tar.xz.sha256
for sub in schemas dicts conv assoc; do
  rm -rf "${ANDROID_ASSETS:?}/${sub}"
  cp -a "${ROOT_DIR}/${sub}" "${ANDROID_ASSETS}/${sub}"
done
cp -a "${ROOT_DIR}/scoring_profile.toml" "${ANDROID_ASSETS}/scoring_profile.toml"
echo "Synced audited hkrime-builtin-schemas -> ${ANDROID_ASSETS}"
