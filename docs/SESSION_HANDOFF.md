# CROWD GUESS — Session Handoff / Project Memory

> Update this file at the end of each substantial work session. This is the continuity checkpoint for future conversations and contributors.

## Project identity
- Repository: `satishjogi/hahamoments-crowd-guess`
- Product/site: Hahamoments.com
- Working game name: CROWD GUESS
- Current stage: project repository and product documentation initialized; implementation has not yet been verified/started in this repository.

## Original intention — preserve this
Create a highly shareable, browser-first social prediction game. Players choose which answer they think most people will select, then see the crowd distribution and their prediction score. It should feel like a premium, immersive indie game with beautiful graphics and satisfying animated reveals—not a generic quiz site.

Guest play is default and instant. Friends must be able to challenge each other with links and play asynchronously without signup. Daily play, streaks, scorecards, friend challenges and private leagues form the retention and viral loop. Monetization comes later through tasteful ads, premium features and sponsored interactive challenges.

## Decisions already discussed
- Core mechanic: predict the most popular crowd answer, not standard factual trivia.
- Daily mode: around five questions per challenge.
- Friend-to-friend challenges: core feature; shareable unique links; async guest play.
- Group challenge and private weekly league: planned modes.
- Guest-first: no mandatory signup; anonymous identity; optional account linking later.
- Visual identity: dark midnight/indigo atmosphere, violet/cyan/amber accents, floating glass answer cards, atmospheric particles, luminous Crowd Orb, rank emblems and challenge portals.
- Signature interaction: animated Crowd Reveal with particles gathering, leading answer lighting up, percentages/counts and score reveal.
- Graphics should be immersive but mobile-fast; reduced-motion support; optional sound muted by default.
- Preferred frontend: React + TypeScript + Vite + Tailwind.
- Animation/graphics: Framer Motion + PixiJS for 2D effects; avoid full 3D unless justified.
- Backend: Supabase PostgreSQL, anonymous auth, Edge Functions and RLS.
- Hosting: GitHub is source of truth; Hostinger Business is preferred frontend host; Supabase runs backend. GitHub Pages is not selected for commercial production hosting.
- Avoid live multiplayer and expensive AI calls for MVP.
- Server must validate answers and calculate scores.
- Monetization is deferred until engagement and sharing are validated.

## Current repository status
- Repository was created by the owner on 2026-11-29.
- At documentation initialization, root contained only a short README.
- Documentation added: `README.md`, `AGENTS.md`, `docs/PRODUCT_VISION.md`, `docs/TECHNICAL_PLAN.md`, `docs/SESSION_HANDOFF.md`.
- No application code, deployment integration, Supabase project, CI workflow or production hosting has been verified yet.

## Next recommended actions
1. Confirm docs are present in the default branch.
2. Start frontend scaffold (React + TypeScript + Vite + Tailwind).
3. Create visual design tokens and responsive immersive shell.
4. Build home/entry experience and one playable question interaction.
5. Implement daily challenge flow with mock/local data first, then connect Supabase.
6. Design/validate score formula and sample-size handling.
7. Implement anonymous guest auth and secure server-side answer submission.
8. Add friend challenge link flow and result comparison.
9. Add migrations, RLS policies, tests and deployment workflows.
10. Verify Hostinger and Supabase setup before production deployment.

## Open decisions to revisit
- Final brand/logo and whether CROWD GUESS remains the name.
- URL structure under Hahamoments.com.
- Scoring formula and minimum crowd sample for percentile/results.
- Daily reset timezone.
- Challenge expiry, rematch and group size.
- Account-linking UX.
- Analytics/privacy/consent.
- Production plan and deploy configuration.

## Session update template
At each handoff, append/update:
- Date:
- Branch/commit:
- What changed:
- What was tested and result:
- Current blockers:
- Next exact task:
- Decisions changed (and why):
