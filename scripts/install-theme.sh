#!/usr/bin/env bash
set -euo pipefail
SOURCE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET_DIR="${HOME}/.gemini/antigravity/plugin_data/agy-telemetry-monitor/themes/five-realms"
mkdir -p "${TARGET_DIR}/assets"
cp "${SOURCE_ROOT}/theme.json" "${SOURCE_ROOT}/index.html" "${SOURCE_ROOT}/styles.css" "${SOURCE_ROOT}/app.js" "${TARGET_DIR}/"
cp -R "${SOURCE_ROOT}/assets/"* "${TARGET_DIR}/assets/"
echo "已安装主题包 [五境观测录] 至: ${TARGET_DIR}"
