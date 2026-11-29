# HAHAMOMENTS — Session Handoff / Project Memory

> Update this file at the end of each substantial work session. This is the continuity checkpoint for future conversations and contributors.

## Project identity
- Repository: `satishjogi/hahamoments-crowd-guess`
- Product/site: Hahamoments.com
- Official public-facing game name: Hahamoments
- Current stage: Hahamoments brand decision recorded; initial React/Vite frontend scaffold and four-screen local demo flow committed. Build/typecheck has not yet been run.

## Original intention — preserve this
Create a highly shareable, browser-first social prediction game. Players choose which answer they think most people will select, then see the crowd distribution and their prediction score. It should feel like a polished, immersive, art-directed game world—not a generic quiz site. Guest play is default and instant. Friends can challenge each other through links and play asynchronously without signup. Daily play, streaks, scorecards, friend challenges and private leagues form the retention and viral loop. Monetization comes later through tasteful ads, premium features and sponsored interactive challenges.

## Decisions confirmed
- Core mechanic: predict the most popular crowd answer, not standard factual trivia.
- Daily mode: around five questions per challenge.
- Friend-to-friend challenges: core feature; shareable unique links; async guest play.
- Group challenge and private weekly league: planned modes.
- Guest-first: no mandatory signup; anonymous identity; optional account linking later.
- **Brand approved:** Hahamoments is the public-facing product and game name, matching Hahamoments.com. Tagline: “What does the crowd think?” Crowd prediction is the mechanic, not a separate game title. Keep the existing repository slug for continuity.
- **Visual direction approved:** a stylized illustrated 3D floating-island world at purple twilight, with suspended islands, domed structures, bridges, crystals, plants, mist and an indigo/violet atmosphere accented by cyan and warm peach/pink/orange light.
- **Mascot approved:** a small, friendly robot wearing a scarf is a recurring character and part of the game's identity. A luminous Crowd Orb, orbital rings and star-like motifs are recurring visual language.
- `docs/ART_DIRECTION.md` is the canonical art bible. The generated master artwork is a direction-setting reference; it has not yet been committed as a repository asset. Final logo, font, exact colour values and production assets remain open.
- **Visual consistency is mandatory:** same illustration/rendering style, environment language, palette, lighting, typography, component geometry, icon style and motion language across all screens. Gameplay can simplify the composition for readability but must still look like the same world. Do not mix unrelated styles screen-to-screen.
- The floating-island direction and mascot have now been deliberately approved. Do not replace this world or remove the mascot without an explicit user decision.
- The signature crowd reveal should animate using the same established visual language.
- Graphics must be immersive but mobile-fast; support reduced motion; optional sound muted by default.
- Questions should be globally balanced, not US-centric. Include Asian and Southeast Asian perspectives while recognizing the diversity of regions and cultures.
- Tag questions by category, geographic/cultural relevance, difficulty, language and date sensitivity.
- Category selection is optional. The shared daily challenge remains automatically mixed by default so crowd data stays comparable.
- Preferred frontend: React + TypeScript + Vite + Tailwind.
- Animation/graphics: Framer Motion + PixiJS for focused 2D effects; avoid full 3D unless justified.
- Backend: Supabase PostgreSQL, anonymous auth, Edge Functions and RLS.
- Hosting: GitHub is source of truth; Hostinger Business is preferred frontend host; Supabase runs backend. GitHub Pages is not selected for commercial production hosting.
- Avoid live multiplayer and expensive AI calls for MVP.
- Server must validate answers and calculate scores.
- Monetization is deferred until engagement and sharing are validated.

## Current repository status
- Repository: `satishjogi/hahamoments-crowd-guess`.
- Product vision, contributor instructions and session handoff have been updated to reflect the confirmed art-direction consistency and global-content decisions.
- Initial frontend code now exists under `frontend/`: Vite/React/TypeScript scaffold, responsive Home/Question/Crowd Reveal/Results flow, local illustrative questions and CSS-built temporary floating-world/robot/Orb visuals. This is a front-end prototype only; it has no Supabase connection, persistent identity, live crowd data, trusted scoring, tests, or verified deployment.

