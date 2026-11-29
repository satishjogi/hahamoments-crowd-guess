# HAHAMOMENTS

**An immersive, crowd-powered social prediction game at Hahamoments.com.**

Players predict which answer most people will choose—not the objectively correct answer. Then the crowd is revealed, the score is calculated, and players challenge friends to beat them.

> **Product north star:** Make every question feel like a small event, and every result feel like a moment worth sharing.

## What we're building

- Daily five-question crowd prediction challenge.
- Instant guest play; signup is optional.
- Crowd distribution reveal, score, streak and shareable result.
- Friend-to-friend challenge links and asynchronous guest play.
- Group challenges and private weekly leagues.
- Premium, immersive graphics and a signature animated Crowd Orb reveal.
- Future monetization through restrained ads, premium features and sponsored challenges—only after retention is validated.

This is **not** intended to become a generic trivia quiz or a plain quiz-form website. The core is social prediction, crowd psychology, beautiful game feel and organic friend challenges.

## Visual direction

Premium indie-game / social-experiment atmosphere: midnight and indigo environments, violet/cyan/amber accents, floating glass answer cards, atmospheric particles, luminous Crowd Orb, prediction crystals, rank emblems and challenge portals. Motion should be satisfying and cinematic in small doses, while remaining fast, accessible and mobile-first.

## Preferred technology

- Frontend: React + TypeScript + Vite + Tailwind CSS
- Motion: Framer Motion
- 2D game graphics: PixiJS
- Backend: Supabase PostgreSQL + Auth (anonymous guest identity) + Edge Functions + RLS
- Source of truth: GitHub
- Preferred production frontend hosting: Hostinger Business
- Supabase runs backend services; GitHub stores code and deployment workflows.

GitHub Pages is not the selected production host for this commercial game. Hosting/deployment integrations must be verified before claiming they are configured.

## Repository structure

This is a monorepo. The frontend and Supabase backend live in this repository and deploy independently.

- `frontend/` — React browser game, public assets and tests.
- `supabase/` — database migrations, Edge Functions and backend tests.
- `docs/` — product, technical, structure and handoff documentation.
- `.github/workflows/` — CI and deployment automation.
- `scripts/` — repeatable development and deployment helpers.
- `AGENTS.md` — mandatory continuity and contributor instructions.

See [File Structure](docs/FILE_STRUCTURE.md) for the full planned tree and responsibilities. The React/Vite app and Supabase integration are implemented in the current repository; see the status below and the Session Handoff for verified milestones.

## Start here

1. Read [Product Vision](docs/PRODUCT_VISION.md) — canonical concept, gameplay, visuals and monetization.
2. Read [Technical Plan](docs/TECHNICAL_PLAN.md) — architecture, data model, security and deployment.
3. Read [File Structure](docs/FILE_STRUCTURE.md) — intended codebase organization.
4. Read [AI / Contributor Instructions](AGENTS.md) — how to preserve intent when working in this repository.
5. Read [Session Handoff](docs/SESSION_HANDOFF.md) — current status and next tasks.

## Current status

The React/Vite frontend is connected to Supabase for anonymous guest identity and live daily-question reads. The initial schema/RLS, published question bank and daily challenge are set up. Supabase pg_cron daily rotation is registered at 00:00 Malaysia time. Player answer submission, real crowd statistics and trusted scoring are still pending.

## Project principles

Guest-first. Friend challenges are core. Immersion is a defining feature. Mobile performance and accessibility matter. Scores are server-validated. Keep the MVP low-cost and maintainable. Monetize after proving the game loop.

See the documents above for the complete brief and continuity notes.


## Brand

**Hahamoments** is the public-facing product and game brand. The tagline is **“What does the crowd think?”** The crowd-prediction mechanic remains the core gameplay, but “Crowd Guess” is no longer the product name. The repository name may remain `hahamoments-crowd-guess` for continuity.
