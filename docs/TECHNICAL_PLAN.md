# HAHAMOMENTS — Technical Plan

## Repository and deployment intent

This repository is the **single source of truth** for the game's frontend, backend code, database migrations, configuration examples, documentation and deployment workflows.

Production target: **Hahamoments.com** (game route/subdomain to be decided). Current preferred deployment:
- GitHub: source control, issues, pull requests and CI.
- Hostinger Business: production frontend hosting, subject to confirming the account's exact deployment options and build settings.
- Supabase: PostgreSQL, anonymous authentication, Edge Functions and backend services.

GitHub Pages is not the recommended production host for this commercial game. GitHub stores the code; it does not run the Supabase backend. Keep deployment configuration documented and verify current provider capabilities/pricing before launch.

## Preferred stack

### Frontend
- React
- TypeScript
- Vite
- Tailwind CSS
- Framer Motion for UI motion and transitions
- PixiJS for efficient immersive 2D scenes, particles, glow and Crowd Orb effects

Use React for interface/state and PixiJS for graphic scenes where it adds value. Avoid rendering the entire UI in Pixi. Do not add a full 3D engine unless a concrete product requirement justifies its bundle/performance cost.

### Backend / platform
- Supabase PostgreSQL
- Supabase Auth, including anonymous guest identity
- Supabase Edge Functions for trusted actions (challenge creation, answer submission, scoring, result retrieval, account linking workflows as appropriate)
- Supabase Row Level Security (RLS) on exposed tables
- Supabase migrations committed to this repository

Avoid a separate FastAPI server for MVP unless requirements or cost/scale evidence justify it. No live multiplayer infrastructure is needed for asynchronous challenges.

## Suggested repository layout

Keep existing project files intact and evolve structure as implementation begins. Target layout:

```
/
├── README.md
├── AGENTS.md
├── docs/
│   ├── PRODUCT_VISION.md
│   ├── TECHNICAL_PLAN.md
│   └── SESSION_HANDOFF.md
├── frontend/
│   ├── src/
│   │   ├── app/
│   │   ├── components/
│   │   ├── game/
│   │   ├── graphics/
│   │   ├── pages/
│   │   └── styles/
│   ├── public/
│   └── package.json
├── supabase/
│   ├── config.toml
│   ├── migrations/
│   └── functions/
│       ├── submit-answer/
│       ├── create-challenge/
│       └── ...
└── .github/
    └── workflows/
```

This is a target structure, not a claim that all folders/code already exist. Inspect repository state before creating or moving files.

## Core data model (initial proposal)

- `profiles`: player ID, optional display name/avatar, created/updated timestamps.
- `questions`: prompt, answer options, category, status, content metadata and publication dates.
- `daily_challenges`: date/timezone policy, question set and publication state.
- `answers`: player, question/challenge, selected option, submitted time; enforce one valid submission per player/question as intended.
- `scores`: validated score and scoring version.
- `friend_challenges`: secure random invite token/hash, creator, question set, status, expiry and visibility.
- `challenge_participants`: challenge, player, completion state and result.
- `leagues`: private league name, owner, period and invite settings.
- `league_members`: league/player membership and leaderboard aggregates.

Finalize schema through reviewed migrations. Add indexes, constraints, deletion/retention policies and RLS before production.

## Security and integrity

- Never expose Supabase service-role keys or other secrets in frontend code, Vite variables or committed files.
- Only public anon/publishable keys may be used client-side, with strict RLS.
- Score and crowd-result calculations must be trusted server-side.
- Validate question IDs, answer choices, challenge membership, expiry, duplicate submissions and rate limits in backend functions.
- Use cryptographically random, unguessable challenge tokens; do not expose sequential IDs as invite secrets.
- Protect crowd distributions from manipulation and avoid presenting tiny samples as statistically reliable.
- Use environment variables and committed `.env.example` files containing placeholders only.
- Keep personal data minimal; do not require email for basic guest play.
- Include abuse/reporting controls before public leaderboards or open user-generated content.

## Guest identity and account linking

Anonymous authentication should permit play without signup. Store identity server-side through auth user ID. Local storage may support UX/offline state but must not be the source of trusted scores. Provide a later account-linking flow to preserve guest progress across devices. Document guest-loss risk if the player does not link an account.

## Performance and accessibility

- Optimize mobile first; test real mid-range devices.
- Lazy-load graphics and nonessential routes.
- Cap particle count and adjust quality by device/performance.
- Respect `prefers-reduced-motion`; offer reduced effects.
- Ensure keyboard navigation, visible focus, sufficient contrast and screen-reader labels.
- Keep question/answer text as semantic HTML, not embedded only in canvas.
- Avoid blocking gameplay with large assets or long animations.

## CI/CD

Desired workflow:
1. Pull request: install dependencies, lint, type-check, test, build.
2. Main branch: deploy frontend to Hostinger using the supported GitHub integration or a secure GitHub Actions workflow.
3. Supabase: deploy Edge Functions and migrations through a deliberate, environment-specific workflow; never automatically apply unreviewed destructive migrations to production.
4. Keep staging/test and production environments separate when practical.
5. Document rollback and backup/restore procedures.

Do not assume a deployment integration is configured until verified in the user's Hostinger/Supabase accounts.

## Cost approach

Start with free/low-cost tiers and curated question content. Avoid AI API calls in the gameplay loop. Review provider limits, inactivity pausing, database/storage, function invocations, bandwidth and production reliability before public promotion. Reassess costs as real usage data arrives.

## Open decisions

