# CROWD GUESS — Product Vision & Design Brief

> This document is the canonical product-intent reference. Read it before making product, design, or architecture decisions.

## The idea

CROWD GUESS is a browser-first social prediction game for **Hahamoments.com**. Players are not trying to know the objectively correct answer; they try to predict **which answer most people will choose**. The fun comes from understanding people, surprising crowd results, friendly competition, and the reveal.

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

### Viral/social modes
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

## Immersive visual direction

The game should feel like entering a small, beautifully designed game world—not a generic quiz form or dashboard.

### Art direction
- Premium indie-game / social-experiment atmosphere.
- Dark midnight, indigo and deep navy environments.
- Violet, cyan and warm amber accents used with restraint.
- Atmospheric gradients, subtle depth, luminous particles, light trails and glass-like floating answer cards.
- Bold, expressive typography and clear visual hierarchy.
- Distinctive reusable visual motifs:
  - **Crowd Orb:** represents collective opinion and powers the reveal.
  - **Prediction Crystals:** represent player predictions/earned points.
  - **Rank Emblems:** represent streaks and achievements.
  - **Challenge Portals:** visually enter daily, friend and league modes.

### Signature moment: Crowd Reveal
After submitting an answer, briefly build anticipation, then animate the crowd distribution. Particles gather around options; the leading answer gains light/energy; percentages count in; the player's prediction accuracy and points appear. This should be the most memorable, satisfying and shareable moment.

### Motion and sound
- Use polished transitions, responsive card selection, ambient movement and satisfying result feedback.
- Sound effects are optional and muted by default.
- Keep transitions short (generally around 200–500 ms); never make players wait through long cinematic sequences to answer.
- Support reduced motion and provide a lower-effects mode.

### Performance guardrails
- Mobile-first and responsive; playable on ordinary phones.
- Prefer efficient 2D rendering (PixiJS) for particles/scene effects rather than introducing a full 3D engine without evidence it is needed.
- Use optimized WebP/AVIF assets, lazy loading, sensible particle caps and quality scaling.
- Keep core gameplay usable if graphics effects fail or are reduced.
- Immersion must not compromise accessibility, speed, readability or battery.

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
1. Beautiful responsive shell and immersive home/entry screen.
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
- Immersive graphics are a defining differentiator, not decoration to be postponed indefinitely.
- Fast, mobile-first and accessible.
- Crowd prediction, not standard trivia, is the core mechanic.
- Server owns scoring and trusted game state.
- Keep operating costs low and architecture understandable.
- Build for Hahamoments.com as a standalone branded game experience.
- If a future idea conflicts with this vision, explain the trade-off before changing direction.
