# Linea Solutions — Speckit Presets

Organization-wide speckit presets and extensions for Linea Solutions AI Workgroup projects.

## Available Presets

| Preset | Description |
|---|---|
| `linea-dotnet-react` | Standard .NET 10 + React 19 + Azure SQL stack |

## One-Time Machine Setup

```bash
# 1. Install specify CLI
uv tool install specify-cli --from git+https://github.com/github/spec-kit

# 2. Register the Linea catalog globally
# Add to ~/.specify/preset-catalogs.yml (create if it doesn't exist):
```

```yaml
catalogs:
  - name: "linea-presets"
    url: "https://raw.githubusercontent.com/linea-solutions/speckit-presets/main/catalog/catalog.json"
    priority: 5
    install_allowed: true
    description: "Linea Solutions approved speckit presets"
```

## New Project Bootstrap

```bash
# Single command — init + preset + ADO extension
specify init <project-name> \
  --ai windsurf \
  --preset linea-dotnet-react

cd <project-name>
```

Then open Windsurf and follow the SDD workflow:

```
/speckit.constitution   ← establish non-negotiables
/speckit.specify        ← describe WHAT to build (no stack details)
/speckit.clarify        ← surface gaps (recommended)
/speckit.checklist      ← validate spec completeness
/speckit.plan           ← stack pre-filled by preset, add project specifics
/speckit.tasks          ← generate task breakdown
/speckit.adosync        ← push work items to Azure DevOps
/speckit.analyze        ← consistency check before implementation
/speckit.implement      ← execute
```

## Updating a Preset

```bash
specify preset update linea-dotnet-react
```

## Contributing

1. Edit files under `linea-dotnet-react/`
2. Bump `version` in `preset.yml`
3. Update `catalog/catalog.json` with new version + checksum
4. PR to main → changes available to all devs on next `preset update`
