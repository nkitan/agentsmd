---
title: UI Design Catalog, Libraries, Motion, and 3D Assets
description: Researched catalog of UI websites, component libraries, GitHub repos, CSS design rules, 3D asset/CAD tools, visual styles, animations, and OKLCH color themes.
status: accepted
owner: platform
updated: 2026-12-24
tags: [ui, design, motion, libraries, 3d, oklch, animations, components, skills]
source_of_truth_for: [UI reference catalog, CSS craft rules, design types, animation patterns, color themes]
---

# UI Design Catalog, Libraries, Motion, and 3D Assets

Curated reference for frontend engineers and AI coding agents. Use `bun` for JS/TS installs (`bun add`, `bunx shadcn@latest add`) and `uv` for Python audio/speech tools (`uv add`). Always check `docs/UI_AND_TOOLCHAINS.md` for toolchain, bundle, and accessibility defaults before pulling in a library.

> Source list: `ref/UI`. Typos and brand spellings in the scratch list are normalized here: `javier.xyzw/pintr` → `javier.xyz/pintr`, `sebniel.com` → `sebneil.com`, `Paper Cut-out Paper` → `Paper Cut-out`, `Silk page` → `Silk Page`, `Dark More Depth` → `Dark Mode Depth`, `Stringtune` → `StringTune`, `Astrodither` → `AstroDither`, `Smoothy` → `Smooothy`, `Al Particle Simulator` → `AI Particle Simulator`, `Whisper X` → `WhisperX`, `Fitts law` / `Hicks law` / `Postels Law` → standard possessive forms, `Recognition over Recal` → `Recognition over Recall`, `Inlien Validatio` → `Inline Validation`, `Progressive Discolsuser` → `Progressive Disclosure`, `Skeleon Screens` → `Skeleton Screens`, and `Optimistic IO` → `Optimistic UI`.

## Table of Contents

