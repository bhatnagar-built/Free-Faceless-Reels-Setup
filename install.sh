#!/usr/bin/env bash
set -euo pipefail

DEST_ROOT="${HOME}/.gemini/config/skills"
mkdir -p "${DEST_ROOT}"

rm -rf "${DEST_ROOT}/reel-studio"
cp -R ".agents/skills/reel-studio" "${DEST_ROOT}/reel-studio"
chmod +x "${DEST_ROOT}/reel-studio/scripts/"*.py

echo "Installed reel-studio to ${DEST_ROOT}/reel-studio"
python3 "${DEST_ROOT}/reel-studio/scripts/bootstrap_env.py" --check --ensure-tts