- Final logo artwork and production visual assets.
- Exact Hahamoments URL path/subdomain.
- Scoring formula and crowd-sample threshold.
- Daily reset timezone and global audience handling.
- Challenge expiration, rematch and group size rules.
- Anonymous account linking provider/flow.
- Analytics and consent approach, especially for younger users and privacy.
- Production Supabase plan and Hostinger deployment method.


## Frontend milestone — 2026-11-29

The first frontend milestone is a React + TypeScript + Vite application with a responsive four-screen flow (Home, Question, Crowd Reveal, Results), local mock questions and replaceable CSS visual components. Framer Motion is used for restrained transitions. The first milestone does not imply Supabase connectivity, persistent guest identity, real crowd statistics, trusted scoring or production deployment. Add those only in subsequent verified milestones.


## Backend foundation milestone — 2026-11-29

The first Supabase foundation files are now committed:

- `frontend/src/lib/supabase.ts`: browser client initialized only when the project URL and publishable key are provided through Vite environment variables.
- `frontend/.env.example`: safe placeholder-only local configuration.
- `supabase/migrations/20261129000100_initial_schema.sql`: initial profiles, questions, daily challenges, challenge-question ordering and player-answer tables.
- RLS is enabled for all five tables. Client grants are least-privilege; game content is read-only to authenticated players, profiles are user-scoped, and player answers have no direct client write path.
- `.github/workflows/frontend-ci.yml`: frontend typecheck and production build checks on relevant pushes and pull requests.
- `frontend/src/vite-env.d.ts`: Vite environment variable typings.

The initial migration was applied by the user in the live Supabase SQL Editor on 2026-11-29. The user confirmed the five expected tables were created and the policy query returned the expected SELECT policies plus one profile UPDATE policy. Anonymous sign-ins were also enabled by the user. These are user-reported dashboard results, not independently inspected. No Edge Function, live challenge loading, answer persistence, crowd aggregate or trusted scoring has been implemented. Do not configure a secret/service-role key in the frontend.

Next: configure the Supabase URL and publishable key as Hostinger build environment variables and redeploy; verify anonymous guest creation in the deployed site; then implement a server-side answer submission function and live challenge/aggregate retrieval before switching the game away from demo data.


## Live daily-question milestone — 2026-11-29

The frontend now reads the published daily challenge and its ordered questions from Supabase using the authenticated SELECT policies. The first seed script is `supabase/seed/20261129_first_daily_challenge.sql`; it publishes five starter questions for the current `Asia/Kuala_Lumpur` date. Run it in the Supabase SQL Editor after the initial schema has been applied. The UI deliberately does not display fake crowd percentages or a fabricated score: answers remain in the browser session only until the trusted submission function is implemented. This milestone does not yet save player answers or calculate real crowd results.


### CI verification — 2026-11-29

GitHub Actions caught and prompted fixes to TypeScript typing in the guest-session helper and Supabase client initialization. On commit `e2d8d14c46a7ee76cd6e49d64b069a040d8621e0`, the Frontend CI job completed both `npm run typecheck` and `npm run build` successfully. The subsequent SQL seed CTE visibility correction is database-script-only and does not change frontend source.


---

## Live implementation status — 2026-11-29

The following items have been applied by the user in the live Supabase project and confirmed in conversation. They are user-reported confirmations, not direct inspection by the assistant.

### Database, content and frontend
- Initial schema migration is applied; five tables are present and RLS is enabled. The user verified the expected policies in Supabase SQL Editor.
- Anonymous sign-ins are enabled.
- The frontend creates/reuses an anonymous Supabase session and loads the published daily challenge for the `Asia/Kuala_Lumpur` date.
- The live frontend successfully displays the question set currently linked to the daily challenge.
- The 100-question international/regional question bank seed was run; the user reported 104 questions published after the publish operation.
- Today's daily challenge was refreshed from the published bank. The user verified the new five prompts/options in both the frontend and SQL query results.
- Seed files: `supabase/seed/20261129_international_question_bank_100.sql`, `supabase/seed/20261129_refresh_todays_daily_challenge.sql`.

### Automated daily challenge creation
- `supabase/seed/20261129_enable_daily_rotation.sql` defines `public.generate_daily_challenge()` and registers a `pg_cron` job named `hahamoments-daily-challenge`.
- The Supabase project already had `pg_cron` enabled. An initial attempt to run extension setup caused SQLSTATE `2BP01` due to dependent privileges while Supabase configured internal `cron` permissions. Do not include extension creation or permission changes in this project's script; do not use `CASCADE` to bypass the conflict.
- The user removed the extension-creation statement and successfully ran the SQL script. The user confirmed the function returned five prompts/options and the scheduled job was active.
- Cron expression: `0 16 * * *` (16:00 UTC = 00:00 Asia/Kuala_Lumpur).
- The generator is designed to create a challenge only when needed, preserve an already-complete five-question challenge, refuse to change an incomplete challenge after answers exist, and prioritize category variety and avoiding question reuse in the previous 30 days where possible.
- To verify later:
  ```sql
  select jobid, jobname, schedule, active
  from cron.job
  where jobname = 'hahamoments-daily-challenge';
  ```

### Remaining backend work
- Player answers are not yet persisted. The frontend currently makes clear that answers are not saved and real crowd statistics/scoring are not active.
- Implement a Supabase Edge Function for trusted answer submission; preserve RLS and do not add direct client write permissions to `player_answers`.
- Then add duplicate protection/idempotency, crowd aggregation with minimum sample thresholds, trusted scoring/streaks, and results retrieval.
- No new frontend deployment is required for the database-only daily rotation change.
- User prefers browser-only Supabase/GitHub instructions; avoid requiring local npm/terminal/CLI steps.