## Next recommended actions
1. Turn the approved master concept into a visual reference board and create the mascot character sheet.
2. Sample exact colour tokens from the approved artwork; select and verify typography and reusable UI components.
3. Create consistent Home, Question, Crowd Reveal and Results screen compositions from the art bible.
4. Scaffold the React + TypeScript + Vite + Tailwind frontend.
5. Build the home/entry experience and one playable question using mock/local data.
6. Extend the same visual system to crowd reveal and results; check all four screens side-by-side for consistency.
7. Build the five-question daily challenge flow with mock data, then connect Supabase.
8. Define and test the score formula and minimum crowd sample handling.
9. Implement anonymous guest auth and secure server-side answer submission.
10. Add friend challenge links, migrations, RLS policies, tests and deployment workflows.
11. Verify Hostinger and Supabase setup before production deployment.

## Open decisions
- Final Hahamoments logo artwork and lockup.
- Exact palette values to sample from master artwork and final typography selection.
- Final production master artwork, mascot character sheet and screen-specific asset exports.
- Scoring formula and minimum crowd sample for percentile/results.
- Daily reset timezone.
- Question taxonomy and ongoing regional balance measured against actual audience data.
- Challenge expiry, rematch and group size.
- Account-linking UX.
- Analytics/privacy/consent.
- Production plan and deploy configuration.

## Session update — 2026-11-29
- Updated `docs/PRODUCT_VISION.md` with the approved floating illustrated world, recurring robot mascot, Crowd Orb motif, strict cross-screen consistency rules, globally balanced question strategy and optional category selection.
- Added `docs/ART_DIRECTION.md` as the canonical visual art bible, including world mood, mascot rules, Crowd Orb, palette/material guidance, interface language, screen application, motion, accessibility and asset checklist.
- Updated `AGENTS.md` to require adherence to the art bible and preserve the approved mascot/world.
- Updated this handoff with the approved visual direction and revised next steps.
- The master artwork was generated in the conversation and approved as a direction; it has not yet been committed as a repository image asset.
- No frontend code was created or changed. Tests: documentation-only change; no application tests run.
- Next exact task: produce the mascot character sheet and screen concept compositions, then define measured design tokens before scaffolding the frontend.


## Session update — 2026-11-29 (concept board)

- Generated a combined visual concept board covering the CROWD GUESS brand/world, robot mascot expression sheet, palette/key motifs and four mobile screen explorations.
- User accepted the concept board as a suitable visual direction/reference.
- The board is exploratory, not final production UI: use it to guide composition and continuity, but validate all typography, colours, component measurements, copy and data visualization before implementation.
- Recorded the concept-board scope and approval status in `docs/ART_DIRECTION.md`.
- Important asset status: the generated image exists in the conversation but has **not** been committed to GitHub. Do not claim that the image file itself is safely stored in the repository.
- Next step: refine the four core screen compositions as a coherent UI system, then finalize mascot consistency and measured design tokens. Keep the current floating-island world, scarf-wearing robot and Crowd Orb.
- No frontend code or tests were changed/run in this documentation update.


## Session update — 2026-11-29 (Hahamoments brand + frontend foundation)

- Confirmed the official public-facing game/product brand is **Hahamoments**, matching Hahamoments.com. Tagline: **“What does the crowd think?”** The old CROWD GUESS name is retired as the public game title; crowd prediction remains the mechanic. Existing GitHub repository slug is retained for continuity.
- Updated README, product vision, art direction, contributor instructions and technical plan to reflect the brand and frontend-first approach.
- Added the initial React + TypeScript + Vite frontend scaffold under `frontend/`: package manifest, HTML entry, Vite config, TypeScript config, React entry point, application and stylesheet.
- Implemented a first local-demo flow for Home, Question, Crowd Reveal and Results. Includes answer selection, five-question progression, sample crowd distributions, result summary and share-copy action.
- Used CSS-built temporary twilight atmosphere, floating islands, robot mascot and Crowd Orb placeholders so production artwork can be swapped in later.
- Important limitations: questions and crowd percentages are illustrative local data; guest identity is not persisted; no Supabase connection, live crowd data, server-side scoring, friend links, tests, or deployment have been implemented/verified.
- Build/typecheck has **not** been run in this environment. The next step is to install dependencies and run `npm run typecheck` and `npm run build`, then browser-review all four screens responsively.
- The generated concept artwork is still not committed as a production image asset.


