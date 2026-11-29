# CROWD GUESS — Session Handoff / Project Memory

> Update this file at the end of each substantial work session. This is the continuity checkpoint for future conversations and contributors.

## Project identity
- Repository: `satishjogi/hahamoments-crowd-guess`
- Product/site: Hahamoments.com
- Working game name: CROWD GUESS
- Current stage: product documentation updated; frontend implementation has not yet been verified/started in this repository.

## Original intention — preserve this
Create a highly shareable, browser-first social prediction game. Players choose which answer they think most people will select, then see the crowd distribution and their prediction score. It should feel like a polished, immersive, art-directed game world—not a generic quiz site. Guest play is default and instant. Friends can challenge each other through links and play asynchronously without signup. Daily play, streaks, scorecards, friend challenges and private leagues form the retention and viral loop. Monetization comes later through tasteful ads, premium features and sponsored interactive challenges.

## Decisions confirmed
- Core mechanic: predict the most popular crowd answer, not standard factual trivia.
- Daily mode: around five questions per challenge.
- Friend-to-friend challenges: core feature; shareable unique links; async guest play.
- Group challenge and private weekly league: planned modes.
- Guest-first: no mandatory signup; anonymous identity; optional account linking later.
- **Visual direction:** one cohesive, original illustrated game world across home, question, crowd reveal and results. Broad inspiration from Krillion's cohesive art direction is acceptable, but all CROWD GUESS artwork, layouts, typography, characters, interface and motifs must be original.
- **Visual consistency is mandatory:** same illustration/rendering style, environment language, palette, lighting, typography, component geometry, icon style and motion language across all screens. Gameplay can simplify the composition for readability but must still look like the same world. Do not mix unrelated styles screen-to-screen.
- The world concept is intentionally open for creative development; do not prematurely lock it to an ocean, space, jungle or other theme without a deliberate design decision.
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
- The repository remains documentation-first. No application code, deployment integration, Supabase project, CI workflow or production hosting has been verified as implemented.

## Next recommended actions
1. Review and approve one original master art direction and visual reference board for CROWD GUESS.
2. Define design tokens and reusable components from that master direction before designing individual screens.
3. Scaffold the React + TypeScript + Vite + Tailwind frontend.
4. Build the home/entry experience and one playable question using mock/local data.
5. Extend the same visual system to crowd reveal and results; check all four screens side-by-side for consistency.
6. Build the five-question daily challenge flow with mock data, then connect Supabase.
7. Define and test the score formula and minimum crowd sample handling.
8. Implement anonymous guest auth and secure server-side answer submission.
9. Add friend challenge links, migrations, RLS policies, tests and deployment workflows.
10. Verify Hostinger and Supabase setup before production deployment.

## Open decisions
- Final brand/logo and whether CROWD GUESS remains the name.
- Final original world theme and master artwork; do not infer this from the Krillion reference.
- Exact palette and typography, to be set in the master design system.
- Scoring formula and minimum crowd sample for percentile/results.
- Daily reset timezone.
- Question taxonomy and ongoing regional balance measured against actual audience data.
- Challenge expiry, rematch and group size.
- Account-linking UX.
- Analytics/privacy/consent.
- Production plan and deploy configuration.

## Session update — 2026-11-29
- Updated `docs/PRODUCT_VISION.md` with a single original illustrated-world art direction, strict cross-screen consistency rules, globally balanced question strategy and optional category selection.
- Updated `AGENTS.md` with implementation guardrails to keep all screens visually coherent and content internationally balanced.
- Updated this handoff to record the confirmed decisions and next implementation steps.
- No frontend code was created or changed in this documentation update.
- Tests: documentation-only change; no application tests run.
- Next exact task: establish an original master art direction and design tokens, then scaffold the frontend. Keep the exact visual style open until the master direction is deliberately approved.
