#!/usr/bin/env bash
set -euo pipefail
TARGET_DIR="${HOME}/.gemini/antigravity/plugin_data/agy-telemetry-monitor/themes/five-realms"
if [ -d "${TARGET_DIR}" ]; then
  rm -rf "${TARGET_DIR}"
  echo "已卸载主题包 [五境观测录]"
fi
