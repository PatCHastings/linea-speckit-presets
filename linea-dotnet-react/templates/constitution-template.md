# Project Constitution

## Project Identity
- **Name**: [PROJECT_NAME]
- **Purpose**: [One sentence: what problem does this solve?]
- **Primary Users**: [Internal Linea staff | Pension/benefits client staff | Both]
- **Client/Engagement**: [Client name or "Internal"]

---

## Linea Solutions Engineering Standards (NON-NEGOTIABLE)

### Security & Secrets
- All secrets and connection strings MUST be stored in Azure Key Vault
- No hardcoded credentials, connection strings, or API keys anywhere in source
- All protected API endpoints require MSAL / Entra ID authentication
- Managed Identity used for Azure resource access wherever supported

### Code Quality
- No TODO or FIXME comments in committed code — create ADO tasks instead
- All public API endpoints documented via Swagger / OpenAPI
- EF Core — no raw SQL unless documented with ADO task reference
- TypeScript strict mode enabled — no `any` types without justification comment

### Azure Conventions
- All Azure resources tagged: `Environment`, `Project`, `Owner`, `CostCenter`
- Docker Linux containers only
- Container Apps for hosting — no App Service unless explicitly justified
- Bicep IaC under `.infrastructure/` — no manual portal resource creation

### Data & Compliance
- No PII in application logs
- Azure SQL — all schema changes via EF Core migrations committed to repo
- Pension/insurance client data follows applicable regulatory requirements

---

## Technology Stack (NON-NEGOTIABLE)

### Frontend
- React ^19 (Vite)
- TypeScript (strict)
- Tailwind CSS
- shadcn/ui component library
- ESLint ^9
- Node ^22

### Backend
- .NET 10 / ASP.NET Core 10
- C#
- Entity Framework Core 10
- Azure SQL Database

### Infrastructure
- Azure Container Apps
- Azure Key Vault
- Azure SQL
- Bicep under `.infrastructure/`
- Azure DevOps Pipelines for CI/CD

---

## Project-Specific Principles
<!-- Add project-specific non-negotiables below. Examples: -->
<!-- - This project must support offline-capable PWA behavior -->
<!-- - All AI responses must include citation metadata for compliance -->
<!-- - Multi-tenant architecture required from day one -->

[ADD PROJECT-SPECIFIC PRINCIPLES HERE]

---

## Out of Scope
<!-- Explicitly document what this project will NOT do -->

[LIST EXPLICIT OUT-OF-SCOPE ITEMS]
