# Next.js Full-Stack Agent Starter

A reusable starter template for building full-stack applications with Next.js and AI coding agents.

The repository contains project instructions, reusable agent skills, and an automated bootstrap script.

## Technology Stack

| Area | Technology |
|---|---|
| Framework | Next.js App Router |
| Language | TypeScript |
| Styling | Tailwind CSS |
| UI Components | shadcn/ui |
| Database | PostgreSQL |
| ORM | Prisma |
| Authentication | Clerk |
| Client State | Zustand |
| Forms | React Hook Form + Zod |
| Deployment | Vercel |
| Testing | Playwright |

## Repository Structure

```text
.
├── AGENTS.md
├── README.template.md
├── skills-manifest.json
├── scripts/
│   └── bootstrap.ps1
└── .agents/
    └── skills/
        ├── zustand-patterns/
        │   └── SKILL.md
        └── project-architecture/
            └── SKILL.md
```

After initialization, the Next.js application will also be generated in this repository root.

## Getting Started

### 1. Create a repository from this template

Use GitHub's **Use this template** option to create an independent repository.

Clone the newly created repository to your local machine.

### 2. Define your product

Open `AGENTS.md` and complete the Product Brief section.

Describe:

- What the product does.
- Who will use it.
- Main features and modules.
- Required pages and routes.
- Business rules.
- External APIs and integrations.
- Design references.
- Language and RTL/LTR requirements.

The AI coding agent should use this brief as the primary source of truth.

### 3. Initialize the application

Open the repository in VS Code.

Use an AI coding agent such as OpenCode, Claude Code, or Codex.

Ask the agent to read `AGENTS.md`, inspect the repository, and execute `scripts/bootstrap.ps1` only if the Next.js application has not already been initialized.

The bootstrap script initializes Next.js directly in the repository root.

### 4. Configure environment variables

After initialization, create `.env` based on `.env.example`.

Configure the required values for:

- PostgreSQL connection.
- Clerk authentication.
- Any external APIs used by the product.

Never commit real secrets.

### 5. Start development

Once dependencies and environment variables are configured:

```bash
npm run dev
```

Open:

```text
http://localhost:3000
```

## Included Agent Skills

### Remote skills

- Vercel React Best Practices
- Vercel Composition Patterns
- Web Design Guidelines
- Deploy to Vercel
- Anthropic Frontend Design
- shadcn/ui
- Clerk Setup
- Clerk Next.js Patterns
- Clerk Custom UI
- Clerk Backend API

### Local skills

- `zustand-patterns`
- `project-architecture`

Prisma instructions are version-aware. Use the skill synchronization command supported by the installed Prisma version rather than installing outdated instructions.

## Important Rules

- Keep product-specific requirements in `AGENTS.md`.
- Keep reusable engineering guidance in `.agents/skills/`.
- Follow installed package documentation.
- Prefer Server Components.
- Use Zustand only for appropriate client-side state.
- Keep database access server-side.
- Enforce authorization on the server.
- Do not install unnecessary packages or skills.

## Customization

This repository is intended to be reused.

You can modify:

- `AGENTS.md` to change project requirements.
- `.agents/skills/` to add or customize skills.
- `skills-manifest.json` to manage remote skill sources.
- `scripts/bootstrap.ps1` to customize initialization.

## License

Choose and add an appropriate license before distributing this template publicly.