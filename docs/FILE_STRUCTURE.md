# Repository File Structure

This repository is the single source of truth for Hahamoments. The public game brand is Hahamoments; the repository slug remains unchanged for continuity. It is a monorepo: the browser game and Supabase backend live together, while being deployed independently.

## Planned structure

```text
hahamoments-crowd-guess/
├── AGENTS.md
├── README.md
├── .gitignore
├── .github/
│   └── workflows/
│       ├── frontend-ci.yml
│       └── supabase-deploy.yml
├── docs/
│   ├── PRODUCT_VISION.md
│   ├── TECHNICAL_PLAN.md
│   ├── FILE_STRUCTURE.md
│   └── SESSION_HANDOFF.md
├── frontend/
│   ├── public/
│   │   ├── fonts/
│   │   ├── images/
│   │   └── sounds/
│   ├── src/
│   │   ├── app/
│   │   ├── components/
│   │   │   ├── layout/
│   │   │   ├── ui/
│   │   │   └── game/
│   │   ├── features/
│   │   │   ├── daily-challenge/
│   │   │   ├── friend-challenges/
│   │   │   ├── leagues/
│   │   │   ├── leaderboard/
│   │   │   └── profile/
│   │   ├── graphics/
│   │   │   ├── crowd-orb/
│   │   │   ├── particles/
│   │   │   └── scenes/
│   │   ├── hooks/
│   │   ├── lib/
│   │   ├── services/
│   │   ├── styles/
│   │   ├── types/
│   │   └── main.tsx
│   ├── tests/
│   ├── .env.example
│   ├── index.html
│   ├── package.json
│   ├── tsconfig.json
│   └── vite.config.ts
├── supabase/
│   ├── functions/
│   │   ├── _shared/
│   │   ├── submit-answer/
│   │   ├── create-challenge/
│   │   ├── join-challenge/
│   │   └── calculate-results/
│   ├── migrations/
│   ├── tests/
│   └── config.toml
└── scripts/
    ├── check-env/
    └── deploy/
```

## Responsibilities

- **frontend/src/app**: routing, app providers and application bootstrap.
- **components**: reusable visual building blocks; game-specific flows belong in features.
- **features**: complete player-facing capabilities, kept modular.
- **graphics**: PixiJS scenes, Crowd Orb, particle effects and visual assets/controllers.
- **services**: typed calls to Supabase and backend functions. No privileged secrets here.
- **supabase/functions**: trusted server-side operations. Validate inputs and calculate scores here, never in the browser as the source of truth.
- **supabase/migrations**: version-controlled database schema changes and policies.
- **docs**: product decisions, architecture and handover notes.
- **.github/workflows**: automated checks and controlled deployment.

## Architecture rules

1. Guest play is the default. Use Supabase anonymous authentication; allow optional account linking without losing guest progress.
2. Daily play, direct friend challenges and asynchronous group leagues are first-class product features.
3. Crowd distributions must be based on eligible submitted answers. Prevent duplicate submissions and define minimum sample thresholds before displaying percentages.
4. Score calculation, challenge permissions, rate limits and other trusted decisions belong on the backend.
5. Never commit secrets. Only public client configuration may use frontend environment variables; service-role keys and other privileged credentials stay server-side.
6. Keep the game fast on mobile. Use PixiJS for focused 2D effects, not an unnecessary full 3D engine. Respect reduced-motion preferences.
7. Do not add paid AI APIs or real-time multiplayer infrastructure to the MVP without a demonstrated product need.
8. Deploy the static frontend to Hostinger from GitHub. Supabase hosts the database and Edge Functions. GitHub is the source of truth, not the production runtime.

## Implementation status

This is the agreed target structure, not a claim that the application has already been implemented. Empty directories are represented in Git with small README placeholders. Add real application files as each milestone is built.
