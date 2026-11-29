# HAHAMOMENTS — Product Vision & Design Brief

> This document is the canonical product-intent reference. Read it before making product, design, or architecture decisions.

## The idea

Hahamoments is a browser-first social prediction game for **Hahamoments.com**. Players are not trying to know the objectively correct answer; they try to predict **which answer most people will choose**. The fun comes from understanding people, surprising crowd results, friendly competition, and the reveal.

Working title: **CROWD GUESS**. Treat the name as provisional until branding is finalized.

## Product ambition

Build a polished, highly shareable, repeat-play game that:
- Can be understood in about five seconds.
- Starts instantly in a mobile browser without app installation or mandatory registration.
- Has a satisfying round loop of roughly 30–90 seconds.
- Gives players a reason to return daily.
- Makes inviting friends feel like a challenge, not an advertisement.
- Can grow into a sustainable business through tasteful monetization.
- Has low marginal infrastructure/content costs and avoids unnecessary complexity.

The business asset is more than the code: it is the recognizable game brand, audience, tested question library, accumulated crowd-response data, challenge network, and sponsor-friendly interactive format.

## Core gameplay

### Daily Challenge
- A daily set of approximately five questions.
- Questions use relatable, funny, surprising, preference-based or situational prompts.
- Each question has a small set of clear answer options, ideally with strong visual treatment.
- Player chooses the option they believe will be most popular.
- Reveal crowd distribution and how well the player predicted it.
- End with total score, streak, personal best and (when statistically meaningful) percentile.

### Scoring principle
Reward accurate prediction of the crowd, not factual knowledge. The exact scoring formula is a design task and must be tested for fairness, clarity, and resistance to exploiting low-sample results. Server calculates and validates scores; never trust a score supplied by the browser.

## Viral/social modes

1. **Friend Challenge:** a player creates a challenge and shares a unique link (WhatsApp-friendly, but platform-agnostic). A friend opens it and plays as a guest. Both complete the same question set and compare scores.
2. **Group Challenge:** invite multiple friends to play asynchronously within a defined time window.
3. **Private League:** friends compete over a week with a shared leaderboard and weekly winner.
4. **Global Daily:** common daily questions and an optional global leaderboard.

Friend-to-friend asynchronous play is a core feature, not a later afterthought. No live multiplayer server is required for MVP.

## Guest-first identity

- Guest play is the default and must not be blocked by signup.
- Create an anonymous player identity/session so scores, challenge participation and streaks can be associated with a player.
- Offer optional account linking later to preserve progress across devices.
- Clearly explain that an unlinked guest may lose access after clearing browser data or changing devices.
- Avoid asking for unnecessary personal information. Display names/avatars should be optional and moderation/privacy-conscious.

## Visual identity and art direction

### Core direction: approved floating illustrated world

CROWD GUESS uses a cohesive, original floating-island world at purple twilight, rendered as a polished, stylized illustrated 3D environment. The approved concept includes suspended rocky islands, domed structures, bridges, crystals, unusual plants, soft mist and a deep indigo sky, with violet/purple atmosphere, cyan accents and warm peach/pink/orange light.

A small, friendly scarf-wearing robot mascot is approved as a recurring character and part of the game's identity. A luminous Crowd Orb, orbital rings and star-like motifs connect the world to the crowd-prediction mechanic. The mascot should guide and react briefly without competing with gameplay.

The generated master artwork is the current direction-setting reference, not a final production asset pack or locked final logo. Exact fonts, sampled colour values, logo files and production assets remain to be finalized in `docs/ART_DIRECTION.md`.

The visual direction is **immersive, playful, polished and illustration-led**. It should feel like entering one imaginative world, not a conventional quiz website with unrelated graphics added to each screen. Treat the supplied Krillion reference only as broad inspiration for cohesive game presentation; create original CROWD GUESS artwork, layouts, typography, interface, characters and world. Do not copy Krillion's layouts, assets, illustrations, branding, copy or distinctive design details.

