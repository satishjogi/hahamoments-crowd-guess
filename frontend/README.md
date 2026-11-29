# Hahamoments frontend

React + TypeScript + Vite browser game.

## Environment configuration

Set these Vite environment variables in the hosting environment:

- `VITE_SUPABASE_URL`: the Supabase project URL.
- `VITE_SUPABASE_PUBLISHABLE_KEY`: the browser-safe `sb_publishable_…` key.

For local development, create `.env.local` from `.env.example`. Never commit `.env.local`. The publishable key is designed for browser use, but it must be paired with correctly configured database grants and Row Level Security. Never put a Supabase secret/service-role key or database password in a Vite variable or commit it to GitHub.

## Checks

```bash
npm run typecheck
npm run build
```

A GitHub Actions workflow runs these checks on frontend changes to `main` and pull requests.

## Current milestone

- The four-screen demo (Home, Question, Crowd Reveal and Results) still uses illustrative local questions and crowd percentages.
- `frontend/src/lib/supabase.ts` initializes the browser client when the two environment variables are present.
- `frontend/src/lib/guest-session.ts` reuses an existing Supabase session or creates an anonymous guest session. The app shows a connection/guest/demo status.
- The anonymous session is an identity foundation only. Game answers, scores and streaks are **not yet saved**.
- Live daily challenge loading, secure answer submission, crowd aggregates and trusted scoring are not implemented. Do not present demo percentages as real player data.

The initial database migration creates profiles, questions, daily challenges, challenge-question ordering and private player answers. It applies RLS and least-privilege client grants. It deliberately does not permit direct browser writes to player answers; trusted submission and scoring must be implemented in a server-side function.

The CSS-built floating-island atmosphere, robot mascot and Crowd Orb are replaceable visual placeholders. Production artwork can be added under `public/images` later.

Public brand: **Hahamoments**. Tagline: **What does the crowd think?**