## Session update — 2026-11-29 (Supabase project setup)

- User created a Supabase project for Hahamoments. Project reference: `gpjgwnzgxihrejpmyqtl`; project API URL: `https://gpjgwnzgxihrejpmyqtl.supabase.co`.
- User supplied a Supabase **publishable** key (`sb_publishable_…`) in chat. It is intended for browser-side use; the literal key is deliberately **not** recorded in this repository or handoff. Do not request or commit the Supabase secret key, service-role key, or database password.
- Supabase dashboard link: `https://supabase.com/dashboard/project/gpjgwnzgxihrejpmyqtl`.
- The project URL format and project reference were identified, but the private dashboard, database, API health and GitHub integration have **not** been independently inspected or verified. A project URL and publishable key alone do not prove that schema, auth, RLS or frontend integration are configured.
- No Supabase migration, database tables, RLS policies, Auth flow, Supabase client module or Edge Functions have been created yet. The frontend remains a local-data prototype.
- Next implementation sequence: (1) inspect current frontend files and run install/typecheck/build; (2) add Supabase JS client configuration and a safe `.env.example`; (3) design and commit an initial SQL migration with least-privilege RLS; (4) implement anonymous guest sessions and secure answer submission/aggregate reveal; (5) configure the publishable key as a Hostinger environment variable and verify deployment. Never expose raw player answers or trusted scoring logic to unrestricted client reads/writes.
- Current milestone: **Supabase project created and publishable key provided; backend integration not yet implemented.**


## Session update — 2026-11-29 (Supabase foundation scaffold)

- Reviewed the current frontend source and project documentation. The four-screen React/Vite prototype is still a local-data demo; its sample crowd percentages and local score are not live player results.
- Added `@supabase/supabase-js` to `frontend/package.json`.
- Added `frontend/.env.example` with placeholders for `VITE_SUPABASE_URL` and `VITE_SUPABASE_PUBLISHABLE_KEY`. The user's actual publishable key is not stored in GitHub. No secret/service-role key or database password was requested or committed.
- Added `frontend/src/lib/supabase.ts`, which initializes a browser client only when both environment variables are configured, plus `frontend/src/vite-env.d.ts` for Vite environment typing. This is configuration only; the app does not yet call Supabase.
- Added initial migration `supabase/migrations/20261129000100_initial_schema.sql` with profiles, questions, daily challenges, challenge-question ordering and player answers. RLS is enabled on all five tables; authenticated players can read published content and their own profile/answers; player answers have no direct client write grant/policy. The migration has not been applied to the live project and has not been pgTAP-tested.
- Added `.github/workflows/frontend-ci.yml` to run frontend typecheck and build on relevant pushes and pull requests. A GitHub commit status lookup returned no statuses at the time checked; do not claim the workflow passed. No local npm install, typecheck or build was run in this environment.
- Updated `frontend/README.md` and `docs/TECHNICAL_PLAN.md` with configuration instructions and the accurate milestone status.
- Commits created during this milestone: package dependency `e6cb006`; env template `c461e39`; Supabase client `051207e`; migration `21679ca` (follow-up validation fix `3499455`); CI workflow `8bcd035`; frontend README `c8f5ab9`; Vite typings `fd4a498`; technical plan `ac670c9`.
- Current state: Supabase project exists and publishable key was provided by the user; repository-side client/schema scaffolding is committed. The live Supabase project, GitHub integration, Auth settings, migration application, and Hostinger environment variables remain unverified.
- Next exact tasks: (1) check GitHub Actions workflow run and fix any type/build errors; (2) inspect the live Supabase Auth settings and enable anonymous sign-ins; (3) review/apply migration in a safe project environment and run RLS tests; (4) implement anonymous guest bootstrap and trusted Edge Function answer submission/aggregate retrieval; (5) configure Hostinger environment variables and verify the deployed app.