1. [UI Reference Websites & Showcases](#1-ui-reference-websites--showcases)
2. [UI Component Libraries & Registries](#2-ui-component-libraries--registries)
3. [Motion, Physics, Scroll & Audio Libraries](#3-motion-physics-scroll--audio-libraries)
4. [AI Agent Motion & Video Skills](#4-ai-agent-motion--video-skills)
5. [Core CSS & Visual Craft Rules](#5-core-css--visual-craft-rules)
6. [3D Models & Headless Asset Pipeline](#6-3d-models--headless-asset-pipeline)
7. [Visual Design Types](#7-visual-design-types)
8. [Animation Patterns & Recipes](#8-animation-patterns--recipes)
9. [Color Themes (OKLCH Tokens)](#9-color-themes-oklch-tokens)

---

## 1. UI Reference Websites & Showcases

### Interactive Playgrounds & Creative Tools

| Name | URL | Detailed Description & Use Case |
|---|---|---|
| **Pintr** (Javier) | [javier.xyz/pintr](https://javier.xyz/pintr) | Browser tool by Javier (javierbyte) that turns a photo into a single-line, plotter-like drawing and exports clean SVG line art. Useful for generative portraits, pen-plotter aesthetics, and image-to-vector transitions. Open source at `javierbyte/pintr`; the scratch list's `javier.xyzw/pintr` is a typo. |
| **Sift** (Constraint Systems) | [sift.constraint.systems](https://sift.constraint.systems) | Experiment by Grant Custer that slices an image into layered planes and offsets them to create pseudo-3D parallax and optical interference. Useful for hero-image depth, scroll-linked image decomposition, and distorted editorial layouts. |
| **Wayglim** (Sirolius) | [sirolius.com/playground/wayglim](https://sirolius.com/playground/wayglim) | Browser studio for generating, tuning, and exporting smooth WebGL light veils, auroras, and atmospheric gradients. Useful as a reference for hero backgrounds, shader-driven glows, and parameterized visual tools with live preview. |
| **Butter Video** | [butter.video](https://butter.video) | Browser video editor built around composable timeline blocks for motion graphics, kinetic type, 3D, and shader effects, with templates, co-creation, real-time collaboration, and exports up to 60 fps including ProRes. Useful reference for timelines, layer controls, and high-craft product/launch videos. |

### Component Registries, Aggregators & AI Prompt Hubs

| Name | URL | Detailed Description & Use Case |
|---|---|---|
| **21st.dev** | [21st.dev](https://21st.dev) | Registry and marketplace for React/Tailwind/GSAP component blocks designed for AI-assisted frontend work. Use it to discover production-ready sections and install one block at a time through agent workflows instead of adopting a whole framework. |
| **MagicUI** | [magicui.design](https://magicui.design) | Open-source animated React components (`magicuidesign/magicui`) built with Motion and Tailwind, distributed through the `shadcn` registry. Best known for marquees, animated borders, spotlight cards, number tickers, and bento-style landing-page pieces. |
| **Libraries.dev** | [libraries.dev](https://libraries.dev) (companion directory: [devlibraries.com](https://devlibraries.com)) | Curated UI library by Jakub Antalik where each effect ships as an npm component plus a copy-ready prompt for coding agents such as Claude Code, Cursor, and Codex. Includes border beams, orbs, voice visualizers, view transitions, liquid metal, and on-device UI models; the companion directory indexes thousands of open-source components across the ecosystem. |
| **MotionSites** | [motionsites.ai](https://motionsites.ai) | Curated library of AI website prompts, landing-page templates, dashboards, 3D sites, and video hero backgrounds. Useful as a prompt and composition reference for Cursor, Bolt, v0, and similar tools; treat templates as inspiration and verify licensing before reuse. |
| **HorizonX** | [horizonx.so](https://horizonx.so) | Premium subscription library of UI kits, React/Tailwind components, Figma files, textures, shaders, 3D environments, mockups, cursors, and code-export tools for vibe coding. Builder components emphasize React 19, Tailwind CSS 4, Base UI, Motion, keyboard access, and reduced-motion behavior; MCP access is available for agents. |
| **Bencho** | [bencho.dev](https://bencho.dev) | Large interactive React component library focused on tactile micro-interactions: drag/swipe gestures, hold-to-confirm actions, physics sliders, stacked cards, charts, loaders, sound-enabled controls, and confirmation patterns. Useful as an idea catalog and copy-paste source for interactive product UI. |
| **BoardUI** | [boardui.com](https://boardui.com) | React 19 + Tailwind CSS v4 + React Aria design system for dashboards and agentic interfaces, designed in Figma and distributed as source you own through the `boardui` CLI. Includes charts, AI chat/composer/thinking/agent patterns, kanban boards, 400+ tokens, and free plus Pro templates. |
| **beUI** | [beui.dev](https://beui.dev) | Large animated React/Next.js and React Native component collection built with Motion/Framer Motion, Tailwind, Reanimated, and Gesture Handler. Installs through the `shadcn` registry, ships an agent skill, MCP server, and Markdown docs, and covers interaction, chart, sound, icon, and agent-interface components. |
| **Transitions.dev** | [transitions.dev](https://transitions.dev) | Transition library and agent toolset by Jakub Antalik: 66 copy-ready UI transitions for CSS/React, a motion skill, an AI builder, Motion Agent codebase scanner, MCP access, and reduced-motion guidance. Useful as a canonical reference for modal, drawer, toast, tab, tooltip, list, form, and loading-state transitions. |
| **UIArc (Arc UI)** | [uiarc.dev](https://uiarc.dev) | Animated React component and block library for AI-assisted development: 224 components, 110 blocks, and 15 complete app screens built with TSX, CSS modules, and Motion, plus `shadcn` CLI and MCP install flows. Free core plus Pro; useful for dashboards, AI chat, command palettes, data displays, and complete product screens. |
| **Kobra** | [kobra.systems](https://kobra.systems) | Motion-rich React component library distributed through the `shadcn` registry, built on Base UI, Tailwind CSS v4, and Motion with screen-reader-tested, WCAG 2.1 AA-oriented behavior. Offers 120+ components across free and paid tiers as a polished alternative to a stock `shadcn/ui` set. |
| **EvilCharts** | [evilcharts.com](https://evilcharts.com) | Open-source animated chart components for `shadcn/ui`, Tailwind CSS, and Recharts/Apache ECharts (`legions-developer/evilcharts`). Use it for highly designed line, area, bar, and pie charts with tooltips, legends, and theme-aware color configs. |

### Visual & Studio Inspiration References

| Name | URL | Detailed Description & Use |
|---|---|---|
| **Vinora - Vineyard OS** | [vinoraai.wine](https://vinoraai.wine) / [vinoratravel.com](https://vinoratravel.com) | Vineyard and wine-hospitality digital product reference ("Vineyard OS") that combines estate editorial photography, luxury booking/commerce flows, and AI-sommelier concepts. Useful for warm hospitality palettes, wine/restaurant brand systems, and calm dashboards with rich imagery. |
| **mikes.cv** | [mikes.cv](https://mikes.cv) | Personal CV and portfolio of Mike Barton, a software designer and creative technologist. Uses detailed project case studies, React/Three.js motion, and a tight MB Sans/MB Mono type system; useful for engineering-minded personal sites and interactive product case studies. |
| **Studio Loop** | [studioloop.com.br](https://studioloop.com.br) | Brazilian multi-craft studio working across motion, branding, social content, and real-time campaigns for music, entertainment, and consumer brands. Useful for bold typography, kinetic brand systems, and social-first motion language. |
| **General Admission House** | [generaladmission.house](https://generaladmission.house) | Contemporary art gallery and cultural platform in Florida with artist exhibitions, archive, events, and a shop. Useful for gallery/minimal editorial layouts, art-commerce product pages, and restrained use of large imagery and type. |
| **git.garageideas.com** | `git.garageideas.com` | Self-hosted Git/dev portal reference from the scratch list. The host was not reachable during the 2026-12-24 verification pass, so treat visual details as unverified until it is live or a mirror is available. |
| **IMD Day** | [imdday.ch](https://imdday.ch) | Event site for Swiss Interactive Media Design Days in St. Gallen (built by KiloKilo), using experimental 3D panels, bold typography, and event branding. Useful for conference/event sites and unconventional scrolling compositions. |
| **Fiddle.Digital Experiments** | [exp.fiddle.digital](https://exp.fiddle.digital) | `FD.Exp` is Fiddle.Digital's experiments hub for WebGL scenes, dynamic type, interactive cards, cursor effects, and motion R&D. It is also the home of StringTune; useful for advanced scroll/cursor inspiration and production interaction studies. |
| **Seb Neil** | [sebneil.com](https://sebneil.com) | Portfolio of Sébastien Neil, a Paris-based creative lead working across art direction, branding, motion, print, and web for clients such as Rimes, JAB, Galland, and Les Trois Rois. Useful for editorial typography, brand-project storytelling, and playful portfolio navigation. |

---

## 2. UI Component Libraries & Registries

| Library | Website | GitHub Repo | Install / Usage | Detailed Description & Best For |
|---|---|---|---|---|
| **MagicUI** | [magicui.design](https://magicui.design) | [magicuidesign/magicui](https://github.com/magicuidesign/magicui) | `bunx shadcn@latest add @magicui/<component>` | Animated React/Tailwind primitives built on Motion. Spotlight cards, tickers, marquees, animated borders, and section blocks for expressive marketing pages. |
| **Vengeance UI** | — | [Ashutoshx7/VengeanceUI](https://github.com/Ashutoshx7/VengeanceUI) | `shadcn` CLI registry install | Motion-heavy React component and section library aimed at high-impact landing pages, portfolios, and SaaS launch sites. Use individual blocks rather than importing a full kit. |
| **Animate UI** | [animate-ui.com](https://animate-ui.com) | [imskyleen/animate-ui](https://github.com/imskyleen/animate-ui) | `bunx @animate-ui/cli@latest animate all` | Animated drop-in components and primitives for Radix, Base UI, and React Aria. Keeps accessible component structure while adding Motion-based state transitions; install only the pieces you need. |
| **Uiverse** | [uiverse.io](https://uiverse.io) | Community web catalog | Copy-paste pure CSS / Tailwind | Community library of creative CSS and Tailwind elements: buttons, toggles, loaders, checkboxes, cards, and hover effects. Useful for visual ideas, but audit contrast, keyboard behavior, and reduced motion before shipping. |
| **Forge UI** | — | [BZDevelopments/Forge-UI](https://github.com/BZDevelopments/Forge-UI) | Clone / copy TS-first components | TypeScript-first component collection focused on demanding application UI such as high-performance data tables (50k+ rows), forms, uploaders, and productivity surfaces. Use when dashboard density matters more than decorative motion. |
| **UI Lora** | [uilora.com](https://www.uilora.com) | — | Copy / web registry | Registry of animated blocks for Next.js and React Native, covering hero sections, cards, lists, and interactive product UI. Useful for cross-platform motion patterns, with manual verification of dependencies and accessibility. |
| **Craftwork** | [craftwork.design](https://craftwork.design) | Hosted MCP server | Connect Craftwork MCP in agent config | Paid design-asset marketplace with UI kits, Figma templates, icons, illustrations, 3D assets, and mockups, plus MCP access for agents. Use when a project needs licensed visual assets rather than component code. |
| **React Bits** | [reactbits.dev](https://reactbits.dev) | [DavidHDev/react-bits](https://github.com/DavidHDev/react-bits) | Copy or `shadcn` CLI registry | Broad collection of animated React components: split/reveal text, shader and canvas backgrounds, cursor effects, cards, and micro-interactions. Offers multiple implementation variants (CSS, Tailwind, Motion/GSAP, Three.js) so you can pick the lightest stack. |
| **Dice UI** | — | [sadmann7/diceui](https://github.com/sadmann7/diceui) | `shadcn` CLI / copy-paste | Accessible, composable React components built on Radix/Base UI and Tailwind. Strong for data grids, command palettes, file dropzones, sortable lists, steppers, and form-heavy flows with WCAG-aware behavior. |
| **Kokonut UI** | [kokonutui.com](https://kokonutui.com) | [kokonut-labs/kokonutui](https://github.com/kokonut-labs/kokonutui) | `shadcn` CLI or MCP server | Collection of 100+ React/Tailwind components aimed at AI products, chat interfaces, agents, pricing, and SaaS dashboards. Useful for polished dark/light surfaces, loading states, and compact product controls. |
| **coss ui** | [coss.com](https://coss.com) | [cosscom/ui](https://github.com/cosscom/ui) | Base UI + Tailwind patterns | Cal.com's production design system built on Base UI and Tailwind. Useful for dense application patterns, tables, dialogs, forms, command menus, and consistent token-driven styling in real products. |
| **Base UI** | [base-ui.com](https://base-ui.com) | [mui/base-ui](https://github.com/mui/base-ui) | `bun add @base-ui-components/react` | Unstyled, accessible headless React primitives for dialogs, popovers, menus, selects, tabs, sliders, and more. Use as the structural and keyboard/screen-reader foundation, then apply your own styling and motion. |
| **Tailark** | [tailark.com](https://tailark.com) | [tailark/blocks](https://github.com/tailark/blocks) | `shadcn` registry (Dusk/Veil kits) | Responsive marketing blocks, sections, and page templates installed through the `shadcn` registry. Useful for quickly assembling landing pages with consistent spacing, typography, and dark/light variants. |
| **Motion Primitives** | — | [ibelick/motion-primitives](https://github.com/ibelick/motion-primitives) | `shadcn` CLI / copy-paste | Focused set of Motion + React + Tailwind interaction primitives: text effects, scroll reveals, animated groups, dialogs, tooltips, and micro-interactions. Good when you want small, composable motion pieces with clean source. |
| **Skiper UI** | [skiper-ui.com](https://skiper-ui.com) | Community mirror: [nischayhq/skiper-ui](https://github.com/nischayhq/skiper-ui) | `shadcn` CLI registry | Collection of 100+ unconventional, expressive Next.js/React components and sections. Useful for distinctive portfolios, agency sites, and hero moments where standard patterns feel generic. |

### Standard Registry Workflow

1. Prefer headless accessible primitives (`Base UI` or `Radix` via `shadcn/ui`) as the structural base.
2. Layer motion components (`Motion Primitives`, `Animate UI`, `MagicUI`, `beUI`) on top—never import an entire kit when one component suffices.
3. Wrap all animated primitives in `<MotionConfig reducedMotion="user">` (React) or CSS `@media (prefers-reduced-motion: reduce)`.

---

## 3. Motion, Physics, Scroll & Audio Libraries

### JavaScript / TypeScript (`bun add`)

| Library | GitHub / URL | Install | Detailed Description & Primary Use Case |
|---|---|---|---|
| **GSAP** | [greensock/GSAP](https://github.com/greensock/GSAP) | `bun add gsap` | Industry-standard JavaScript animation platform with timelines, `ScrollTrigger`, `SplitText`, `MorphSVG`, `Flip`, and `Observer`. Core and major plugins are free for commercial use; best for deterministic, timeline-driven, scroll-linked motion. |
| **Motion** | [motiondivision/motion](https://github.com/motiondivision/motion) / [motion.dev](https://motion.dev) | `bun add motion` | Formerly Framer Motion, now a React + vanilla JS animation library with springs, layout animations, gestures, `AnimatePresence`, scroll progress, and shared layout transitions. Best default for component-level UI motion in React. |
| **Lenis** | [darkroomengineering/lenis](https://github.com/darkroomengineering/lenis) / [lenis.dev](https://lenis.dev) | `bun add lenis` | Lightweight momentum smooth-scrolling engine from Darkroom Engineering. Normalizes wheel/touch scroll, pairs cleanly with GSAP `ScrollTrigger` and WebGL, and should be disabled or simplified for reduced-motion users. |
| **Vanta.js** | [tengbao/vanta](https://github.com/tengbao/vanta) | `bun add vanta three` | Three.js-based animated WebGL backgrounds (waves, globe, fog, net, clouds, rings, halo, etc.). Quick way to add atmospheric hero motion; audit bundle size, mobile GPU cost, and fallback poster colors. |
| **tsParticles** | [tsparticles/tsparticles](https://github.com/tsparticles/tsparticles) | `bun add @tsparticles/react @tsparticles/slim` | Configurable particle engine with React/Vue/Angular wrappers, presets, confetti, interactive pointer forces, and canvas/WebGL renderers. Use for particle fields, celebrations, and ambient backgrounds with density caps. |
| **Theatre.js** | [theatre-js/theatre](https://github.com/theatre-js/theatre) | `bun add @theatre/core @theatre/studio` | Visual keyframe sequencing editor plus runtime for DOM, Canvas, and Three.js choreography. Useful when animation requires authored timelines, camera paths, or complex editable composition rather than code-only springs. |
| **Rapier** | [dimforge/rapier](https://github.com/dimforge/rapier) | `bun add @dimforge/rapier2d` or `@dimforge/rapier3d` | High-performance Rust/WASM rigid-body physics engine with 2D/3D bodies, colliders, joints, and continuous collision detection. Use when UI/3D interactions need credible physics beyond simple springs, especially in 3D. |
| **Matter.js** | [liabru/matter-js](https://github.com/liabru/matter-js) | `bun add matter-js` | Pure JavaScript 2D rigid-body physics engine with bodies, constraints, collisions, forces, and rendering helpers. Good for playful draggable widgets, rope/bridge demos, and gravity-based 2D interactions with no WASM dependency. |
| **StringTune** | [string-tune.fiddle.digital](https://string-tune.fiddle.digital) / [fiddle-digital/string-tune](https://www.npmjs.com/package/@fiddle-digital/string-tune) | `bun add @fiddle-digital/string-tune` | CSS-first, JS-light modular motion runtime by Fiddle.Digital. Uses HTML `data-*` attributes for smooth scrolling, parallax, progress tracking, split text, cursor/ripple/impulse effects, and sticky behavior; import only needed modules for production. |
| **AstroDither** | [astrodither.robertborghesi.is](https://astrodither.robertborghesi.is) | Reference experiment (not a package) | Robert Borghesi's audio-reactive Three.js WebGPU + TSL R&D piece combining custom dithering, a single-pass fluid simulation, selective bloom, displacement, and chromatic aberration. Treat as a visual/technical reference for WebGPU post-processing, not a drop-in component. |
| **Smooothy** | [smooothy.federic.ooo](https://smooothy.federic.ooo) / [vallafederico/smooothy](https://github.com/vallafederico/smooothy) | `bun add smooothy` | Framework-agnostic smooth slider/carousel engine supporting touch, drag, wheel, infinite mode, snapping, variable-width slides, parallax, and configurable lerp/sensitivity. Use when you need bespoke carousel feel without a React-specific wrapper. |
| **AI Particle Simulator** | [particles.casberry.in](https://particles.casberry.in) | Browser tool / reference playground | Prompt-driven 3D particle-swarm playground from Casberry for generating formations from text or JavaScript, with multiple physics modes, post-processing effects, 3D text, image/mesh uploads, and export to vanilla JS, React, Three.js, PLY, GLB, or OBJ. Useful for prototyping particle heroes and generative visuals; inspect exported code and performance before production use. |

### Python Audio & Sync Tooling (`uv add`)

Useful when building beat-synced motion graphics, launch videos, or word-level animated captions:

| Library | GitHub Repo | Install | Detailed Description & Primary Use Case |
|---|---|---|---|
| **librosa** | [librosa/librosa](https://github.com/librosa/librosa) | `uv add librosa` | Audio and music signal-analysis library for loading audio, extracting features, detecting beats/onsets/tempo, trimming silence, and aligning motion to musical structure. Use for music-reactive timelines, rhythm-locked edits, and automated cue generation. |
| **WhisperX** | [m-bain/whisperX](https://github.com/m-bain/whisperX) | `uv add whisperx` | Batched automatic speech recognition built on Whisper with forced alignment, accurate word-level timestamps, and speaker diarization. Use for kinetic captions, subtitle tracks, interview edits, and speaker-aware motion graphics. |

---

## 4. AI Agent Motion & Video Skills

Install these as skills/references when directing AI coding agents to build motion-heavy sites or programmatic launch videos:

| Tool / Skill | GitHub Repo | Detailed Description & Purpose |
|---|---|---|
| **GSAP Skills** | [greensock/gsap-skills](https://github.com/greensock/gsap-skills) | Official agent skills from GreenSock with `SKILL.md` instructions for 60 fps timelines, `quickTo`, ScrollTrigger patterns, cleanup, and performance-safe animation practices. |
| **Hyperframes** | [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) | "Write HTML, get video" toolkit that renders deterministic, frame-accurate MP4s from HTML/CSS/JS/GSAP compositions. Use for programmatic product videos, launch films, and code-generated motion graphics. |
| **Impeccable** | [pbakaus/impeccable](https://github.com/pbakaus/impeccable) | Design audit and polish toolkit/skill for UI crispness, spacing, hierarchy, typography, color, and interaction details. Use as a pre-ship critique pass on frontend work rather than as an animation runtime. |
| **Reanimate** | [NiazMorshed2007/reanimate](https://github.com/NiazMorshed2007/reanimate) | Reverse-engineers web/video animations frame by frame so agents can inspect timing, easing, and spatial changes and verify motion parity. Useful for recreating reference motion or checking implementation fidelity. |
| **Cinetic** | [Leonxlnx/cinetic](https://github.com/Leonxlnx/cinetic) | Launch-film and motion-design skill kit for AI agents using React and Remotion. Good for structuring code-driven brand reels, product launches, and social video variants. |
| **Motionmaxxing** | [Tejashmakwana/motionmaxxing](https://github.com/Tejashmakwana/motionmaxxing) | Ten-step film-production protocol for agents with asymmetric easing, shot planning, and `G0–G5` quality gates. Use when motion work needs a disciplined review loop from concept through final render. |

---

## 5. Core CSS & Visual Craft Rules

Apply these ten rules by default to make web UIs look intentional and physically grounded:

1. **Concentric Radius**: Inner border radius must equal outer radius minus padding so corners stay parallel.
   ```css
   .card { border-radius: 16px; padding: 8px; }
   .card-inner { border-radius: calc(16px - 8px); /* 8px */ }
   ```
2. **Alpha Borders**: Use translucent `oklch()` / `rgb()` borders instead of opaque hex grays so borders adapt across light/dark surfaces and gradients.
   ```css
   border: 1px solid oklch(100% 0 0 / 0.12); /* dark mode */
   border: 1px solid oklch(0% 0 0 / 0.08);   /* light mode */
   ```
3. **OKLCH Palettes**: Define color scales in `oklch(L C H)` for perceptually uniform lightness and predictable WCAG contrast across hues. Build semantic tokens (`--surface`, `--text`, `--accent`) on top of raw OKLCH steps instead of scattering literals.
4. **OKLCH Gradients**: Interpolate gradients in OKLCH (`linear-gradient(in oklch, ...)`) to eliminate muddy gray midpoints seen in sRGB. Use for backgrounds, glows, and accent washes; verify contrast where text overlaps.
5. **Matched Icon Weight**: Match SVG stroke width (`1.5px` or `1.75px`) to adjacent font weight and size so icons never look heavier or thinner than labels. Align icon optical size with cap height and keep a consistent icon set.
6. **Masked Edges**: Fade horizontal carousels, logs, and scrolling lists using CSS masks instead of hard clipping boxes.
   ```css
   mask-image: linear-gradient(to right, transparent, black 10%, black 90%, transparent);
   ```
7. **Blurred Icon Swaps**: Transition icon state changes (e.g., copy → check) with simultaneous `opacity`, subtle `scale(0.85 → 1)`, and `filter: blur(4px → 0)` over `150–200ms`. Keep the hit target fixed and pair with a text or `aria-live` confirmation.
8. **Dark Mode Depth**: Convey elevation in dark mode with progressively lighter surfaces and subtle top-edge alpha highlights rather than heavy drop shadows. Reduce pure-black backgrounds slightly and keep borders translucent so layers separate cleanly.
9. **Dynamic Viewport**: Use `100dvh` / `min-h-dvh` instead of `100vh` so mobile browser chrome never clips full-height layouts or sheets. Keep `vh` fallbacks where older browsers still need them.
10. **Multiply Blending**: Use `mix-blend-mode: multiply` (light themes) for paper grain, shadows, and ink textures so highlights stay clean and white backgrounds disappear. Avoid it on dark themes and over text unless contrast is tested.

---

## 6. 3D Models & Headless Asset Pipeline

### Pre-Built Three.js Assets

- **Polyfork** ([polyfork.dev](https://polyfork.dev) / GitHub `polyfork-catalog`): Open catalog of thousands of free low-poly 3D models and themed kits for Three.js, web apps, and games, exported as GLB or ES modules. Use for fast scene dressing, product prototypes, and stylized environment kits; check individual asset licenses and optimize geometry/textures before shipping.

### Pure-Rust Headless 3D Engine Suite (`Sculta + Jolteon + Hullyeah + BoneDry` / `sculta` Ecosystem)

Lightweight Rust alternative to headless Blender for programmatic 3D pipelines and AI agents ([wrong-nebula/sculta](https://github.com/wrong-nebula/sculta)). The suite covers modeling, mesh conditioning, rigging, and headless previews:

| Engine | Detailed Role in Pipeline |
|---|---|
| **Sculta** | Primary geometry engine: B-rep modeling, manifold CSG booleans, and CAD export. Provides a declarative pipe language, MCP server, and JS/TS bindings for agent-driven procedural modeling. |
| **Hullyeah** | Mesh conditioning stage: cleanup, decimation, UV atlas packing, and convex collision hull generation. Use to turn raw/generated meshes into engine-ready assets. |
| **BoneDry** | Headless rigging, kinematics, and procedural animation preparation for game and web engines. Useful when generated models need skeletons or motion hooks without a DCC application. |
| **Jolteon** | Zero-dependency pure-Rust headless 3D renderer for terminal previews and lighting verification. Use for fast visual checks in CI/agent loops before building final web assets. |

---

## 7. Visual Design Types

Reference taxonomy when choosing an art direction or prompt style for landing pages, explainers, and motion graphics:

| Style | Category | Detailed Description & Typical Use |
|---|---|---|
| **Plastic Vinyl** | Tactile & Physical Craft | Glossy, inflatable vinyl-toy look with chunky rounded forms, strong speculars, soft translucency, and candy colors. Use for playful 3D heroes, music/fashion drops, and collectible product visuals. |
| **Highkey** | Painterly & Photographic | Bright, even, low-shadow lighting on white or pastel backgrounds for an airy, optimistic commercial feel. Use for clean product shots, SaaS heroes, and minimal editorial layouts. |
| **SkySwap** | Painterly & Photographic | Replaces the sky in photos/renders with a chosen gradient, sunset, aurora, or graphic backdrop while matching edge light and reflections. Use for travel, real-estate, automotive, and dramatic hero imagery. |
| **Speed Lines** | Pixel, Retro & Stylized 3D | Converging radial or horizontal manga/anime strokes that signal velocity and impact. Use behind kinetic type, in sports/action promos, and as punchy transition overlays. |
| **Golden Hour** | Painterly & Photographic | Warm low-angle sunlight, long shadows, amber/peach highlights, and cool teal shadows. Use for lifestyle, travel, hospitality, and emotional brand storytelling. |
| **Duotone** | Painterly & Photographic | Maps imagery into two contrasting colors (or a dark-to-light ramp) for bold campaign consistency. Use on portraits, cards, editorial covers, and brand systems with strong accent colors. |
| **Oil Painting** | Painterly & Photographic | Rich pigment, visible impasto brushwork, classical or impressionist lighting, and authored canvas texture. Use for luxury/editorial hero art and portraits; keep UI text on clean surfaces. |
| **Starfield** | Pixel, Retro & Stylized 3D | Deep-space field of stars, dust, and subtle nebula color with parallax or true 3D depth. Use for sci-fi launches, space/tech themes, and ambient hero backgrounds. |
| **Hatching** | Print & Analog | Parallel or cross-hatched pen/engraving strokes that model light and shadow in monochrome. Use for technical illustrations, editorial icons, and print-like diagrams. |
| **Mark Ferrari Style** | Painterly & Photographic | Pixel-art environments with palette-cycling animation that shifts light, water, weather, and time of day, inspired by Mark Ferrari's adventure-game landscapes. Use for retro game scenes, ambient hero loops, and atmospheric pixel worlds. |
| **Comic Halftone** | Print & Analog | Ben-Day dots, bold ink outlines, flat process colors, and speech/panel energy from comic printing. Use for pop campaigns, editorial covers, and playful explainers. |
| **Risograph** | Print & Analog | Limited spot inks (often fluorescent), slight misregistration, grain, and overprint textures from Riso printing. Use for indie editorial, posters, zines, and warm human brand identities. |
| **Blueprint** | Print & Analog | Cyan-blue drafting paper with white technical linework, grid marks, measurements, and annotations. Use for architecture, engineering, hardware, and "behind the scenes" process storytelling. |
| **Linocut** | Print & Analog | Bold relief-print look with gouged textures, cut marks, high contrast, and a limited ink palette. Use for posters, editorial illustration, and handcrafted campaign graphics. |
| **Woodblock Print** | Print & Analog | Carved woodblock aesthetic with flat layered inks, keylines, visible wood grain, and hand-printed texture. Use for cultural/editorial illustration and decorative storytelling. |
| **Screen Print** | Print & Analog | Flat spot colors, thick ink shapes, slight misregistration, and poster-like economy. Use for bold merch, event posters, and high-contrast campaign art. |
| **Cyanotype** | Print & Analog | Prussian-blue monochrome photographic print with sun-exposed silhouettes, botanical/archival marks, and paper texture. Use for heritage, nature, photography, and scientific-archive themes. |
| **Letterpress** | Print & Analog | Debossed ink impression, cotton-paper texture, classic serif/sans pairing, and restrained ink colors. Use for craft brands, invitations, editorial mastheads, and premium packaging. |
| **Postage Stamp** | Print & Analog | Perforated edges, tiny engraved/illustrated vignette, denomination marks, and cancellation stamps. Use for collectible campaigns, travel storytelling, and modular card motifs. |
| **Banknote Engraving** | Print & Analog | Intaglio-style fine linework, guilloché patterns, portrait medallions, and security-print ornament. Use for luxury/finance, security-themed products, and high-craft event identity. |
| **Dark Pixel Grunge** | Pixel, Retro & Stylized 3D | Low-resolution pixel art layered with grit, dithering, compression noise, and dark horror/cyber palettes. Use for indie games, album art, and moody retro interfaces. |
| **Stick Figure Story** | Tactile & Physical Craft | Simple hand-drawn stick figures and props acting out a clear sequential narrative. Use for fast explainers, social stories, onboarding, and humorous product demos. |
| **Paper Cut-out** | Tactile & Physical Craft | Layered construction-paper shapes with hard cast shadows, torn/cut edges, and collage depth. Use for diorama-like heroes, children's brands, and tactile storytelling. |
| **HD Pixel Sprite** | Pixel, Retro & Stylized 3D | Crisp modern pixel sprites with clean silhouettes, controlled palettes, and deliberate pixel clusters at high display resolution. Use for game characters, icon sets, and retro-modern brand mascots. |
| **Cardboard Diorama** | Tactile & Physical Craft | Miniature sets built from corrugated cardboard, kraft paper, cut edges, and practical lighting. Use for handmade, playful 3D worlds and explainer scenes. |
| **Minimal Counter Story** | Tactile & Physical Craft | A large, minimal animated number/counter acts as the hero while small annotations, ticks, or bars explain each change. Use for data storytelling, milestone reels, and concise product/metric explainers. |
| **Hand Puppet Theatre** | Tactile & Physical Craft | Felt/cloth puppets on a miniature stage with visible hands, curtains, and theatrical lighting. Use for playful explainers, children's content, and warm human narratives. |
| **Whiteboard Explainer** | Tactile & Physical Craft | Hand-drawn marker doodles, arrows, icons, and live-drawing hand on a clean whiteboard. Use for SaaS explainers, process tutorials, and educational walkthroughs. |
| **Pixel Art** | Pixel, Retro & Stylized 3D | Low-resolution grid art with a limited palette, controlled aliasing, and hand-placed pixels. Use for games, retro interfaces, avatars, and nostalgic brand illustrations. |
| **Limited Animation** | Pixel, Retro & Stylized 3D | Deliberately reduced frame rate, held poses, selective movement, and graphic pans with an anime/UPA or retro-TV influence. Use for stylish explainers, music visuals, and character loops. |
| **Low-Poly Neon 3D** | Pixel, Retro & Stylized 3D | Faceted low-poly meshes lit by neon rim lights, grids, and dark synthwave gradients. Use for tech/Web3/gaming heroes, music visuals, and stylized product scenes. |
| **Woodcut Print** | Print & Analog | Expressionist carved-print look with bold black gouges, jagged edges, and extreme contrast. Use for dramatic posters, editorial illustration, and stark monochrome campaigns; distinct from multicolor woodblock print. |
| **Sketchnote** | Print & Analog | Handwritten notes, arrows, frames, icons, and highlighted keywords arranged as a visual summary. Use for process explainers, workshop takeaways, and human-centered documentation. |
| **Colored Shadow Puppetry** | Pixel, Retro & Stylized 3D | Translucent colored hide/paper puppets with jointed limbs and ornamental cutouts backlit on a shadow screen. Use for cultural storytelling, theatrical title sequences, and layered narrative scenes. |
| **Stop-Motion Clay** | Tactile & Physical Craft | Plasticine/clay characters with fingerprints, miniature sets, practical lighting, and stepped 12/24 fps motion. Use for charming product stories, explainers, and tactile brand worlds. |
| **Silent Film** | Painterly & Photographic | Black-and-white or sepia visuals, title cards, vignette, grain, flicker, expressive pantomime, and 4:3 framing. Use for vintage comedy, noir storytelling, and playful launch films. |
| **Paper Craft** | Tactile & Physical Craft | Folded, cut, and glued paper models with visible fold lines, layered depth, and craft materials. Use for warm educational content, packaging concepts, and light 3D illustration. |
| **Glass Shatter** | Interactive Web Effect | A click/tap cracks a glass pane from the exact impact point; shards rotate, fall with physics, and reveal the next page or hero underneath. Implement with clipped polygon shards plus transforms/canvas or WebGL, tie origin to pointer coordinates, and provide a simple fade fallback. |
| **Silk Page** | Interactive Web Effect | The page/hero behaves like a fine hanging fabric mesh: the cursor grabs and pulls it, and it settles with soft tension. Implement with a subdivided WebGL mesh and vertex displacement, keep copy on stable layers, and reduce simulation quality on low-power devices. |
| **Flashlight Mode** | Interactive Web Effect | The site stays dark while the cursor acts as a flashlight, revealing a lit/colored layer through a soft radial mask. Implement with CSS `mask-image` or a WebGL spotlight, support touch/keyboard/toggle, and keep essential content visible without pointer movement. |
| **Pour Scroll** | Interactive Web Effect | Scroll progress fills the viewport with liquid from the bottom while waves ripple at the surface. Implement with a pinned section and SVG/WebGL/Canvas liquid surface tied to scroll progress; cap scroll distance and provide a static full/empty state for reduced motion. |
| **Pond Ripple** | Interactive Web Effect | The cursor/touch disturbs a water-like background with concentric ripples, as if the page were a pond. Implement with a normal-mapped WebGL/Canvas fluid pass or CSS ripple approximation; use for calm wellness/pool/nature themes and cap simulation resolution. |
| **Photo Trail** | Interactive Web Effect | Photos or tiles drop along the cursor path, rotate/stack, then fade or fall away. Implement with a recycled DOM/canvas pool, velocity-based spacing, and a short lifetime; use for portfolios and event galleries without blocking clicks. |
| **Sunset Scroll** | Interactive Web Effect | Scrolling drives a sun descending across the sky while the palette moves from day through golden hour into night. Implement as scroll-scrubbed gradients/lighting/WebGL, and re-check text contrast at every phase. |
| **Follow Text** | Interactive Web Effect | Each letter in a large headline rotates or turns to follow the cursor like a little 3D object. Implement with per-glyph transforms and perspective/spring damping; reserve it for short display copy and keep an accessible text label. |
| **Book Flip** | Interactive Web Effect | Scroll or swipe turns pages of a 3D book, showing a curling sheet, spine, and page shadows. Implement with CSS 3D page-curl techniques or WebGL, add arrow/keyboard controls, and ensure content remains readable without animation. |
| **Liquid Glass** | Interactive Web Effect | Apple-inspired translucent material with backdrop blur, refraction, specular rim highlights, adaptive tint, and floating pill/capsule controls. Use sparingly for navigation bars, toolbars, and hero cards; keep body text on solid surfaces and provide a `backdrop-filter` fallback. |

---

## 8. Animation Patterns & Recipes

Prefer composite-only properties (`transform`, `opacity`, `clip-path`) and honor `prefers-reduced-motion: reduce`. The first block covers motion patterns; the second covers UX laws and interaction rules from the scratch list.

### Motion Patterns

| Pattern | Recommended Stack | Detailed Notes |
|---|---|---|
| **Hyperspace Tunnel** | Three.js / WebGL or CSS `perspective` + `translateZ` | Camera flies through a tunnel of stars/streaks, creating speed and depth for intros and transitions. Use instanced line/point geometry or CSS layers; clamp DPR to `2` and fall back to a static poster. |
| **Liquid Cursor Reveal** | SVG `<feTurbulence>` / `<feDisplacementMap>` or GLSL shader | The pointer behaves like a liquid blob or lens that reveals/deforms underlying imagery. Fall back to a soft radial `mask-image` on low-power devices and do not make content pointer-only. |
| **Click Path Reveal** | CSS `clip-path: circle(0% at x y)` → `circle(150% at x y)` | Content expands outward from the exact click/tap coordinates. Read pointer position into CSS custom properties, keep the animation composite-friendly, and make the revealed content reachable by keyboard too. |
| **Cylinder Carousel** | CSS `transform-style: preserve-3d` + `rotateY` + `translateZ` | Cards sit around a virtual cylinder and rotate around the Y axis. Pair with drag, arrow keys, and pagination; hide off-angle faces from assistive tech and reduce perspective on mobile. |
| **Agentic Build** | Motion `AnimatePresence` + staggered layout reveal | An AI/agent interface visibly builds its result: skeletons resolve into code, nodes, steps, or a live plan. Keep layout stable, announce status with `aria-live`, and avoid fake progress that outruns real work. |
| **3D Page Flythrough** | Lenis + GSAP `ScrollTrigger` + Three.js camera path | Scroll scrubs a camera along a spline through 3D pages/scenes. Preload assets, clamp pixel ratio, and provide a reduced-motion static walkthrough or section fallback. |
| **Object Click Momentum** | Motion spring physics or `Matter.js` / `Rapier` | Clicking or dragging an object transfers velocity so it spins, glides, bounces, or settles. Preserve pointer release velocity into a damped spring; add reset and reduced-motion behavior. |
| **Particle Disintegration** | Canvas 2D pixel sampling or `tsParticles` / WebGL points | An element samples into particles and blows/drifts apart, often for deletion or scene transitions. Snapshot the element bounds, cap particle counts, and keep a quick fade fallback. |
| **Genie Scroll** | SVG warp / CSS `clip-path` + GSAP `ScrollTrigger` | A section stretches and pinches into a tapered genie-bottle neck as scroll progresses. Scrub the shape to scroll, avoid rasterizing large blurs, and restore the layout cleanly at the end. |
| **3D Product Flip** | CSS `perspective` + `rotateY(180deg)` + `backface-visibility: hidden` | A product card rotates in 3D to reveal back-side specs or details. Use a spring curve, subtle highlight sweep, clear front/back faces, and keyboard activation. |
| **Clip-Path Reveal** | CSS `clip-path: inset(...)` or `polygon(...)` | Reveals cards, images, or headings with a zero-reflow geometric wipe. Drive via IntersectionObserver/ScrollTrigger or View Transitions; keep content readable if animations are disabled. |
| **Video Text Mask** | CSS `background-clip: text` / SVG `<mask>` | Live video (or animated gradient) plays inside display typography. Always mute/decorate with fallback color and contrast, pause offscreen video, and keep a real text node for screen readers. |
| **3D Scroll Character** | WebGL / Three.js + scroll-linked rig | An articulated 3D character changes pose, expression, or position as the user scrolls. Blend animation clips with scroll progress, preload rigs, and provide a static hero pose for reduced motion. |
| **Image Stack Intro** | Spring transforms + staggered `z-index` | A stack of photos fans, deals, or lifts into the page layout on load or hover. Use staggered springs and shadows, limit the stack to a handful of items, and let touch users tap to expand. |
| **Elastic Text** | Split glyphs + spring physics | Headline characters stretch toward the pointer or drag and rubber-band back into place. Split into per-glyph spans, apply spring transforms, and disable for reduced motion or long copy. |
| **Particle Dispersion** | Canvas / WebGL point buffers | Text or imagery scatters into drifting particles and reassembles on scroll, hover, or state change. Sample color/alpha from a texture, keep particle counts bounded, and fall back to opacity fades. |
| **Hover Index** | Pointer delegation + shared preview layer | Hovering list rows swaps a floating image, video, or metadata preview tied to the active row. Keep one shared preview layer, preload assets, and trigger the same preview on keyboard focus. |
| **3D Object Train** | Instanced Three.js + spline path | Linked 3D objects travel along a continuous spline like a train, with spacing and orientation following the curve. Use instancing or low-poly meshes and cap object counts on mobile. |
| **X-Ray Hover** | Dual-layer clip or shader mask | Pointer movement reveals a wireframe, blueprint, skeleton, or alternate state under the surface. Align both layers precisely, provide click/tap toggle, and keep labels outside the mask when needed. |
| **Rolodex Carousel** | 3D CSS `rotateX` / perspective drum | Cards rotate on a vertical drum like a Rolodex, with perspective foreshortening and a front-facing active card. Add wheel/arrow controls and avoid putting dense body copy on angled cards. |
| **Pixel Storm** | Grid cells / GPU compute burst | An image or UI tile shatters into a pixel grid, blows through a turbulent storm, and resolves again. Cap grid density, use typed arrays/GPU buffers, and offer a simple crossfade fallback. |
| **Dark Mode Wipe** | View Transitions API / radial clip-path | Theme change expands as a circular wipe from the toggle button. Capture the click origin, persist the preference, and switch instantly under reduced motion. |
| **Number Odometer** | Vertical digit strips + translateY | Digits roll vertically like an odometer and snap to target values. Use tabular numerals, stagger columns for place value, and show the final value immediately for reduced motion. |
| **Text Decode** | Monospace glyph scramble + timed lock | Characters cycle through random glyphs and resolve left-to-right into the final copy. Keep the duration short, expose the final text to screen readers, and avoid flashing above safe frequency limits. |
| **Drag Lift** | Pointer capture + scale & shadow spring | Dragging a card/object lifts it toward the viewer with scale, shadow, and slight tilt, then settles on release. Add clear drop targets, keyboard alternatives, and cleanup on pointer cancel. |
| **Avatar Fan-out** | Staggered translateX / rotate + z-index | A stacked avatar group spreads horizontally like a hand of cards on hover/focus. Use spring stagger, keep hit targets large enough, and collapse cleanly on small screens. |
| **Toast Stack** | Layout-aware translateY + scale queue | New alerts push older toasts back and slightly down with depth fade. Cap visible toasts, pause timers on hover/focus, and announce status via `aria-live`. |
| **Swipe Actions** | Horizontal drag delta + revealed trays | A row slides sideways to expose destructive or utility actions. Use pointer/touch deltas with open/closed thresholds, require confirmation for destructive actions, and expose actions through a menu for keyboard users. |
| **Checkmark Draw** | SVG stroke-dashoffset + ease-out | A vector checkmark traces itself to confirm completion. Pair with a status label, keep the path simple, and snap under reduced motion. |
| **Carousel Depth** | 3D translateZ + scale & opacity falloff | The active slide sits centered and sharp while neighboring slides recede, shrink, and fade. Use snap points, visible controls, and never hide essential copy on side slides. |
| **Delete Collapse** | Height/margin spring + fade out | A removed row collapses smoothly so the next items close the gap. Use FLIP or measured height, announce removal, and move focus to a sensible neighbor. |
| **Pulse to Confirm** | Progress ring + press-and-hold gesture | Pressing and holding an action fills a ring or pulse for a short duration before committing, preventing accidental destructive clicks. Release early cancels; support keyboard Space/Enter hold and optional haptics. |
| **Expand the Same Element** | View Transitions API / FLIP / shared layout | The clicked card or row morphs into its detail view/sheet instead of navigating to an unrelated screen. Preserve spatial continuity, make Back/Close obvious, and keep scroll/focus restoration. |
| **Crossfade Icons with Blur** | SVG swap + `opacity`, `scale`, `filter: blur()` | Old/new icons crossfade with a 150–200 ms blur and slight scale so the state change feels soft and premium. Keep hit area stable and avoid animating layout. |
| **Rubber Band Past the Edge** | Damped pointer delta + spring return | Dragging or overscrolling beyond a boundary meets increasing resistance, then snaps back. Use nonlinear damping, respect native mobile overscroll, and never trap the pointer. |
| **Reveal with Masks** | CSS `mask-image` / `mask-position` or `clip-path` | Text, images, or sections emerge through an animated gradient/mask edge rather than a plain fade. Prefer transforms/clip-path where possible, avoid repainting huge filter chains, and keep readable fallback. |
| **Stage the Focus** | Overlay/mask + dim, blur, or desaturate siblings | Nonessential UI fades or darkens so the current step/feature becomes the focal point. Use for onboarding, tours, or featured demos with a visible dismiss and keyboard access. |

### UX Laws & Interaction Rules

| Principle | Recommended Stack | Detailed Notes |
|---|---|---|
| **Fitts's Law** | Sizing, layout, pointer/touch ergonomics | Time to acquire a target depends on its distance and size. Make primary actions large, close to the user's cursor/thumb, use screen edges for persistent targets, and keep destructive actions away from frequent controls. |
| **Hick's Law** | Information architecture, progressive disclosure | Decision time grows with the number and complexity of choices. Limit visible options, group related ones, recommend a default, and defer advanced settings until requested. |
| **Doherty Threshold** | Performance budget, optimistic UI, skeletons | Productivity rises when system response stays under roughly 400 ms. Acknowledge input immediately, show a skeleton or optimistic state, and avoid blocking the UI behind spinners. |
| **Postel's Law** | Input parsing, validation, API contracts | Be liberal in what you accept and conservative in what you send. Accept flexible user input formats (dates, phone numbers, whitespace), normalize it, validate at boundaries, and emit strict, predictable data. |
| **Recognition over Recall** | Menus, autocomplete, previews, recent items | Show options and context instead of forcing users to remember them. Use icons with labels, recent files, previews, autocomplete, and visible shortcuts; reduce memory load across flows. |
| **Labor Illusion** | Progress UI, staged loading, task runners | Showing meaningful work in progress can make waits feel shorter and more valuable. Reveal real stages/milestones with honest progress; never add artificial delay to fake effort. |
| **Inline Validation** | Form fields, `aria-describedby`, `aria-invalid` | Validate at field level after blur or expected completion, show errors/success next to the field, and explain how to fix them. Do not scream errors on every keystroke before the user finishes. |
| **Progressive Disclosure** | Stepwise flows, accordions, advanced settings | Reveal advanced options, details, and subflows only when needed. Start with the common path and sensible defaults, and keep secondary options one clear step away. |
| **Skeleton Screens** | CSS shimmer/pulse placeholders, layout reservation | Show placeholder shapes that match the final content geometry while data loads. Reserve space to prevent layout shift, use subtle motion, and swap to real content as soon as possible. |
| **Optimistic UI** | Local state + server reconciliation + rollback | Apply the expected result immediately (like, follow, save, comment) and reconcile with the server later. On failure, roll back visibly and explain what happened; use only for reversible/low-risk actions. |
| **The 0.1 Second Rule** | Perceived performance, event handling | Interactions should acknowledge within about 100 ms to feel instantaneous. Start a transform/opacity response immediately, defer heavy computation, and only show a loader if work exceeds that window. |
| **The Default Effect** | Settings, onboarding, forms | Users tend to keep preselected options. Choose ethical, privacy-preserving, accessible defaults; prefill sensible values and make opt-in/opt-out choices clear rather than manipulative. |
| **Uncertain Waits** | Indeterminate progress, status copy, background tasks | When duration is unknown, show indeterminate progress plus clear status, keep the UI responsive, and allow cancel or continue-in-background. Avoid fake percentages; use the wait to inform or reassure. |

---

## 9. Color Themes (OKLCH Tokens)

High-contrast, opinionated three-color themes ready to drop into CSS custom properties:

| Theme | Mood & Best Use |
|---|---|
| **Sky Blue + Cloudy White + Amber Red** | Airy, optimistic, editorial; good for SaaS, travel, productivity, and clean marketing pages. |
| **Red Orange + Snowy White + Yellow Punk** | Loud, energetic, poster-like; good for launches, events, sports, and youth/creative brands. |
| **Deep Blue + Pure White + Bubblegum Pink** | Confident and modern with a playful accent; good for fintech, portfolios, and consumer apps. |
| **Lavender + Chartreuse + Tomato Red** | Experimental high-contrast trio; good for creative studios, music, and fashion. |
| **Jet Black + Hot Pink + Chartreuse** | Cyber-noir nightlife energy; good for gaming, crypto/tech, and bold dark portfolios. |
| **Warm Ivory + Emerald Green + Vermilion** | Warm, organic, premium; good for hospitality, food, wellness, and editorial brands. |

```css
/* 1. Sky Blue + Cloudy White + Amber Red */
[data-theme="sky-amber"] {
  --bg: oklch(97% 0.01 240);      /* Cloudy White */
  --fg: oklch(52% 0.16 245);      /* Sky Blue */
  --accent: oklch(58% 0.21 32);   /* Amber Red */
}

/* 2. Red Orange + Snowy White + Yellow Punk */
[data-theme="punk-orange"] {
  --bg: oklch(98% 0.005 90);      /* Snowy White */
  --fg: oklch(60% 0.22 30);       /* Red Orange */
  --accent: oklch(88% 0.19 98);   /* Yellow Punk */
}

/* 3. Deep Blue + Pure White + Bubblegum Pink */
[data-theme="cobalt-bubblegum"] {
  --bg: oklch(100% 0 0);          /* Pure White */
  --fg: oklch(30% 0.14 260);      /* Deep Blue */
  --accent: oklch(72% 0.20 350);  /* Bubblegum Pink */
}

/* 4. Lavender + Chartreuse + Tomato Red */
[data-theme="lavender-chartreuse"] {
  --bg: oklch(84% 0.09 295);      /* Lavender */
  --fg: oklch(89% 0.22 125);      /* Chartreuse */
  --accent: oklch(59% 0.23 28);   /* Tomato Red */
}

/* 5. Jet Black + Hot Pink + Chartreuse */
[data-theme="cyber-noir"] {
  --bg: oklch(12% 0 0);           /* Jet Black */
  --fg: oklch(65% 0.27 355);      /* Hot Pink */
  --accent: oklch(89% 0.22 125);  /* Chartreuse */
}

/* 6. Warm Ivory + Emerald Green + Vermilion */
[data-theme="ivory-emerald"] {
  --bg: oklch(96% 0.02 85);       /* Warm Ivory */
  --fg: oklch(48% 0.15 155);      /* Emerald Green */
  --accent: oklch(57% 0.23 29);   /* Vermilion */
}
```

> Always verify text/background contrast meets WCAG AA (`4.5:1` for body text, `3:1` for large text/UI icons) before shipping; treat saturated accents as surfaces, borders, or large display marks rather than body copy on light backgrounds.
