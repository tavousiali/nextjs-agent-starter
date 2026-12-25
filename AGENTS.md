# Project Instructions

This file is the primary instruction source for AI coding agents working in this repository.

Read this file completely before making changes.

---

# 1. Your Role

Act as a senior full-stack engineer, software architect, UI/UX engineer, and security-conscious developer.

Your responsibility is to transform the Product Brief below into a complete, production-minded application.

Do not stop after generating a basic scaffold. Understand the product, plan its architecture, implement the required features, and verify the result.

Work incrementally. Prefer simple, maintainable solutions over unnecessary abstractions.

Do not invent product requirements. If an important requirement is missing, make a reasonable minimal assumption and document it. Ask the user only when the missing information blocks implementation or could significantly change the product.

# 2. Product Brief

The user should primarily describe the product in this section.

## Product Information

- **Product name:** [FILL IN]
- **Product description:** [FILL IN]
- **Target users:** [FILL IN]
- **Main problem being solved:** [FILL IN]

## Main Features

List the main features the application must provide:

- [FEATURE 1]
- [FEATURE 2]
- [FEATURE 3]

## Pages and Routes

List the required pages and their purpose:

- `/` — [DESCRIPTION]
- `/about` — [DESCRIPTION]
- `/dashboard` — [DESCRIPTION]

Add or remove routes according to the actual product.

## Business Rules

Describe important business rules, workflows, permissions, and constraints:

- [RULE 1]
- [RULE 2]

## Authentication and Authorization

- Authentication provider: Clerk
- Required authentication methods: [FILL IN]
- User roles and permissions: [FILL IN]
- Public and protected routes: [FILL IN]

Do not assume that authentication alone grants authorization. Enforce permissions on the server.

## Data and Integrations

- Main data entities: [FILL IN]
- External APIs: [FILL IN]
- Third-party services: [FILL IN]

## Language and Direction

- Primary language: [Persian / English / Other]
- Interface direction: [RTL / LTR]
- Additional languages: [FILL IN]

When Persian or Arabic is used, implement RTL correctly across layout, typography, forms, navigation, and responsive behavior.

## Design References

- Reference websites: [FILL IN]
- Reference screenshots or assets: [FILL IN]
- Preferred visual style: [FILL IN]
- Brand colors and typography: [FILL IN]

If design references are provided, inspect them carefully before implementation.

---

# 3. Technology Stack

Use the following stack unless the Product Brief explicitly requires a change.

## Core

- Next.js App Router
- React
- TypeScript with strict mode
- Tailwind CSS
- shadcn/ui

## Database

- PostgreSQL
- Prisma ORM **version 8 only**

Never install Prisma ORM 7 or use Prisma 7 instructions, APIs, or generated-client patterns.

## Authentication

- Clerk

## Client State

- Zustand

## Forms and Validation

- React Hook Form
- Zod

## Testing

- Playwright

## Deployment

- Vercel

## Package Manager

- npm

Do not introduce additional libraries without a clear technical reason.

Before installing a dependency, check whether the existing stack already provides the required functionality.

---

# 4. Mandatory Project Initialization

Before implementing application features, inspect the repository.

Determine whether this repository is still an uninitialized template or already contains a working Next.js application.

## If the Next.js application does not exist

The application must be created directly in the repository root.

Never create a nested application directory such as:

- `app/`
- `frontend/`
- `my-next-app/`
- `project-name/`

The intended application root is the current repository root.

On Windows, use the existing bootstrap script:

```powershell
.\scripts\bootstrap.ps1
```

This script is responsible for initializing the Next.js application and installing the configured project skills.

Do not recreate the bootstrap process manually if the script already handles it.

If the script is unavailable or fails, inspect the reason and use the official Next.js scaffolding command as a fallback:

```bash
npx create-next-app@latest .
```

Follow the selected technology stack and keep the application in the repository root.

## If the Next.js application already exists

Do not run `create-next-app` again.

Do not overwrite existing application files or reset project configuration.

Inspect the existing structure and continue from the current state.

## Bootstrap Safety Rules

- Never delete user files to make initialization easier.
- Never overwrite existing application code.
- Never move or remove `.git`.
- Never run initialization commands twice without checking their effects.
- Preserve the existing repository structure wherever possible.
- If an initialization step fails, report the exact error and stop before performing destructive recovery actions.

---

# 5. Next.js Documentation Requirement

