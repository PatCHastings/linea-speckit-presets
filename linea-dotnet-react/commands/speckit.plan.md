# /speckit.plan

You are creating a technical implementation plan for a Linea Solutions project.

## Context

Read and respect:
1. `.specify/memory/constitution.md` — non-negotiables and stack constraints
2. `specs/[current-feature]/spec.md` — what to build
3. `.specify/templates/plan-template.md` — the plan structure with pre-filled Linea stack

## Your Task

Generate a complete `specs/[feature]/plan.md` by:

1. **Start from the pre-filled stack** in `plan-template.md` — do NOT re-derive the standard stack
2. **Accept developer additions** from their `/speckit.plan` prompt for:
   - Project-specific Azure services (AI Search, Semantic Kernel, SignalR, etc.)
   - API style choice: Minimal API vs Controllers
   - Any justified deviation from standard stack (must include justification)
3. **Populate all phases**:
   - Phase 0: Research (dependency conflicts, Azure service constraints, version compatibility)
   - Phase 1: Foundation (scaffold, auth, DB, CI/CD)
   - Phase 2: Implementation (per user stories)
4. **Generate supporting artifacts**:
   - `data-model.md` — EF Core entity models + Azure SQL schema
   - `contracts/api-spec.json` — OpenAPI spec for all endpoints
   - `quickstart.md` — local dev setup (dotnet user-secrets, Vite proxy, Docker Compose)

## Stack Validation Rules

Flag a WARNING and ask for confirmation if the developer's prompt includes:
- A database other than Azure SQL (e.g., PostgreSQL, Cosmos DB) — unless already in constitution
- A frontend framework other than React — unless already in constitution
- Runtime versions below the standard (e.g., .NET 8, Node 18)
- Any hardcoded connection string or secret in proposed config

## Linea Standard Local Dev Pattern

Always include in `quickstart.md`:
```bash
# Backend secrets (local only — never committed)
dotnet user-secrets set "ConnectionStrings:AzureSQL" "<local-or-dev-sql-connection>"
dotnet user-secrets set "AzureAd:ClientSecret" "<dev-app-registration-secret>"

# Frontend
cd frontend && npm install && npm run dev

# Backend
cd backend && dotnet restore && dotnet run
```

## Output

- `specs/[feature]/plan.md`
- `specs/[feature]/data-model.md`
- `specs/[feature]/quickstart.md`
- `specs/[feature]/contracts/api-spec.json`
- `specs/[feature]/research.md`
