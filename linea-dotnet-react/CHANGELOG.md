# Changelog — linea-dotnet-react

## [1.0.0] - 2026-05-18

### Initial release
- Constitution template with Linea engineering standards (security, Azure conventions, code quality)
- Plan template pre-filled with React ^19, Vite, Tailwind, shadcn, ESLint ^9, Node ^22 frontend
- Plan template pre-filled with .NET 10, ASP.NET Core 10, EF Core 10, Azure SQL backend
- Plan template pre-filled with Azure Container Apps, Key Vault, Bicep, ADO Pipelines infra
- `/speckit.constitution` command override — guides constitution with Linea standards
- `/speckit.plan` command override — validates stack, injects local dev pattern, flags deviations
- Post-install scripts (bash + PowerShell) auto-install `azure-devops` extension
- Post-install registers Linea catalog in project scope
