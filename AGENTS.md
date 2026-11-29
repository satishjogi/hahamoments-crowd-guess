# AI / Contributor Instructions — CROWD GUESS

Before making changes, read:
1. `README.md`
2. `docs/PRODUCT_VISION.md`
3. `docs/TECHNICAL_PLAN.md`
4. `docs/FILE_STRUCTURE.md`
5. `docs/SESSION_HANDOFF.md`

## Preserve the original intention

CROWD GUESS is an immersive, browser-first social prediction game for Hahamoments.com. Players predict what the crowd will choose, then experience a satisfying animated crowd reveal. The game must be guest-first and support asynchronous friend-to-friend challenges through shareable links.

Do not quietly turn this into:
- A generic trivia quiz.
- A plain form/dashboard with decorative gradients.
- A signup-gated game.
- A real-time multiplayer product with unnecessary infrastructure.
- A product that depends on expensive AI calls for every round.

## Product priorities

1. Fun, clarity and a strong first-play experience.
2. Immersive, premium visual identity and signature Crowd Reveal.
3. Fast mobile performance and accessibility.
4. Guest play and friend challenge viral loop.
5. Fair server-validated scoring and secure data access.
6. Low operating cost and maintainable architecture.
7. Monetization only after retention/sharing validation.

## Design/implementation standards

- Mobile-first responsive layout.
- Use React + TypeScript + Vite; Tailwind for styling.
- Framer Motion for UI motion; PixiJS for performant 2D scene effects when appropriate.
- Keep semantic text and controls accessible outside canvas graphics.
- Support reduced motion, keyboard use and visible focus.
- Avoid unnecessary dependencies and oversized assets.
- Keep effects beautiful but short; do not delay answering.
- Backend is Supabase Postgres/Auth/Edge Functions unless an explicit decision changes this.
- Never put service-role keys, private tokens or secrets in client bundles or Git.
- Server validates answers, challenge access and scoring.
- Use migrations for schema changes and RLS for exposed tables.

## Repository organization

Follow `docs/FILE_STRUCTURE.md`. Keep product features modular under `frontend/src/features/`, graphics and PixiJS scenes under `frontend/src/graphics/`, trusted backend operations under `supabase/functions/`, and all database changes in `supabase/migrations/`. Do not place the whole application in a single component or mix privileged backend code into the frontend.

The documented tree is the target organization; placeholder README files do not mean the application scaffold has already been implemented.

## Working protocol

- Inspect current files and repository state before editing; preserve existing work.
- Make small, coherent changes and explain assumptions.
- Do not claim a feature, deployment, test or integration works unless it was actually verified.
- If product decisions are unresolved, record them in `docs/SESSION_HANDOFF.md` or the appropriate document rather than inventing certainty.
- Update documentation when decisions change.
- At the end of a work session, update `docs/SESSION_HANDOFF.md` with completed work, current state, next steps, open questions and relevant commit/branch.
- Keep secrets out of examples; use placeholders in `.env.example`.
