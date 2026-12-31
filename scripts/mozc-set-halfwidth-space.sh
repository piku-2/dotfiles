#!/usr/bin/env bash
# ============================================================================
# Regenerate Mozc config1.db with half-width space forced
# ============================================================================
# Purpose:
#   Sets mozc.config.Config.space_character_form = FUNDAMENTAL_HALF_WIDTH
#   (field 47 = enum value 2) in ~/.config/mozc/config1.db so Japanese input
#   always inserts ASCII half-width spaces instead of full-width spaces.
#
# Dependencies:
#   - protoc (protobuf compiler)
#   - fcitx5-mozc
#
# Usage:
#   ./scripts/mozc-set-halfwidth-space.sh
# ============================================================================

set -euo pipefail

MOZC_DIR="${HOME}/.config/mozc"
TARGET_DB="${MOZC_DIR}/config1.db"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

cat <<'EOF' > "${TMP_DIR}/mozc_config.proto"
syntax = "proto2";
package mozc.config;

message Config {
  enum FundamentalCharacterForm {
    FUNDAMENTAL_INPUT_MODE = 0;
    FUNDAMENTAL_FULL_WIDTH = 1;
    FUNDAMENTAL_HALF_WIDTH = 2;
  }
  optional FundamentalCharacterForm space_character_form = 47 [default = FUNDAMENTAL_INPUT_MODE];
}
EOF

mkdir -p "${MOZC_DIR}"
if [[ -f "${TARGET_DB}" && ! -L "${TARGET_DB}" ]]; then
  cp -a "${TARGET_DB}" "${TARGET_DB}.bak.$(date +%s)"
fi

echo 'space_character_form: FUNDAMENTAL_HALF_WIDTH' \
  | protoc -I "${TMP_DIR}" --encode=mozc.config.Config "${TMP_DIR}/mozc_config.proto" \
  > "${TARGET_DB}"
chmod 600 "${TARGET_DB}"

echo "Encoded ${TARGET_DB}:"
protoc -I "${TMP_DIR}" --decode=mozc.config.Config "${TMP_DIR}/mozc_config.proto" < "${TARGET_DB}"

pkill -x mozc_server 2>/dev/null || true
fcitx5 --replace --disable notificationitem -d
echo "Restarted fcitx5 and mozc_server."