## Session update — 2026-11-29 (live Supabase schema + guest bootstrap)

- User applied the initial schema SQL through the Supabase SQL Editor. They reported successful execution and confirmed the verification query showed the expected five tables with row security enabled.
- User ran the `pg_policies` verification query and reported that it returned the expected SELECT policies and one UPDATE policy (profile display name). This is user-reported; the dashboard has not been independently inspected.
- User confirmed Anonymous Sign-Ins are enabled in Supabase Auth.
- Added `frontend/src/lib/guest-session.ts`: reuses a persisted Supabase session, or creates an anonymous session with `signInAnonymously()`. A shared promise avoids duplicate creation during React StrictMode effect replay.
- Updated `frontend/src/App.tsx` to initialize the guest session on app load and show connecting, guest, demo or unavailable status. The Results note now distinguishes a ready guest identity from unsaved demo progress.
- Updated `frontend/README.md` and `docs/TECHNICAL_PLAN.md` to reflect the actual user-reported live schema/Auth setup and the new guest bootstrap.
- Relevant commits: guest helper `93bcb1c`; app integration `0a04b41`. Documentation update follows.
- Important limitations: no build/typecheck was run here; no Hostinger environment variables have been configured or verified; no live questions/challenges, saved answers, real crowd percentages, server-side scoring or Edge Functions exist yet. Existing game content remains illustrative local demo data.
- Next exact action: configure `VITE_SUPABASE_URL` and `VITE_SUPABASE_PUBLISHABLE_KEY` in Hostinger's build environment for this Vite app, then redeploy and verify that the header reports "Guest player". Never add the service-role key or database password to frontend/Hostinger Vite variables.


## Session update — 2026-11-29 (first live daily questions)

- Added `frontend/src/lib/daily-challenge.ts` to read the current published five-question challenge from Supabase, using the `Asia/Kuala_Lumpur` calendar date and the existing authenticated read policies.
- Replaced the frontend's hardcoded question array with live challenge loading. The home screen now waits for a published challenge, and the question screen renders the prompt/options/categories from Supabase.
- Removed fabricated crowd percentages and demo scoring from the reveal/results UI. Until trusted answer submission and real aggregate data exist, the UI explicitly says answers are session-only and live crowd results/scoring are not active.
- Added `supabase/seed/20261129_first_daily_challenge.sql`, an idempotent SQL script to publish five starter questions and attach them in order to today's Malaysia-timezone daily challenge. It uses the current Malaysia date at execution time.
- User action still required: run the seed SQL in the Supabase SQL Editor, then redeploy the frontend from the updated `main` branch in Hostinger.
- GitHub commits: seed script `d5e2626` (follow-up idempotency fix recorded in latest commit), daily challenge reader `b79e037`, frontend integration `9862293`.
- GitHub Actions Frontend CI was triggered for the frontend commits; at handoff it was still running. Do not claim typecheck/build passed until the run completes successfully.
- Not implemented yet: answer persistence, secure Edge Function submission, crowd aggregation, trusted scoring/streaks, or production question management.


### Follow-up verification — 2026-11-29

- GitHub Actions initially exposed existing TypeScript issues in the guest-session and Supabase client helpers. Fixed the promise typing/narrowing and environment-variable narrowing.
- Frontend CI on commit `e2d8d14c46a7ee76cd6e49d64b069a040d8621e0` completed both TypeScript type-check and Vite production build successfully.
- Reviewed the SQL seed's PostgreSQL CTE visibility behavior and updated it so newly inserted question rows are included when linking the daily challenge. Latest seed correction: `592f8b6`.
- The user has not yet run the seed SQL or confirmed the live challenge query. The app's deployed state after these latest GitHub commits is not yet verified.


---

## Session update — 2026-11-29 (live question bank + automated daily rotation)

This section supersedes earlier handoff statements that described Supabase integration, live daily questions, or the deployed frontend as not yet implemented. Status below reflects the user's latest confirmations in this session; the assistant has not independently accessed the private Supabase project.

