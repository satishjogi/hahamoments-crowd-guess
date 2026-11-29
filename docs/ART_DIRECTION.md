# HAHAMOMENTS — Master Art Direction & Visual Art Bible

> Canonical visual reference for the game's world, mascot and interface. This document records the approved concept direction; exact production assets, logo files, typography and measured design tokens still need to be created and validated.

## 1. Approved master concept

The approved direction is a **playful floating-island world at purple twilight**, rendered as a polished, stylized illustrated 3D environment. The world includes suspended rocky islands, small domed structures, bridges, crystals, unusual plants, soft mist and a deep indigo sky. Warm light sources and luminous accents create a welcoming sense of discovery.

The first master artwork concept also includes:
- A small, friendly robot mascot with a scarf, used as a recurring character.
- A luminous **Crowd Orb**, representing the collective opinion of players.
- Orbital rings and small star-like motifs that connect the world to the prediction mechanic.
- A palette led by indigo, violet and purple, balanced with cyan/teal highlights and warm peach, pink and orange light.
- Cream/light text and surfaces where strong contrast is needed.

The user has approved this floating-world direction **with the mascot**. This is the current visual direction for design and prototyping. The generated concept is a direction-setting reference, not a final production asset pack or a locked final logo.

## 2. World and mood

The world should feel:
- Curious, optimistic, playful and welcoming.
- Imaginative and slightly magical, with a subtle technology/fantasy character.
- Premium and carefully art-directed rather than childish or cluttered.
- Atmospheric in the environment, but calm around gameplay content.

Use floating islands and connected structures as recurring environmental language. The setting can vary between screens (a different island, platform or vista), but it must read as the same world with consistent materials, lighting, scale and rendering.

Do not introduce ocean/underwater, realistic photography, unrelated flat-vector scenes, generic neon cyberpunk or a separate visual universe for any screen. Do not imitate Krillion's specific artwork, layouts, characters, branding or distinctive details; it is only a broad reference for cohesive game presentation.

## 3. Mascot

The mascot is a small, friendly robot with a scarf. It should be:
- Expressive through simple pose, head angle, eye/display expression and small gestures.
- Approachable and clever, never aggressive, sarcastic or overly babyish.
- Recognizable by a consistent silhouette, proportions, face/display, scarf and material treatment.
- Used as a guide and emotional companion, not as a distraction from questions.

Potential roles:
- Welcome players on the home screen.
- Give a subtle cue when a question is ready or an answer is selected.
- React briefly to the Crowd Reveal.
- Celebrate results, streaks and friend challenges.

Keep reactions short and purposeful. The mascot must never obscure question text, answer choices, scores or accessibility controls. Do not invent multiple competing mascot designs. Create a character sheet before production animation, covering front/three-quarter/side views, core expressions, neutral pose and a small set of reusable gestures. The scarf colour and exact mechanical details should be sampled from the approved master artwork rather than guessed independently.

## 4. Signature motif: the Crowd Orb

The Crowd Orb is the visual metaphor for many individual opinions forming one crowd result. It should recur consistently in:
- Home: as a distant focal landmark or small interactive emblem.
- Question: as a restrained status/anticipation cue.
- Reveal: as the main visual anchor for the crowd distribution.
- Results: as a compact badge or graphic supporting the player's outcome.

The Orb may use rings, dots, particles or segmented arcs to represent response proportions. These are data visualizations, so labels and percentages must remain available as real text and must not rely on colour alone.

## 5. Palette and materials

Use the master artwork as the source for final sampled colour values. The current palette families are:
- **World base:** deep indigo, midnight blue and layered violet.
- **Primary atmosphere:** purple and lavender.
- **Cool accent:** cyan/teal glow, used sparingly for interaction and crowd energy.
- **Warm accent:** peach, coral, soft pink and amber/orange for light, highlights and celebration.
- **Readable surfaces/text:** warm cream, pale lavender and high-contrast dark ink.

Materials should feel softly stylized: painted rock, luminous glass/crystal, matte architectural surfaces, subtle metallic robot details and atmospheric haze. Avoid excessive bloom, hard chrome, noisy textures or constant particle effects.

Exact HEX values, gradients and contrast pairs are **not yet finalized**. Extract them from the approved source artwork and verify WCAG contrast for all functional text and controls before implementation.

## 6. Rendering and composition

- Use one consistent stylized 3D illustration/rendering technique with soft, intentional lighting and layered depth.
- Maintain consistent perspective, object scale, edge softness, texture density and shadow logic.
- Compose environmental art as a backdrop or framing device; preserve a clean, high-contrast gameplay area.
- Keep key text and controls in the DOM, not baked into background artwork.
- Prepare separate, optimized foreground/background layers only where parallax or subtle movement materially improves the experience.
- Keep the mascot and Crowd Orb as reusable assets with transparent backgrounds where appropriate.

## 7. Interface language

The UI should feel like designed objects within this world, without pretending every control is a physical 3D object.

- Use rounded, confident card geometry with consistent corner radii.
- Use a restrained mix of dark translucent panels and warm light surfaces; choose based on readability and maintain the same rules across screens.
- Buttons need clear hierarchy, strong labels, tactile pressed/selected states and visible keyboard focus.
- Answer cards should be large, easy to scan and easy to tap on mobile.
- Icons should share one consistent family and stroke/weight treatment.
- Use generous spacing and a simple type scale; avoid tiny decorative labels and dense dashboard layouts.
- Typography should be expressive for headlines and highly legible for questions, answer labels, scores and percentages. Final font choices remain open until licensing, language coverage and performance are checked.

