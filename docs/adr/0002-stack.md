# ADR 0002: Stack

- Status: accepted (revisit if pain appears)
- Date: 2026-11-17

## Decision
Next.js (App Router) with TypeScript, Tailwind and shadcn/ui; Motion for state-driven animation (GSAP only for the landing scroll narrative); Postgres with Drizzle; Auth.js; Vitest and Playwright; Docker Compose for local and self-hosted use.

## Why
One language across UI, server actions and jobs; strong ecosystem; easy preview deploys; Postgres gives full-text search, JSON columns and reliable migrations for the reporting-heavy features.

## Consequences
Pin versions at install time (the ecosystem moves quickly). Keep domain logic in plain TypeScript modules so it can be tested without the framework.
