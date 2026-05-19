#!/usr/bin/env bash
# Usage: ./scripts/package-preset.sh linea-dotnet-react
# Packages a preset into a .zip for GitHub release and prints its SHA256

set -e

PRESET_NAME="${1:-linea-dotnet-react}"
PRESET_DIR="$(dirname "$0")/../$PRESET_NAME"
OUTPUT_DIR="$(dirname "$0")/../dist"
ZIP_NAME="${PRESET_NAME}.zip"

if [ ! -d "$PRESET_DIR" ]; then
  echo "Error: preset directory not found: $PRESET_DIR"
  exit 1
fi

mkdir -p "$OUTPUT_DIR"

echo "Packaging $PRESET_NAME..."
cd "$(dirname "$0")/.."
zip -r "$OUTPUT_DIR/$ZIP_NAME" "$PRESET_NAME/" \
  --exclude "*.DS_Store" \
  --exclude "*/__pycache__/*"

CHECKSUM=$(sha256sum "$OUTPUT_DIR/$ZIP_NAME" | awk '{print $1}')

echo ""
echo "✓ Created: dist/$ZIP_NAME"
echo "✓ SHA256:  $CHECKSUM"
echo ""
echo "Next steps:"
echo "  1. Upload dist/$ZIP_NAME to GitHub Release: $PRESET_NAME-v<version>"
echo "  2. Update catalog/catalog.json:"
echo "     \"url\": \"https://github.com/linea-solutions/speckit-presets/releases/download/${PRESET_NAME}-v<version>/${ZIP_NAME}\","
echo "     \"checksum\": \"$CHECKSUM\""