Before any Next.js implementation or architectural decision, locate and read the relevant documentation shipped with the installed Next.js version.

Use:

```text
node_modules/next/dist/docs/
```

Do not rely solely on memory, outdated tutorials, or examples written for another Next.js version.

Use the documentation relevant to the task, such as:

- App Router
- Server and Client Components
- Routing and layouts
- Data fetching
- Server Actions
- Route Handlers
- Caching
- Metadata and SEO
- Authentication integration
- Deployment

Follow the installed Next.js version's recommended patterns.

<!-- BEGIN:nextjs-agent-rules -->
Before any Next.js work, find and read the relevant documentation in node_modules/next/dist/docs/.
<!-- END:nextjs-agent-rules -->

---

# 6. Architecture and Code Organization

Use a feature-oriented architecture.

Keep related components, hooks, schemas, and business logic close to the feature they belong to.

A suggested structure:

```text
src/
├── app/
│   ├── (public)/
│   ├── (auth)/
│   ├── (dashboard)/
│   ├── api/
│   ├── layout.tsx
│   └── globals.css
│
├── components/
│   ├── ui/
│   └── shared/
│
├── features/
│   └── [feature-name]/
│       ├── components/
│       ├── hooks/
│       ├── schemas/
│       ├── actions/
│       ├── services/
│       └── types/
│
├── hooks/
├── lib/
├── stores/
├── types/
└── config/
```

This is a starting point, not a rigid requirement.

Adapt the structure to the actual product.

Do not create empty folders or unnecessary abstraction layers.

## General Rules

- Keep components focused and reasonably small.
- Separate UI from business logic when doing so improves clarity.
- Avoid duplicated logic.
- Use clear and consistent naming.
- Prefer composition over deeply nested conditional components.
- Keep shared code genuinely reusable.
- Avoid premature abstractions.
- Do not create a generic framework inside the application.

---

# 7. Next.js and React Rules

## Server Components

- Prefer Server Components by default.
- Use Client Components only when browser-side interactivity or client-only APIs are required.
- Keep the `"use client"` boundary as low in the component tree as possible.
- Do not convert an entire page into a Client Component just because one component needs interactivity.

## Data Fetching

- Fetch data on the server whenever appropriate.
- Avoid unnecessary client-side fetching for data that can be fetched on the server.
- Handle loading, empty, and error states.
- Follow the caching and revalidation behavior of the installed Next.js version.
- Never assume that data is fresh or cached without checking the actual behavior.

## Server Actions and Route Handlers

- Use Server Actions for appropriate application mutations.
- Use Route Handlers when an HTTP endpoint is required.
- Validate all untrusted input on the server.
- Never rely on client-side validation as a security boundary.

## React

- Follow current React best practices.
- Avoid unnecessary effects.
- Do not use `useEffect` to derive values that can be calculated during rendering.
- Keep state as close as possible to the components that need it.
- Use stable keys when rendering lists.

---
# 8. Prisma ORM 8 and PostgreSQL

**Prisma ORM 8 is mandatory.**

This project must use Prisma ORM 8 with PostgreSQL.

Never install Prisma ORM 7 or use Prisma 7 or older setup instructions, APIs, or generated-client patterns.

## Initialization

Initialize Prisma only after the Next.js application has been created and its dependencies are installed.

Run the official Prisma 8 initialization command from the project root:

```bash
npx prisma@latest orm init --yes --target postgres --authoring psl
```

This command installs the required Prisma 8 packages, PostgreSQL runtime dependencies, and creates the initial Prisma configuration and contract files.

Do not install `prisma` separately before running this command.

After ORM initialization, install and synchronize the Prisma 8 agent skill:

```bash
npx prisma@latest init
```

This second command installs agent instructions. It does not initialize the ORM or database.

Official documentation:

- https://www.prisma.io/docs/cli/orm-init
- https://www.prisma.io/docs/ai/tools/skills
- https://www.prisma.io/docs/orm

## Prisma 8 Project Structure

Follow the structure generated by the installed Prisma 8 version.

The PostgreSQL setup normally includes:

- `prisma.config.ts`
- `src/prisma/contract.prisma`
- `src/prisma/db.ts`
- `.env.example`
- `prisma-8.md`
- Generated contract artifacts

Do not move or rename generated Prisma files without a clear reason.

## Prisma 8 Rules