### Non-negotiable consistency across all screens

Home, question, crowd reveal and results are four moments within the **same world**. They must never look like four separately designed products.

Maintain the same:
- Illustration technique, rendering style, level of detail and visual texture.
- World/environment language, lighting logic, depth and atmosphere.
- Core colour palette and accent-colour rules.
- Typography family, scale hierarchy and writing personality.
- Card geometry, corner radii, button treatment, icon style and spacing system.
- Character design and recurring visual motifs, where characters are used.
- Motion language, transition timing and interaction feedback.

The environment may become quieter or less detailed behind gameplay so questions remain easy to read, but it must still look unmistakably like the same world. Do not switch between unrelated photographic, flat-vector, glossy 3D, generic neon sci-fi or other art styles from screen to screen.

### Screen-by-screen application of the same system

1. **Home / entry:** establish the world and make the daily challenge the clear focal point.
2. **Question / gameplay:** retain the same world, palette and illustration language; simplify the composition and keep question text and answer choices highly legible.
3. **Crowd reveal:** animate elements already belonging to that world to express the crowd distribution. This is the signature moment, not an excuse to introduce a new visual style.
4. **Results / sharing:** use the same typography, colours, motifs and panel system. Make score, percentile, streak and invitation clear and shareable.

### Design principles

- Strong, expressive typography and clear visual hierarchy.
- Distinctive environmental artwork with a consistent illustration language.
- A restrained interface: the world provides atmosphere; gameplay remains simple.
- Reusable visual motifs for collective opinion, predictions, achievements and challenges.
- Generous spacing and readable answer cards, especially on mobile.
- Visual personality without excessive decoration, clutter or constant effects.
- Avoid generic dashboard styling, stock imagery and unrelated decorative graphics.

### Signature moment: Crowd Reveal

After submitting an answer, briefly build anticipation, then reveal the crowd distribution using the established visual language. The leading answer becomes visually prominent; percentages animate in; the player's prediction accuracy and points appear. The reveal should be satisfying, understandable and shareable while remaining consistent with the same world and art direction used throughout the game.

### Motion, sound and performance

- Use polished transitions, responsive card selection, subtle environmental movement and satisfying result feedback.
- Motion should clarify state changes, not distract from answering.
- Keep transitions short (generally around 200–500 ms); never make players wait through long cinematic sequences.
- Sound effects are optional and muted by default.
- Support reduced motion and a lower-effects mode.
- Mobile-first and responsive; playable on ordinary phones.
- Prefer optimized WebP/AVIF artwork, lazy loading, sensible particle caps and quality scaling.
- Use efficient 2D rendering (PixiJS) for focused effects where it adds value; do not introduce a full 3D engine without evidence it is needed.
- Core gameplay must remain usable if graphics effects fail or are reduced.
- Immersion must not compromise accessibility, speed, readability or battery.

## Question strategy: globally relatable, regionally balanced

CROWD GUESS should not assume that the average player is American or that one country's popular culture represents the world. The shared daily challenge should be welcoming to players across Asia and other regions.

- Build a balanced question library across global/common experiences and regional cultures.
- Avoid an excessive concentration of US-specific celebrities, sports, brands, slang, television or local references.
- Include Asian and Southeast Asian culture naturally, alongside Europe, the Americas, Africa, the Middle East and other regions where relevant.
- Prefer questions about preferences, habits, food, travel, entertainment and everyday situations that can be understood without specialist local knowledge.
- Use regional references intentionally and label/tag them so daily sets can be balanced.
- Do not assume every Asian player shares the same culture or familiarity; Asia is diverse.
- Internally tag questions by category, geographic/cultural relevance, difficulty, language, date sensitivity and expected familiarity.
- Optional category selection may be offered, but the default Daily Challenge should remain a shared, automatically balanced set so crowd data is not fragmented.
- Regional crowd comparisons can be introduced later, only when each group has a sufficiently large and representative sample.

