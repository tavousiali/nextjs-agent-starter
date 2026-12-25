---
name: project-architecture
description: Project architecture guidelines for full-stack Next.js applications using TypeScript, PostgreSQL, Prisma, Clerk, Zustand, and Tailwind CSS. Use when designing application structure, implementing features, or making architectural decisions.
---

# Project Architecture

## 1. General Principles

- Prefer simple, maintainable architecture.
- Do not over-engineer.
- Do not introduce abstractions without a practical need.
- Keep responsibilities clear.
- Follow existing project conventions.
- Organize code around business domains when the application complexity justifies it.

## 2. Application Structure

Use the Next.js App Router.

A reasonable starting structure is:

```text
src/
├── app/
│   ├── (public)/
│   ├── (auth)/
│   ├── (dashboard)/
│   ├── api/
│   ├── layout.tsx
│   └── page.tsx
├── components/
│   ├── ui/
│   └── shared/
├── features/
├── lib/
├── hooks/
├── stores/
└── types/
```

This is a starting point, not a mandatory structure for every project.

Do not create empty folders or unnecessary layers.

## 3. Feature Organization

When a feature becomes sufficiently complex, organize its implementation around that feature.

A feature may contain:

- Components
- Hooks
- Schemas
- Types
- Actions
- Utilities

Avoid spreading tightly related functionality across unrelated directories.

## 4. Server and Client Boundaries

- Prefer Server Components.
- Use Client Components only where needed.
- Keep database access on the server.
- Keep secrets out of client bundles.
- Avoid passing unnecessarily large objects between server and client.
- Use serializable props across server/client boundaries.

## 5. API and Business Logic

- Keep business rules separate from presentation.
- Validate external input.
- Enforce authorization on the server.
- Use Route Handlers for appropriate HTTP integrations.
- Use Server Actions for suitable application mutations.
- Return predictable error structures.
- Avoid unnecessary API layers that only wrap another internal function.

## 6. Database Design

- Model entities based on actual business requirements.
- Use appropriate indexes and constraints.
- Avoid unnecessary relations and redundant fields.
- Use transactions for operations that must be atomic.
- Use migrations for schema changes.
- Avoid destructive database changes without explicit approval.

## 7. Authentication and Authorization

- Use Clerk as the identity provider.
- Keep authentication and authorization checks on the server.
- Verify access to individual resources, not just routes.
- Never trust user IDs or permissions supplied by the browser.
- Keep authorization logic reusable where appropriate.

## 8. UI Architecture

- Use shadcn/ui primitives where appropriate.
- Compose reusable components rather than creating oversized components.
- Keep domain-specific components close to their feature.
- Ensure accessibility and responsive behavior.
- Support RTL when required.
- Avoid unnecessary client-side rendering.

## 9. Dependency Management

Before adding a dependency:

1. Check whether the project already has a suitable solution.
2. Consider whether native platform functionality is sufficient.
3. Check compatibility with the installed Next.js and React versions.
4. Add only dependencies that provide meaningful value.

## 10. Architectural Decisions

For significant decisions:

- Explain the problem.
- Describe the proposed solution.
- Mention important trade-offs.
- Avoid changing established architecture without a clear reason.
- Keep decisions proportional to the project's size and complexity.

## 11. Definition of Done

A feature is not complete merely because its UI exists.

Verify the relevant parts:

- UI implementation.
- Business logic.
- Input validation.
- Authentication and authorization.
- Database operations.
- Loading and error states.
- Responsive behavior.
- Tests and type checks.