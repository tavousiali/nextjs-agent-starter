---
name: zustand-patterns
description: Guidelines for designing and implementing maintainable Zustand stores in Next.js applications. Use when creating, modifying, reviewing, or debugging shared client-side state.
---

# Zustand Patterns

## 1. Purpose

Use Zustand for shared client-side state that genuinely needs to be accessed by multiple components.

Do not use Zustand as a default solution for every state management problem.

## 2. Choosing the Right State Solution

Before creating a store, determine where the state belongs:

| State type | Preferred solution |
|---|---|
| Component-specific state | React useState |
| Complex local state transitions | useReducer |
| Shareable filters, pagination, tabs | URL search parameters |
| Server-rendered data | Server Components |
| Shared client-side UI state | Zustand |
| Remote client cache | TanStack Query only when justified |

Do not introduce a global store when local state is sufficient.

## 3. Store Design

- Keep stores focused on a single responsibility.
- Avoid creating one enormous global store.
- Separate unrelated domains into different stores.
- Use clear and predictable state names.
- Keep actions close to the state they modify.
- Avoid unnecessary derived state.
- Prefer selectors over subscribing to the entire store.

## 4. Next.js Compatibility

- Never access browser-only APIs during server rendering.
- Avoid module-level user-specific mutable state that could leak across server requests.
- Make persisted stores hydration-safe.
- Use client boundaries intentionally.
- Do not access Zustand stores directly from Server Components.
- Ensure initial server and client rendering remain consistent.

## 5. Persisted State

Persist data only when persistence is genuinely useful.

Appropriate examples:
- User interface preferences.
- Selected dashboard layout.
- Non-sensitive display settings.

Avoid persisting:
- Authentication tokens.
- Passwords.
- Sensitive personal information.
- Data that can be derived from the server.

Use versioning and migration when persisted state structures change.

## 6. Performance

- Use selectors to subscribe only to required state.
- Avoid unnecessary component re-renders.
- Use shallow comparison when appropriate.
- Avoid creating expensive derived values inside frequently executed selectors.
- Keep actions stable and predictable.

## 7. Data Fetching

Do not use Zustand as a replacement for server data fetching.

Prefer:
- Server Components for initial server data.
- Server Actions or Route Handlers for mutations and API operations.
- TanStack Query when client-side caching, polling, or invalidation is genuinely required.

Do not duplicate the same server data in multiple state systems without a clear reason.

## 8. Implementation Checklist

Before completing a Zustand-related task, verify:

- Is a global store actually necessary?
- Is the store focused and maintainable?
- Are selectors used appropriately?
- Is the implementation compatible with Next.js SSR and hydration?
- Is persisted data safe?
- Are server data and UI state kept separate?