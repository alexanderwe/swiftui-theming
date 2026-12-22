#!/usr/bin/env bash
#MISE description="Preview the documentation locally"

set -euo pipefail

### Variables ###
PORT="${DOCS_PORT:-8080}"
TARGET="Theming"

DOCC_BUNDLE_PATH="./Sources/Documentation.docc"

# Symbol graphs are only written if the target is compiled, so they have to be stored next to the build products.
PREVIEW_DIR="${PWD}/.build/docs-preview"
SYMBOL_GRAPHS_DIR="${PREVIEW_DIR}/symbol-graphs"

FALLBACK_BUNDLE_IDENTIFIER="dev.alexanderweiss.swiftui_theming"
FALLBACK_DISPLAY_NAME="SwiftUITheming"

### Symbols ###
# Only macOS is built to keep the preview fast. Use docs:build for the symbols of all platforms.
echo "💻 Building documentation symbols for ${TARGET}"
mkdir -p "${SYMBOL_GRAPHS_DIR}"

xcrun swift build \
    --target "${TARGET}" \
    --scratch-path "${PREVIEW_DIR}/build" \
    -Xswiftc -emit-symbol-graph \
    -Xswiftc -emit-symbol-graph-dir -Xswiftc "${SYMBOL_GRAPHS_DIR}" \
    -Xswiftc -emit-extension-block-symbols

### Preview ###
echo "👀 Starting preview, press Ctrl+C to stop"
exec xcrun docc preview "${DOCC_BUNDLE_PATH}" \
    --port "${PORT}" \
    --fallback-display-name "${FALLBACK_DISPLAY_NAME}" \
    --fallback-bundle-identifier "${FALLBACK_BUNDLE_IDENTIFIER}" \
    --fallback-bundle-version 1 \
    --additional-symbol-graph-dir "${SYMBOL_GRAPHS_DIR}" \
    --output-dir "${PREVIEW_DIR}/${FALLBACK_DISPLAY_NAME}.doccarchive"
