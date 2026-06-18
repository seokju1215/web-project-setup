# web-project-setup

A Claude skill that automates the full setup of a new web project — from idea to deployed boilerplate.

## What it does

When you say "새 프로젝트 만들어줘" or "let's start a new web project", Claude will:

1. **Ask what you're building** — fills in a `plan/` folder (overview, features, design, tech, tasks) based on your idea
2. **Ask technical questions** — stack, TypeScript, Tailwind, DB, GitHub visibility
3. **Generate boilerplate** — Next.js (App Router / Pages Router) or Vite + React
4. **Set up optional libraries** — shadcn/ui, Prisma, Supabase, or Prisma + Supabase
5. **Create GitHub repo** — via `gh` CLI, with first commit & push
6. **Connect Vercel** — via CLI or web dashboard walkthrough

## Install

Download `web-project-setup.skill` and open it in [Claude](https://claude.ai) or Claude Code (Cowork mode). Click **Save skill**.

## Supported stacks

- Next.js App Router
- Next.js Pages Router
- Vite + React

## Supported add-ons

| Category | Options |
|----------|---------|
| Styling | Tailwind CSS, shadcn/ui |
| DB / ORM | Prisma, Supabase, Prisma + Supabase |
| Deploy | Vercel |
| Version control | GitHub (via `gh` CLI) |

## Prerequisites

- [`gh` CLI](https://cli.github.com/) installed and authenticated (`gh auth login`)
- Node.js 18+

## Contributing

PRs welcome! See [CONTRIBUTING.md](./CONTRIBUTING.md).
