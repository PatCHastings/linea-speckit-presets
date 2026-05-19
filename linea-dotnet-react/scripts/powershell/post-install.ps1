# linea-dotnet-react preset post-install script (PowerShell)
# Runs automatically after: specify preset add linea-dotnet-react
# or: specify init --preset linea-dotnet-react

$ErrorActionPreference = "Continue"

Write-Host ""
Write-Host "Linea Solutions — linea-dotnet-react preset" -ForegroundColor White -BackgroundColor DarkBlue
Write-Host "================================================"

# Install the Azure DevOps extension
Write-Host "Installing Azure DevOps sync extension..." -ForegroundColor Yellow

$env:SPECKIT_CATALOG_URL = "https://raw.githubusercontent.com/github/spec-kit/main/extensions/catalog.community.json"

try {
    specify extension add azure-devops
    Write-Host "✓ azure-devops extension installed" -ForegroundColor Green
} catch {
    Write-Host "⚠ Could not auto-install azure-devops extension." -ForegroundColor Yellow
    Write-Host "  Run manually:"
    Write-Host '  $env:SPECKIT_CATALOG_URL="https://raw.githubusercontent.com/github/spec-kit/main/extensions/catalog.community.json"'
    Write-Host "  specify extension add azure-devops"
}

# Register Linea preset catalog in project scope
$CatalogFile = ".specify/preset-catalogs.yml"
$LineaCatalogUrl = "https://raw.githubusercontent.com/linea-solutions/speckit-presets/main/catalog/catalog.json"

if ((Test-Path $CatalogFile) -and (Select-String -Path $CatalogFile -Pattern "linea-presets" -Quiet)) {
    Write-Host "✓ Linea catalog already registered" -ForegroundColor Green
} else {
    Write-Host "Registering Linea preset catalog in project scope..." -ForegroundColor Yellow
    New-Item -ItemType Directory -Force -Path ".specify" | Out-Null
    @"

# Linea Solutions presets (added by linea-dotnet-react post-install)
catalogs:
  - name: "linea-presets"
    url: "$LineaCatalogUrl"
    priority: 5
    install_allowed: true
    description: "Linea Solutions approved speckit presets"
"@ | Add-Content -Path $CatalogFile
    Write-Host "✓ Linea catalog registered" -ForegroundColor Green
}

Write-Host ""
Write-Host "Setup complete. Next steps:" -ForegroundColor White
Write-Host "  1. Open project in Windsurf (or your AI agent)"
Write-Host "  2. Run: /speckit.constitution"
Write-Host "  3. Follow the SDD workflow — see README.md for full sequence"
Write-Host ""
