#!/usr/bin/env bash
# linea-dotnet-react preset post-install script
# Runs automatically after: specify preset add linea-dotnet-react
# or: specify init --preset linea-dotnet-react

set -e

BOLD='\033[1m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RESET='\033[0m'

echo ""
echo -e "${BOLD}Linea Solutions — linea-dotnet-react preset${RESET}"
echo "================================================"

# Install the Azure DevOps extension
echo -e "${YELLOW}Installing Azure DevOps sync extension...${RESET}"

if specify extension add azure-devops 2>/dev/null; then
  echo -e "${GREEN}✓ azure-devops extension installed${RESET}"
else
  echo -e "${YELLOW}⚠ Could not auto-install azure-devops extension."
  echo "  Run manually: specify extension add azure-devops"
  echo "  Catalog: export SPECKIT_CATALOG_URL=https://raw.githubusercontent.com/github/spec-kit/main/extensions/catalog.community.json${RESET}"
fi

# Register Linea preset catalog in project scope if not already present
CATALOG_FILE=".specify/preset-catalogs.yml"
LINEA_CATALOG_URL="https://raw.githubusercontent.com/linea-solutions/speckit-presets/main/catalog/catalog.json"

if [ -f "$CATALOG_FILE" ] && grep -q "linea-presets" "$CATALOG_FILE"; then
  echo -e "${GREEN}✓ Linea catalog already registered${RESET}"
else
  echo -e "${YELLOW}Registering Linea preset catalog in project scope...${RESET}"
  mkdir -p .specify
  cat >> "$CATALOG_FILE" <<EOF

# Linea Solutions presets (added by linea-dotnet-react post-install)
catalogs:
  - name: "linea-presets"
    url: "${LINEA_CATALOG_URL}"
    priority: 5
    install_allowed: true
    description: "Linea Solutions approved speckit presets"
EOF
  echo -e "${GREEN}✓ Linea catalog registered${RESET}"
fi

echo ""
echo -e "${BOLD}Setup complete. Next steps:${RESET}"
echo "  1. Open project in Windsurf (or your AI agent)"
echo "  2. Run: /speckit.constitution"
echo "  3. Follow the SDD workflow — see README.md for full sequence"
echo ""
