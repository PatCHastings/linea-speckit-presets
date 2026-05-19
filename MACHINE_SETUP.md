# New Developer Machine Setup — Linea Solutions Speckit

One-time setup. Takes ~5 minutes.

## Prerequisites

- Python 3.11+ (`python --version`)
- `uv` package manager — https://docs.astral.sh/uv/getting-started/installation/
- Windsurf IDE (or VS Code with Copilot)
- Git configured with ADO access

## Step 1: Install specify CLI

```bash
uv tool install specify-cli --from git+https://github.com/github/spec-kit
```

Verify:
```bash
specify --version
```

## Step 2: Register Linea Global Catalog

Create or edit `~/.specify/preset-catalogs.yml`:

```yaml
catalogs:
  - name: "linea-presets"
    url: "https://raw.githubusercontent.com/linea-solutions/speckit-presets/main/catalog/catalog.json"
    priority: 5
    install_allowed: true
    description: "Linea Solutions approved speckit presets"
```

Verify:
```bash
specify preset search linea
# Should show: linea-dotnet-react
```

## Step 3: Configure ADO Credentials (once)

When you run `/speckit.adosync` for the first time on any project, it will prompt for:

- **Organization**: your ADO org name (e.g., `lineasolutions`)
- **Project**: ADO project name (e.g., `AI-Workgroup`)
- **Area Path**: work item area path (e.g., `AI-Workgroup\Applications`)
- **PAT**: Azure DevOps Personal Access Token with Work Items (Read & Write) scope

Config is saved to `~/.speckit/ado-config.json` and reused automatically.

> Generate a PAT: ADO → User Settings → Personal Access Tokens → New Token
> Scope needed: **Work Items** → Read & Write

## Done

You're ready to bootstrap new projects. See `README.md` for the per-project command.