Initial editorial balance targets may be used as a starting point, not rigid quotas: roughly 40% broadly relatable/global prompts, 30% Asia and other regional perspectives, and 30% a mix of other international perspectives. Review actual audience and response data before treating these as fixed proportions.

## Categories and personalization

Offer categories as an optional way to explore focused play, not a required setup step. Potential categories include Food & Culture, Travel & Places, Entertainment, Sports, Technology, Lifestyle, World & Geography, and Random & Fun.

The default daily challenge remains curated and mixed. Category-specific modes should be added only when there is enough content and participation to support meaningful crowd results.

## Monetization — later, not at launch

Validate retention and organic sharing before adding monetization.

Potential sequence:
1. **Ads:** restrained display placements between rounds/results; never obstruct answering. Optional rewarded ads only if they add genuine optional value.
2. **Premium:** cosmetic themes, exclusive question packs, detailed stats, custom challenges and private league features.
3. **Sponsored challenges:** brands sponsor a themed interactive challenge (e.g. travel, food, lifestyle), not merely a banner impression.

Do not paywall the first play or core friend challenge. Avoid manipulative dark patterns, gambling-like mechanics, paid random rewards, or monetization that damages trust.

## Product success metrics

Prioritize:
- Challenge completion rate.
- Share/invite rate after results.
- Invite-link open-to-play conversion.
- Friend challenge completion and rematch rate.
- Day 1 / Day 7 retention and daily return rate.
- Cost per active player and infrastructure cost.
- Question quality, crowd sample size and report/feedback rate.

The first key growth metric is the percentage of players who finish a challenge and bring another person into the game. Revenue and registrations are secondary before the core loop proves itself.

## MVP scope

Build in this order:
1. Beautiful responsive shell and cohesive illustrated home/entry screen.
2. Guest session and daily challenge flow.
3. Five-question set, answer selection, crowd reveal and server-validated score.
4. Results screen with score, streak and shareable result card.
5. Unique friend challenge links and asynchronous guest play.
6. Basic question/content admin workflow and abuse/rate limits.
7. Simple leaderboard and private league after core friend challenge is stable.

Do not start with complex realtime multiplayer, a huge level system, an expensive AI question-generation dependency, or an elaborate virtual economy.

## Product principles / non-negotiables

- Guest-first; signup is optional.
- Friend challenges are a core viral loop.
- One consistent, original illustrated world across every screen.
- Global question balance; do not default to US-centric assumptions.
- Shared daily challenge first; category choice remains optional.
- Immersive graphics must support gameplay, not compete with it.
- Fast, mobile-first and accessible.
- Crowd prediction, not standard trivia, is the core mechanic.
- Server owns scoring and trusted game state.
- Keep operating costs low and architecture understandable.
- Build for Hahamoments.com as a standalone branded game experience. Hahamoments is the public-facing product name; do not label the game CROWD GUESS.
- If a future idea conflicts with this vision, explain the trade-off before changing direction.


## Brand decision — 2026-11-29

- Official public-facing brand and game name: **Hahamoments**.
- Tagline: **“What does the crowd think?”**
- “Daily Challenge” is the primary game mode/action label.
- “Crowd prediction” describes the mechanic; “Crowd Guess” is retired as the public product name.
- Keep the existing GitHub repository slug for continuity unless a later explicit rename is requested.
- Logo artwork is not final. Use a clean Hahamoments wordmark treatment in the frontend until production logo assets are approved.

## Frontend implementation direction

Build the real responsive React interface before final production artwork. The first implementation uses reusable CSS atmosphere, mascot and Crowd Orb components as replaceable visual placeholders. Keep content, controls and data visualizations as semantic UI. The four core routes/states are Home, Question, Crowd Reveal and Results. Initial gameplay may use local mock data only; clearly label Supabase, persistence, real crowd data and server-validated scoring as future integrations until implemented.