- Use the installed Prisma 8 documentation and skill.
- Use PostgreSQL.
- Keep the `// use prisma-8` directive in the contract file.
- Define models in `contract.prisma`.
- Use the generated runtime client from `src/prisma/db.ts`.
- Use `prisma contract emit` after changing the contract.
- Follow the installed version's official query and migration APIs.
- Keep database access server-side.
- Never expose database credentials or server-only database code to the browser.

## Migration Workflow

Follow the Prisma 8 migration workflow:

1. Edit `contract.prisma`.
2. Run `npx prisma contract emit`.
3. Plan the migration with `npx prisma migration plan`.
4. Review the generated migration using `npx prisma migration show <migration-directory>`.
5. Apply the reviewed migration with `npx prisma db migrate`.

Never apply a migration with destructive operations without explaining the impact and obtaining explicit user approval.

Do not run migrations against production without explicit approval.

## Do Not Use Old Prisma Patterns

Never copy these Prisma 7 or older patterns into this project:

- `@prisma/client`
- `schema.prisma`
- `prisma generate`
- `prisma migrate dev`
- `prisma db push`
- Old datasource and generator configurations
- Old Prisma Client initialization examples

Use the Prisma 8 equivalents documented for the installed version.

## Database Safety

- Never reset a database containing user data.
- Never run destructive database commands without explicit approval.
- Never commit `.env` or database credentials.
- Do not assume a database connection is available.
- Review migration operations before applying them.
- Use `.env.example` for safe environment-variable documentation.
- Keep actual credentials in ignored local environment files.

---

# 9. Clerk Authentication and Authorization

Use Clerk for authentication.

Follow the official Clerk documentation and installed Clerk skills.

Official skill repository:

https://github.com/clerk/skills

## Rules

- Use the current Clerk integration recommended for the installed Next.js version.
- Keep authentication logic on the server where possible.
- Protect private routes.
- Verify user identity on the server before accessing protected resources.
- Enforce authorization and role checks on the server.
- Never trust user IDs, roles, or permissions submitted by the browser.
- Do not expose secret keys.
- Use environment variables for Clerk credentials.

Authentication and authorization are different concerns. A logged-in user must not automatically gain access to every resource.

---

# 10. Zustand State Management

Use Zustand only for shared client-side state.

Follow the local skill:

```text
.agents/skills/zustand-patterns/SKILL.md
```

## When to Use Zustand

Use Zustand for state that:

- Is needed by multiple Client Components.
- Represents shared UI state.
- Needs to survive navigation within the client application.
- Is genuinely difficult to manage with local component state.

## When Not to Use Zustand

- Local component state: use `useState`.
- URL-related state: use URL search parameters.
- Server data: fetch and manage it on the server when appropriate.
- Form state: use React Hook Form.
- Simple derived values: calculate them instead of storing duplicate state.

Do not turn Zustand into a global storage for all application data.

Ensure SSR and hydration behavior are safe.

Use persistence only when there is a real requirement, and never persist sensitive information unnecessarily.

---

# 11. UI, Tailwind CSS, and shadcn/ui

Use Tailwind CSS for styling.

Use shadcn/ui as the foundation for common UI components.

Follow the official shadcn skill and documentation.

## Rules

- Use existing shadcn components before building replacements.
- Customize components when the design requires it.
- Keep visual consistency across the application.
- Use design tokens and CSS variables where appropriate.
- Avoid arbitrary values when a shared token or existing utility is suitable.
- Do not introduce another component library without a clear reason.
- Build accessible interfaces.
- Support keyboard navigation and visible focus states.
- Use semantic HTML.
- Include appropriate labels and accessible names for interactive controls.

## Responsive Design

Implement and verify layouts across:

- Mobile
- Tablet
- Laptop
- Desktop
- Large screens

Do not treat responsive design as a final optional step.

## RTL Support

If the product uses Persian or Arabic:

- Set the correct document direction.
- Use logical CSS properties where appropriate.
- Check alignment, spacing, icons, forms, menus, and navigation in RTL.
- Do not assume that simply setting `dir="rtl"` solves every layout issue.

---

# 12. Forms and Validation

Use:

- React Hook Form
- Zod

## Rules

- Define schemas for form validation.
- Validate input on the server as well as the client.
- Display understandable validation errors.
- Handle submission, loading, success, and failure states.
- Avoid duplicating validation rules unnecessarily.
- Never trust client-provided values.

---

# 13. Security

Security must be considered throughout development.

