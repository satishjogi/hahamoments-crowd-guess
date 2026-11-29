# Hahamoments frontend

React + TypeScript + Vite browser game.

## Local development

```bash
cd frontend
npm install
cp .env.example .env.local
npm run dev
```

Set the two Vite variables in `.env.local`:

- `VITE_SUPABASE_URL`: your Supabase project URL.
- `VITE_SUPABASE_PUBLISHABLE_KEY`: your `sb_publishable_…` key.

The publishable key is designed for browser use, but it must be paired with correctly configured database grants and Row Level Security. Never put a Supabase secret/service-role key or database password in a Vite variable or commit it to GitHub.

## Checks

```bash
npm run typecheck
npm run build
```

A GitHub Actions workflow runs these checks on frontend changes to `main` and pull requests.

## Current milestone

The four-screen demo (Home, Question, Crowd Reveal and Results) still uses illustrative local questions and crowd percentages. The Supabase client configuration is now scaffolded, but the UI does not yet authenticate guests or load live data.

The initial database migration creates profiles, questions, daily challenges, challenge-question ordering and private player answers. It applies RLS and least-privilege client grants. It deliberately does not permit direct browser writes to player answers; trusted submission and scoring must be implemented in a server-side function.

Before connecting the app:

1. Review and apply the migration to the intended Supabase project.
2. Enable anonymous sign-ins in Supabase Auth.
3. Configure local or Hostinger environment variables.
4. Implement and test the Edge Function for validated answer submission and crowd aggregates.
5. Replace demo data only after the backend path is verified.

The CSS-built floating-island atmosphere, robot mascot and Crowd Orb are replaceable visual placeholders. Production artwork can be added under `public/images` later.

Public brand: **Hahamoments**. Tagline: **What does the crowd think?**