## 8. Screen application

All four core screens are locations and moments in the same floating world.

### Home
Establish the floating-island world quickly. The daily challenge is the dominant action. The mascot can welcome the player, and the Crowd Orb can act as a recognizable distant landmark or motif. Do not bury the play button in environmental decoration.

### Question
Keep the same palette, lighting and visual language, but quiet the background. The question and answer cards own the hierarchy. The mascot may offer a small contextual reaction, but should not compete with the prompt.

### Crowd Reveal
This is the signature moment. Use the Crowd Orb and its rings/segments to reveal the crowd distribution. Animate the leading choice and percentages with a short, understandable sequence. Provide clear text labels, counts/percentages and the player's prediction outcome. Never make the player wait through a long cinematic.

### Results
Use the same panel, typography, mascot and motif language. Make total score, streak, percentile (only when sample size supports it) and sharing action immediately clear. The result card should remain legible when shared as an image.

## 9. Motion and sound

- Motion should feel buoyant, smooth and intentional, not hyperactive.
- Use short transitions, generally 200–500 ms for interface state changes.
- Environmental movement should be subtle and nonessential.
- Mascot gestures should be brief, reusable and skippable.
- Crowd Reveal may use a slightly longer staged reveal, but never delay access to the result.
- Respect reduced-motion preferences with static or near-static alternatives.
- Sound is optional and muted by default; never communicate essential information through sound alone.

## 10. Responsive, accessibility and performance rules

- Mobile-first composition; test narrow phones before desktop polish.
- Keep controls comfortably tappable and preserve visible focus and keyboard operation.
- Maintain readable contrast over all backgrounds; use solid or sufficiently opaque panels where necessary.
- Provide text equivalents for crowd charts and result graphics.
- Keep semantic content and controls accessible outside PixiJS/canvas rendering.
- Lazy-load large environmental art and use optimized WebP/AVIF variants where supported.
- Cap particles and parallax; provide a low-effects mode and reduced-motion support.
- The game must remain fully playable if decorative graphics fail to load.
- Avoid full 3D runtime rendering unless a demonstrated need outweighs its performance and maintenance cost. Use optimized artwork and focused 2D effects where practical.

## 11. Asset production checklist

Before the visual system is considered production-ready, create:
1. Final master key art at desktop and mobile crops.
2. Mascot character sheet and expression/gesture set.
3. Crowd Orb asset and data-state variations.
4. Environment/background layers for Home, Question, Reveal and Results.
5. Logo lockups and responsive logo variants.
6. UI component states: default, hover, focus, pressed, selected, disabled and feedback.
7. A measured colour palette, typography scale, spacing scale, radii and shadow/elevation rules.
8. Exported responsive image formats and a documented asset naming scheme.

## 12. Approval status

- Floating illustrated world: **approved as the current art direction**.
- Robot mascot: **approved as a recurring character**.
- Crowd Orb and floating-island motifs: part of the approved concept direction.
- Final logo artwork, font selection, exact HEX tokens, production asset files and animation sheets: **not yet finalized**.
- The generated master concept is a visual reference; it has not yet been committed as a repository asset.


## 13. Concept board — 2026-11-29

A combined Hahamoments concept board was generated in the conversation and accepted by the user as a suitable next visual reference. It brings together:
- The floating-island twilight world and CROWD GUESS brand presentation.
- The scarf-wearing robot mascot shown in multiple expressions and gestures.
- A palette/key-elements panel featuring the Crowd Orb, floating islands and portal motifs.
- Four mobile screen explorations: Home, Question, Crowd Reveal and Results.

Treat this board as an **approved exploratory reference**, not a pixel-perfect specification. It is useful for composition, atmosphere and seeing the four screens together. Some details (including exact colour values, final logo, typography, mascot construction and UI measurements) remain provisional and must be reconciled against the master art direction before production.

The mascot must remain recognizably consistent across all poses: same body proportions, head/display, face treatment, scarf silhouette and materials. Do not copy incidental inaccuracies or garbled microcopy from generated artwork. All screen text, data and controls must be implemented as real accessible UI.

The concept board image was generated during the 2026-11-29 conversation. **It has not been uploaded to this repository yet**; this document preserves its design decisions and status, but does not replace storing the actual image asset.


## 14. Brand alignment and frontend-first implementation — 2026-11-29

The public-facing product and game name is **Hahamoments**, matching Hahamoments.com. The tagline is **“What does the crowd think?”** Do not use CROWD GUESS as the game title or logo. Crowd prediction remains the mechanic and the Crowd Orb remains a visual motif; the orb should not force the word “Crowd” into the brand name.

The first frontend pass should restore the original master direction: deep indigo and violet twilight, restrained cyan/teal highlights, warm peach/amber light, atmospheric floating islands and the scarf-wearing robot. Avoid the bright sky-blue, candy-coloured treatment in the exploratory four-screen board. Build interface components so temporary CSS artwork can later be replaced by final optimized illustrations without rewriting gameplay.