### Confirmed live setup
- Supabase project: `gpjgwnzgxihrejpmyqtl` (`https://gpjgwnzgxihrejpmyqtl.supabase.co`).
- Initial schema is applied. User confirmed all five tables exist and RLS is enabled; expected policies were verified in SQL Editor.
- Anonymous sign-ins are enabled.
- Frontend has Supabase client configuration, guest-session bootstrap, and live daily challenge loading. It reads the published challenge for the Malaysia calendar date and `Asia/Kuala_Lumpur` timezone.
- User confirmed the deployed Hahamoments frontend displays the refreshed questions from Supabase.
- The question bank seed `supabase/seed/20261129_international_question_bank_100.sql` was run. User reported a verification count of 104 published questions after publishing the draft bank. Treat 104 as the user-reported current total at that point, not a live independently checked count.
- Today's challenge was refreshed using `supabase/seed/20261129_refresh_todays_daily_challenge.sql`. The user confirmed the new prompts/options appeared both on the frontend and in the SQL verification results.
- The refresh operation is designed to avoid changing a challenge once player answers exist and to choose five published questions with category variety and recent-use avoidance where possible.

### Daily automation
- Added `supabase/seed/20261129_enable_daily_rotation.sql`, defining `public.generate_daily_challenge()` and scheduling it through the already-installed Supabase `pg_cron` extension.
- Important operational note: the first run failed because the script attempted to create/configure the managed `pg_cron` extension and Supabase returned SQLSTATE `2BP01` (dependent privileges exist) while altering managed `cron` privileges. Do not reinstall the extension, alter internal `cron` permissions, or use `CASCADE` to work around this.
- User checked `pg_extension` / `cron.job` and confirmed Cron was already present/active. The user removed the extension-creation statement from the SQL Editor script and reran it successfully.
- User confirmed the generator returned five prompts and answer options, and verified the scheduled job row showed active = true with schedule `0 16 * * *`.
- Schedule interpretation: Supabase Cron is scheduled in UTC; `0 16 * * *` is 00:00 the following day in Malaysia (UTC+8).
- The generator preserves an existing complete five-question challenge, refuses to alter an incomplete challenge that already has answers, selects five published questions with category diversity, and prioritizes questions not used in the preceding 30 days when possible.
- The SQL script must remain free of `CREATE EXTENSION` / extension permission changes. Cron is already enabled in this project.

### Current confirmed milestone
- Supabase schema + RLS: user-confirmed applied.
- Anonymous guest authentication: user-confirmed enabled.
- Published question bank: user-confirmed 104 published at last verification.
- Live daily challenge read by frontend: user-confirmed working.
- Daily rotation function: user-confirmed successful test.
- Daily Cron job: user-confirmed active, `0 16 * * *`.
- GitHub remains the source of truth. Hostinger is configured to deploy the frontend from `main` with app root `frontend`; no new frontend change was made in this automation milestone.

### Not implemented yet
- Saving player answers.
- Secure Edge Function for answer submission and duplicate protection.
- Trusted crowd aggregation / reveal percentages.
- Server-side scoring, streaks or percentile calculations.
- Friend challenge links, group play and leaderboards.
- Admin question-management interface.
- Automated verification/monitoring of Cron runs and failure alerts.

### Next work (resume when requested)
1. Implement a secure Supabase Edge Function for submitting a player's answers; do not grant direct client write access to `player_answers`.
2. Define idempotency/duplicate-submission rules and validate challenge membership, question IDs and allowed options server-side.
3. Add privacy-safe crowd aggregation with a minimum sample threshold before showing distributions.
4. Implement trusted score/streak calculation and results retrieval.
5. Add tests and document deployment steps that the user can complete in the Supabase dashboard/browser without using a local terminal.
6. Keep the current working daily-question and Cron setup intact while implementing these features.

### Safety and operational reminders
- Never request or commit the database password, service-role key, or other Supabase secrets. The publishable key is not recorded in GitHub.
- Do not change existing RLS policies casually; preserve the current no-direct-client-write design for player answers.
- User prefers browser-based, step-by-step instructions and does not want npm, terminal, CLI or local-PC workflows.
- Do not ask the user to repeat the setup above; use this handoff as the current project state.