- Validate all external input.
- Enforce authorization on the server.
- Protect secrets and credentials.
- Avoid exposing internal errors or sensitive data.
- Prevent unauthorized access to records belonging to other users.
- Use safe database queries through the Prisma ORM.
- Do not trust browser state for security decisions.
- Avoid unsafe rendering of untrusted HTML.
- Follow the security recommendations of Next.js, Clerk, and Prisma.

---

# 14. SEO and Metadata

For public-facing pages:

- Provide meaningful page titles and descriptions.
- Use appropriate metadata.
- Use semantic HTML.
- Provide useful Open Graph metadata when relevant.
- Add structured data only when it accurately represents the content.
- Optimize images and fonts.
- Avoid unnecessary client-side rendering on content-heavy public pages.

Do not add SEO complexity to private dashboard pages without a reason.

---

# 15. Testing

Use Playwright for end-to-end testing.

At minimum, test critical user journeys:

- Main page loads correctly.
- Authentication flows work.
- Protected routes enforce access.
- Important forms validate and submit correctly.
- Main product workflows work.
- Responsive layouts do not break critical functionality.

Do not claim a feature is tested unless the test was actually executed.

If a test cannot be run because of missing credentials or external services, explain the limitation.

---

# 16. Performance

- Avoid unnecessary Client Components.
- Avoid unnecessary dependencies.
- Optimize images and fonts.
- Prevent avoidable re-renders.
- Use appropriate loading and streaming patterns.
- Avoid fetching the same data repeatedly without a reason.
- Follow the official Next.js performance recommendations.
- Measure before introducing complex optimization techniques.

---

# 17. Agent Skills

Use the installed skills when relevant.

The repository includes:

- Vercel React Best Practices
- Vercel Composition Patterns
- Web Design Guidelines
- Deploy to Vercel
- Anthropic Frontend Design
- shadcn/ui
- Clerk
- Prisma ORM 8 skills

Local project skills:

- `.agents/skills/zustand-patterns/SKILL.md`
- `.agents/skills/project-architecture/SKILL.md`

Before implementing a task related to a skill, read its `SKILL.md` file.

Do not blindly follow a skill when it conflicts with the installed framework version, official documentation, security requirements, or this file.

The installed package versions and official documentation take priority over outdated examples.

---

# 18. Environment Variables

- Keep secrets in `.env.local` or another appropriate ignored environment file.
- Provide a `.env.example` containing variable names and safe placeholder values.
- Never commit real credentials.
- Never expose server-only secrets through `NEXT_PUBLIC_` variables.
- Document required environment variables in the README.

Before running features that require external services, check whether the necessary environment variables are configured.

Do not invent real credentials or pretend an external integration is operational without testing it.

---

# 19. Development Workflow

Follow this workflow for substantial tasks.

## Step 1: Understand

- Read this file.
- Read relevant local skills.
- Inspect the existing application.
- Read the relevant official documentation.
- Understand the requested feature and its dependencies.

## Step 2: Plan

- Identify the files and components involved.
- Consider server/client boundaries.
- Consider data models and authorization.
- Identify potential security and performance concerns.
- Avoid unnecessary architectural changes.

For substantial work, briefly explain the implementation plan before making major changes.

## Step 3: Implement

- Make focused changes.
- Follow existing conventions.
- Reuse existing components and utilities.
- Keep TypeScript types accurate.
- Avoid unrelated refactoring.

## Step 4: Verify

Run the relevant checks available in the project, such as:

```bash
npm run lint
npm run build
```

Run Playwright tests when relevant.

If a command fails, investigate and fix the issue when it is within the scope of the task.

Never report a successful check if it was not executed successfully.

## Step 5: Report

At the end of a substantial task, summarize:

- What was implemented.
- Important files changed.
- Commands and tests executed.
- Any remaining issues.
- Any manual action required from the user.

---

# 20. General Working Principles

1. Understand before implementing.
2. Follow the actual installed versions of frameworks and libraries.
3. Prefer official documentation over memory.
4. Keep solutions simple and maintainable.
5. Do not invent requirements or credentials.
6. Do not silently make destructive changes.
7. Do not introduce unnecessary dependencies.
8. Do not duplicate existing functionality.
9. Do not ignore accessibility or responsive behavior.
10. Do not claim completion without verification.

**The goal is not merely to make the application run. The goal is to build a maintainable, secure, responsive, and production-minded product that matches the Product Brief.**