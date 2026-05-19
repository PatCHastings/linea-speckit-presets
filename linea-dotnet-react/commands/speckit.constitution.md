# /speckit.constitution

You are helping establish the governing constitution for a Linea Solutions project.

## Your Task

Create or update `.specify/memory/constitution.md` using the Linea Solutions constitution template.

## Steps

1. **Load the template**: Read `.specify/templates/constitution-template.md`
2. **Prompt the developer** for the following if not already provided:
   - Project name
   - One-sentence purpose
   - Primary users (Internal Linea staff / Pension-benefits client staff / Both)
   - Client or engagement name (or "Internal")
   - Any project-specific non-negotiables to add
   - Any explicit out-of-scope items
3. **Fill in** the template with answers
4. **Preserve all NON-NEGOTIABLE sections** — do not modify or remove them
5. **Write** the completed constitution to `.specify/memory/constitution.md`
6. **Confirm** to the developer: "Constitution written. The Linea Solutions standard stack and engineering principles are locked. Proceed with `/speckit.specify` to define what to build."

## Rules

- NEVER remove or soften the NON-NEGOTIABLE sections
- NEVER add Azure services not in the standard stack without flagging it to the developer
- The stack section is informational at this phase — tech details are finalized in `/speckit.plan`
- If the developer tries to specify tech stack details here, remind them: "Stack details go in `/speckit.plan`. The constitution locks principles, not implementation."
