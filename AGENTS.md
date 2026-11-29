# AI / Contributor Instructions — HAHAMOMENTS

Before making changes, read:
1. `README.md`
2. `docs/PRODUCT_VISION.md`
3. `docs/TECHNICAL_PLAN.md`
4. `docs/FILE_STRUCTURE.md`
5. `docs/SESSION_HANDOFF.md`

## Preserve the original intention

Hahamoments is an immersive, browser-first social prediction game for Hahamoments.com. Players predict what the crowd will choose, then experience a satisfying animated crowd reveal. The game must be guest-first and support asynchronous friend-to-friend challenges through shareable links.

Do not quietly turn this into:
- A generic trivia quiz.
- A plain form/dashboard with decorative gradients.
- A signup-gated game.
- A real-time multiplayer product with unnecessary infrastructure.
- A product that depends on expensive AI calls for every round.

## Product priorities

1. Fun, clarity and a strong first-play experience.
2. One cohesive, original illustrated world across the complete game.
3. Fast mobile performance and accessibility.
4. Guest play and friend challenge viral loop.
5. Fair server-validated scoring and secure data access.
6. Globally balanced questions rather than a US-default content perspective.
7. Low operating cost and maintainable architecture.
8. Monetization only after retention/sharing validation.

## Design/implementation standards

- Mobile-first responsive layout.
- Use React + TypeScript + Vite; Tailwind for styling.
- Framer Motion for UI motion; PixiJS for performant 2D scene effects when appropriate.
- Treat the supplied Krillion site as broad inspiration for cohesive, art-directed game presentation only. Create original CROWD GUESS artwork, layouts, typography, interface, characters and visual motifs; do not copy its assets or distinctive design.
- Follow `docs/ART_DIRECTION.md` as the canonical visual art bible. The approved direction is a stylized illustrated 3D floating-island world at purple twilight, with a friendly scarf-wearing robot mascot and a recurring luminous Crowd Orb motif.
- Establish one visual design system before implementing individual screens. Home, questions, crowd reveal and results must use the same illustration/rendering style, world, palette, typography, component geometry, icon style and motion language. Do not treat the mascot as optional decoration or redesign it independently per screen.
- Gameplay screens may use quieter compositions for readability, but must remain recognizably part of the same world.
- Never mix unrelated photo, flat-vector, 3D, neon sci-fi or illustration styles between screens.
- The environment creates atmosphere; gameplay stays simple, legible and fast.
- Keep semantic text and controls accessible outside canvas graphics.
- Support reduced motion, keyboard use and visible focus.
- Avoid unnecessary dependencies and oversized assets.
- Keep effects beautiful but short; do not delay answering.
- Backend is Supabase Postgres/Auth/Edge Functions unless an explicit decision changes this.
- Never put service-role keys, private tokens or secrets in client bundles or Git.
- Server validates answers, challenge access and scoring.
- Use migrations for schema changes and RLS for exposed tables.

## Content standards

- Do not assume the audience is primarily American.
- Build daily sets from globally relatable and geographically diverse prompts; include Asian and Southeast Asian perspectives without treating Asia as culturally uniform.
- Avoid excessive US-specific celebrities, brands, sports, slang and entertainment references.
- Tag questions by category, geographic/cultural relevance, difficulty, language and date sensitivity.
- Keep category selection optional; preserve a shared, mixed daily challenge by default to protect comparable crowd data.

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


## Brand rule

The official public-facing game brand is **Hahamoments** and the tagline is **“What does the crowd think?”** Do not reintroduce CROWD GUESS as the game title. The existing repository slug is retained for continuity. Build the frontend before final production artwork, using replaceable CSS-based atmosphere/mascot/orb placeholders while preserving the approved deep-violet floating-island art direction.
