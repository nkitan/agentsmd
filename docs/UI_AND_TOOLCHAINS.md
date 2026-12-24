---
title: UI Stacks and Language Toolchains
description: Standardized toolchains (bun, uv, rustup+cargo), Web UI libraries, detailed UI reference inventory, Rust GPUI/CPUI, and performance budgets.
status: accepted
owner: platform
updated: 2026-12-24
tags: [bun, uv, rust, shadcn, magicui, gpui, cpui, performance, ui-catalog]
source_of_truth_for: [language toolchains, web UI stack, rust UI stack, performance rules]
---

# UI Stacks and Language Toolchains

## Language Toolchains

| Language | Toolchain | Standard Commands |
|---|---|---|
| JavaScript / TypeScript | `bun` | `bun install`, `bun run dev`, `bun run build`, `bun test` |
| Python | `uv` | `uv sync`, `uv run pytest -q`, `uv run ruff check` |
| Rust | `rustup` + `cargo` | `cargo check`, `cargo test --workspace`, `cargo clippy --workspace --all-targets` |

Do not mix `npm`/`yarn`/`pnpm` in `bun` repos or `pip`/`poetry` in `uv` repos.

## Web UI Stack

Build web interfaces and control planes with:

- **Components & Primitives**: `shadcn/ui` (Radix + Tailwind CSS)
- **Motion & Polish**: `MagicUI` and `21st.dev` primitives (spotlight cards, number tickers, subtle borders)
- **Icons & Visuals**: `Lucide` icons, `DiceBear` for deterministic avatars (with offline SVG fallback), and `unDraw` for theme-aware vector illustrations
- **Extended Catalog**: See [UI Design Catalog](UI_CATALOG.md) for full implementation detail and the complete `ref/UI` inventory below.

### Web UI & Performance Rules

- Keep main entry bundles lean with vendor chunk splitting and zero external runtime dependencies for local control planes.
- Animate composite-only properties (`transform`, `opacity`, `clip-path`) and zero-reflow color transitions (`background-color`, `color`, `border-color`).
- Honor `@media (prefers-reduced-motion: reduce)` and pause background polling when `document.hidden` is `true`.
- Apply core visual craft rules from [UI Design Catalog §5](UI_CATALOG.md#5-core-css--visual-craft-rules): concentric border radius, alpha borders, OKLCH palettes/gradients, matched icon weight, masked edges, blurred icon swaps, dark-mode surface depth, `100dvh` dynamic viewport, and multiply blending.
- Prefer one catalog component over a full kit, keep GPU effects (WebGL/shader/fluid) behind capability checks and static fallbacks, and never make content reachable only through hover, drag, or pointer motion.

## UI Reference Inventory (`ref/UI` Coverage)

Detailed catalog descriptions for every item in `ref/UI`, organized by category. Use this as the quick selection guide; use [UI_CATALOG.md](UI_CATALOG.md) for stacks, code examples, CSS tokens, and fuller implementation notes.

### 1. UI Websites & Showcases

| Name | URL | Detailed Description |
|---|---|---|
| **Pintr** | [javier.xyz/pintr](https://javier.xyz/pintr) | Javier's browser tool that converts photos into single-line, plotter-like SVG drawings; useful for generative line art and pen-plotter aesthetics. |
| **Sift** | [sift.constraint.systems](https://sift.constraint.systems) | Grant Custer's experiment that slices images into offset layered planes for pseudo-3D parallax and optical interference. |
| **Wayglim** | [sirolius.com/playground/wayglim](https://sirolius.com/playground/wayglim) | Sirolius browser studio for tuning and exporting smooth WebGL light veils, auroras, and atmospheric hero gradients. |
| **MotionSites** | [motionsites.ai](https://motionsites.ai) | Library of AI website prompts, landing pages, dashboards, 3D sites, and video hero backgrounds for Cursor/Bolt/v0 workflows. |
| **HorizonX** | [horizonx.so](https://horizonx.so) | Premium UI/code library with React/Tailwind components, Figma files, textures, shaders, 3D environments, mockups, code tools, and MCP access. |
| **Libraries.dev** | [libraries.dev](https://libraries.dev) | Curated npm UI effects that each ship with a copy-ready agent prompt, plus a companion searchable directory at `devlibraries.com`. |
| **Bencho** | [bencho.dev](https://bencho.dev) | Large interactive React library of tactile micro-interactions: drag/swipe, physics sliders, stacked cards, hold-to-confirm, loaders, and charts. |
| **BoardUI** | [boardui.com](https://boardui.com) | React 19 + Tailwind v4 + React Aria design system for dashboards and agentic interfaces, installed as owned source via its CLI and Figma MCP. |
| **beUI** | [beui.dev](https://beui.dev) | Animated React, Next.js, and React Native components built with Motion/Reanimated and installed through the `shadcn` registry, with agent skill/MCP support. |
| **Transitions.dev** | [transitions.dev](https://transitions.dev) | Library of 66 copy-ready UI transitions for CSS/React plus a motion skill, agent builder, Motion Agent scanner, and MCP workflow. |
| **UIArc** | [uiarc.dev](https://uiarc.dev) | Arc UI's 224 animated React components, 110 blocks, and 15 app screens built with CSS modules and Motion, installed via `shadcn` CLI or MCP. |
| **Kobra** | [kobra.systems](https://kobra.systems) | Motion-rich Base UI + Tailwind v4 + Motion component library with 120+ WCAG-oriented components distributed through the `shadcn` registry. |
| **EvilCharts** | [evilcharts.com](https://evilcharts.com) | Open-source animated chart components for `shadcn/ui`, Tailwind, Recharts, and Apache ECharts with theme-aware styling. |
| **Vinora - Vineyard OS** | [vinoraai.wine](https://vinoraai.wine) | Wine/hospitality product reference combining estate editorial imagery, luxury booking/commerce, and AI-sommelier concepts. |
| **mikes.cv** | [mikes.cv](https://mikes.cv) | Mike Barton's CV/portfolio with engineering-minded project case studies, React/Three.js motion, and tight sans/mono typography. |
| **Studio Loop** | [studioloop.com.br](https://studioloop.com.br) | Brazilian multi-craft studio site showcasing bold motion, branding, social video, and real-time culture/entertainment campaigns. |
| **generaladmission.house** | [generaladmission.house](https://generaladmission.house) | Contemporary art gallery and cultural platform site with exhibitions, artist archive, events, editorial typography, and art commerce. |
| **git.garageideas.com** | `git.garageideas.com` | Self-hosted Git/dev portal reference from the scratch list; host was unreachable in the 2026-12-24 check, so visual details remain unverified. |
| **imdday.ch** | [imdday.ch](https://imdday.ch) | Swiss Interactive Media Design Days event site with experimental 3D panels, bold type, and unconventional editorial composition. |
| **exp.fiddle.digital** | [exp.fiddle.digital](https://exp.fiddle.digital) | Fiddle.Digital's `FD.Exp` experiments hub for WebGL scenes, cursor/motion R&D, interactive cards, and StringTune demos. |
| **sebniel.com** | [sebneil.com](https://sebneil.com) | Sébastien Neil's creative-lead portfolio covering art direction, branding, motion, print, and web with playful editorial layouts. |
| **butter.video** | [butter.video](https://butter.video) | Browser video editor built on composable blocks for motion graphics, kinetic type, 3D, and shaders, with templates and up to 60 fps/ProRes export. |
| **21st.dev** | [21st.dev](https://21st.dev) | Registry and marketplace for React/Tailwind/GSAP blocks with AI-assisted discovery and install flows. |
| **MagicUI** | [magicui.design](https://magicui.design) | Open-source animated React/Tailwind components distributed via the `shadcn` registry, known for marquees, borders, spotlight cards, and tickers. |

### 2. UI Libraries, Motion, Physics, Audio & AI Skills

| Name | Category | Detailed Description |
|---|---|---|
| **Vengeance UI** | Components | Motion-heavy React sections and components for landing pages, portfolios, and SaaS launches, installed via the `shadcn` CLI. |
| **Animate UI** | Components | Animated drop-in primitives for Radix, Base UI, and React Aria with accessible structure and Motion-based transitions. |
| **Uiverse** | Components | Community CSS/Tailwind element catalog for buttons, toggles, loaders, cards, and hover effects; audit accessibility before reuse. |
| **Forge UI** | Components | TypeScript-first application components focused on high-performance data tables, forms, uploaders, and dense productivity UI. |
| **UI Lora** | Components | Registry of animated Next.js and React Native blocks for heroes, cards, lists, and product interfaces. |
| **Craftwork** | Assets | Paid UI kits, Figma templates, icons, illustrations, 3D assets, and mockups with hosted MCP access for agents. |
| **React Bits** | Components | Large animated React component collection spanning text effects, shader/canvas backgrounds, cursor effects, cards, and micro-interactions. |
| **Dice UI** | Components | Accessible Radix/Base UI + Tailwind components for data grids, command palettes, dropzones, sortable lists, and form flows. |
| **Kokonut UI** | Components | 100+ React/Tailwind components aimed at AI products, chat/agent interfaces, pricing, loaders, and SaaS dashboards. |
| **coss ui** | Components | Cal.com's production design system built on Base UI and Tailwind for dense, token-driven application patterns. |
| **Base UI** | Components | Unstyled, accessible headless React primitives used as the structural and keyboard/screen-reader foundation. |
| **Tailark** | Components | Responsive `shadcn` marketing blocks and page sections (Dusk/Veil kits) for assembling landing pages quickly. |
| **Motion Primitives** | Components | Focused Motion + React + Tailwind interaction primitives for text, scroll reveals, dialogs, tooltips, and micro-interactions. |
| **Skiper UI** | Components | 100+ unconventional, expressive animated Next.js/React components and sections for distinctive portfolios and agency sites. |
| **GSAP** | Motion | Timeline-driven JavaScript animation platform with ScrollTrigger, SplitText, MorphSVG, Flip, and Observer; free for commercial use. |
| **Vanta** | Motion | Three.js-based animated WebGL hero backgrounds such as waves, fog, globe, net, and clouds; watch bundle and GPU cost. |
| **Lenis** | Scroll | Darkroom Engineering's lightweight momentum smooth-scroll engine that pairs with GSAP ScrollTrigger and WebGL. |
| **Motion** | Motion | React + vanilla animation library (formerly Framer Motion) with springs, layout animations, gestures, AnimatePresence, and scroll APIs. |
| **tsParticles** | Motion | Configurable particle engine with framework wrappers, presets, confetti, pointer interactions, and canvas/WebGL renderers. |
| **Theatre.js** | Motion | Visual keyframe sequence editor and runtime for DOM, Canvas, and Three.js choreography and camera paths. |
| **Rapier** | Physics | Rust/WASM 2D and 3D rigid-body physics engine with colliders, joints, and CCD for high-performance interactive worlds. |
| **Matter.js** | Physics | Pure JavaScript 2D rigid-body physics engine for playful draggable widgets, constraints, collisions, and gravity demos. |
| **Stringtune (StringTune)** | Motion | Fiddle.Digital's CSS-first, JS-light modular runtime using HTML attributes for smooth scroll, parallax, progress, split text, cursor, and impulse effects. |
| **Astrodither (AstroDither)** | Motion | Robert Borghesi's audio-reactive Three.js WebGPU + TSL experiment combining dithering, fluid simulation, selective bloom, and chromatic aberration. |
| **Smoothy (Smooothy)** | Motion | Smooothy is a framework-agnostic smooth slider/carousel engine supporting wheel, touch, drag, infinite mode, snap, variable widths, and parallax. |
| **Al Particle Simulator (AI Particle Simulator)** | Motion | AI Particle Simulator is a prompt-driven 3D particle-swarm playground with physics modes, effects, 3D text, and React/Three/GLB export. |
| **Hyperframes** | AI Skill | HTML/CSS/JS-to-MP4 video toolkit for deterministic, frame-accurate programmatic motion graphics rendered by agents. |
| **GSAP skills** | AI Skill | Official GreenSock agent skills covering 60 fps timelines, quickTo, ScrollTrigger patterns, cleanup, and performance-safe animation. |
| **impeccable** | AI Skill | Design audit and polish skill for spacing, hierarchy, typography, color, and UI crispness before shipping. |
| **Reanimate** | AI Skill | Frame-by-frame animation reverse-engineering skill for inspecting timing/easing and verifying motion parity with references. |
| **Cinetic** | AI Skill | Launch-film and motion-design skill kit for agents using React and Remotion to structure brand reels and product launches. |
| **motionmaxxing** | AI Skill | Ten-step film-production protocol for agents with asymmetric easing, shot planning, and `G0–G5` quality gates. |
| **librosa** | Audio (Python) | Audio/music analysis library for beat tracking, onset/tempo detection, feature extraction, and sync cue generation. |
| **Whisper X** | Audio (Python) | WhisperX provides batched ASR with forced word-level timestamps and speaker diarization for kinetic captions and edits. |

### 3. Core CSS & Visual Craft Rules

| Rule | Detailed Description |
|---|---|
| **Concentric Radius** | Inner radius equals outer radius minus padding so nested corners remain parallel and evenly spaced. |
| **Alpha Borders** | Use translucent `oklch()`/`rgb()` borders instead of opaque grays so edges adapt to light, dark, and gradient surfaces. |
| **OKLCH Palettes** | Define scales in `oklch(L C H)` for perceptually uniform lightness and predictable contrast across hues; expose semantic tokens. |
| **OKLCH Gradients** | Interpolate gradients `in oklch` to avoid muddy sRGB midpoints; verify text contrast over gradient areas. |
| **Matched Icon Weight** | Match SVG stroke width (`1.5px`/`1.75px`) and optical size to adjacent type so icons do not look heavier or thinner than labels. |
| **Masked Edges** | Fade carousels, logs, and lists with `mask-image` gradients instead of hard clipping boxes. |
| **Blurred Icon Swaps** | Crossfade state icons with simultaneous opacity, slight scale, and blur over 150–200 ms while keeping the hit target fixed. |
| **Dark Mode Depth** | Convey elevation with progressively lighter dark surfaces and subtle top-edge alpha highlights rather than heavy shadows. |
| **Dynamic Viewport** | Use `100dvh`/`min-h-dvh` so mobile browser chrome never clips full-height layouts or sheets. |
| **Multiply Blending** | Use `mix-blend-mode: multiply` on light themes for paper grain, ink, and shadows so highlights stay clean. |

### 4. 3D Models for Three.js (`Polyfork` and `Sculta + Jolteon + Hullyeah + BoneDry`)

| Name | Detailed Description |
|---|---|
| **Polyfork** | Open catalog of thousands of free low-poly 3D models and themed kits for Three.js, web apps, and games, exported as GLB or ES modules. |
| **Sculta** | Pure-Rust primary geometry engine with B-rep modeling, manifold CSG booleans, CAD export, declarative pipe language, MCP server, and JS/TS bindings. |
| **Jolteon** | Zero-dependency pure-Rust headless 3D renderer for terminal previews and lighting verification in agent/CI loops. |
| **Hullyeah** | Mesh-conditioning engine for cleanup, decimation, UV atlas packing, and convex collision hull generation. |
| **BoneDry** | Headless rigging, kinematics, and procedural animation preparation for game and web engines. |

### 5. Visual Design Types

| Style | Detailed Description |
|---|---|
| **Plastic Vinyl** | Glossy inflatable vinyl-toy aesthetic with chunky rounded forms, specular highlights, translucency, and candy colors. |
| **Highkey** | Bright, even, low-shadow lighting on white or pastel backgrounds for clean, optimistic commercial visuals. |
| **SkySwap** | Replaces the sky in photos/renders with a chosen gradient, sunset, aurora, or graphic backdrop while matching edge light. |
| **Speed Lines** | Converging manga/anime motion strokes behind kinetic type, sports/action promos, and impact transitions. |
| **Golden Hour** | Warm low-angle sun, long shadows, amber/peach highlights, and cool teal shadows for lifestyle and hospitality storytelling. |
| **Duotone** | Two-color mapping of imagery for high-contrast campaigns, portraits, cards, and brand-consistent editorial. |
| **Oil Painting** | Rich pigment, visible impasto brushwork, and classical/impressionist lighting for luxury and editorial hero art. |
| **Starfield** | Deep-space stars, dust, and nebula color with parallax/3D depth for sci-fi, space, and tech themes. |
| **Hatching** | Parallel/cross pen and engraving strokes modeling light and shadow in monochrome for technical and editorial illustration. |
| **Mark Ferrari Style** | Pixel-art landscapes with palette-cycling animation of light, water, weather, and time of day for retro adventure scenes. |
| **Comic Halftone** | Ben-Day dots, bold ink outlines, flat process colors, and panel energy for pop campaigns and playful explainers. |
| **Risograph** | Limited fluorescent/spot inks, slight misregistration, grain, and overprint for indie editorial and posters. |
| **Blueprint** | Cyan drafting paper with white technical linework, grids, measurements, and annotations for architecture/engineering themes. |
| **Linocut** | Bold carved relief-print texture, gouged marks, high contrast, and limited ink colors for posters and editorial art. |
| **Woodblock Print** | Carved woodblock look with flat layered inks, keylines, visible wood grain, and hand-printed texture. |
| **Screen Print** | Flat spot colors, thick ink shapes, slight misregistration, and poster-like economy for bold campaigns and merch. |
| **Cyanotype** | Prussian-blue monochrome photographic print with sun-exposed silhouettes and archival paper texture for nature/heritage themes. |
| **Letterpress** | Debossed ink bite, cotton-paper texture, classic type pairings, and restrained ink colors for craft and premium brands. |
| **Postage Stamp** | Perforated edges, tiny engraved/illustrated vignette, denominations, and cancellation marks for collectible campaign motifs. |
| **Banknote Engraving** | Intaglio-style fine linework, guilloché patterns, medallion portraits, and security-print ornament for luxury/finance themes. |
| **Dark Pixel Grunge** | Low-resolution pixel art with dithering, grit, noise, and dark horror/cyber palettes for games and album art. |
| **Stick Figure Story** | Simple hand-drawn stick figures and props acting out a clear sequence for fast explainers and social stories. |
| **Paper Cut-out Paper** | Layered construction-paper shapes with hard cast shadows, cut/torn edges, and collage depth for tactile hero scenes. |
| **HD Pixel Sprite** | Crisp modern pixel sprites with clean silhouettes, controlled palettes, and deliberate pixel clusters for games and mascots. |
| **Cardboard Diorama** | Miniature sets built from corrugated cardboard, kraft paper, cut edges, and practical lighting for handmade 3D worlds. |
| **Minimal Counter Story** | A large minimal animated counter carries the story while small annotations/ticks/bars explain each change for data storytelling. |
| **Hand Puppet Theatre** | Felt/cloth puppets, miniature stage, visible hands, curtains, and theatrical lighting for playful explainers and human stories. |
| **Whiteboard Explainer** | Hand-drawn marker doodles, arrows, icons, and a live-drawing hand on a clean whiteboard for SaaS/process tutorials. |
| **Pixel Art** | Low-resolution grid art with limited palette, controlled aliasing, and hand-placed pixels for games, avatars, and retro interfaces. |
| **Limited Animation** | Reduced frame rate, held poses, selective movement, and graphic pans with anime/UPA or retro-TV influence. |
| **Low-Poly Neon 3D** | Faceted low-poly meshes lit by neon rims, grids, and dark synthwave gradients for tech, gaming, and music heroes. |
| **Woodcut Print** | Expressionist carved-print look with bold black gouges, jagged edges, and extreme contrast for dramatic monochrome art. |
| **Sketchnote** | Handwritten notes, arrows, frames, icons, and highlighted keywords arranged as a visual summary for workshops and documentation. |
| **Colored Shadow Puppetry** | Translucent colored jointed puppets backlit on a shadow screen with ornamental cutouts for cultural/theatrical storytelling. |
| **Stop-Motion Clay** | Plasticine/clay characters with fingerprints, miniature sets, practical lighting, and stepped 12/24 fps motion for tactile brand stories. |
| **Silent Film** | Black-and-white/sepia visuals, title cards, vignette, grain, flicker, pantomime, and 4:3 framing for vintage storytelling. |
| **Paper Craft** | Folded, cut, and glued paper models with visible fold lines, layered depth, and craft materials for warm light 3D illustration. |
| **Glass Shatter** | Click/tap cracks a glass pane from the impact point; physics-driven shards reveal the next page/hero underneath. |
| **Silk page** | The page/hero hangs as a fine fabric mesh that the cursor grabs and pulls, then settles with soft tension. |
| **Flashlight Mode** | A dark site where the cursor is a flashlight revealing a lit/colored layer through a soft radial mask. |
| **Pour scroll** | Scrolling fills the viewport from the bottom with liquid and moving surface waves, tied to scroll progress. |
| **Pond ripple** | Cursor/touch disturbs a water-like background with concentric ripples for calm wellness/pool/nature themes. |
| **Photo trail** | Photos or tiles drop along the cursor path, rotate/stack, and fade or fall away; best for portfolios and galleries. |
| **Sunset scroll** | Scroll drives the sun downward while the palette shifts from day through golden hour into night. |
| **Follow text** | Each letter of a large headline turns/rotates to follow the cursor like a tiny 3D object. |
| **Book flip** | Scroll/swipe turns pages of a 3D book with curled sheets, spine, shadows, and arrow/keyboard controls. |
| **Liquid glass** | Apple-inspired translucent material with backdrop blur, refraction, specular rim highlights, adaptive tint, and floating capsule controls. |

### 6. Animation Patterns & UX Laws

| Pattern / Principle | Detailed Description |
|---|---|
| **Hyperspace Tunnel** | Camera flies through a tunnel of stars/streaks for high-speed intros and transitions; use instanced WebGL lines/points or CSS perspective. |
| **Liquid Cursor Reveal** | Cursor acts as a liquid blob/lens revealing or deforming underlying imagery; use turbulence/displacement shaders with a radial-mask fallback. |
| **Click Path Reveal** | Content expands outward from the exact click/tap origin using an origin-aware circular `clip-path` transition. |
| **Cylinder Carousel** | Slides sit on a virtual 3D cylinder rotating around Y; support drag, arrow keys, and pagination. |
| **Agentic Build** | Agent UI visibly constructs its result as skeletons resolve into nodes, code, steps, or a live plan with staggered reveals. |
| **3D page flythrough** | Scroll scrubs a camera along a spline through 3D scenes/pages; pair Lenis, GSAP ScrollTrigger, and Three.js with static fallback. |
| **Object Click Momentum** | Clicking/dragging transfers velocity so an object spins, glides, bounces, and settles via spring or rigid-body physics. |
| **Particle Disintegration** | An element breaks into sampled particles that drift/blow apart for transitions or deletion; cap counts and keep a fade fallback. |
| **Genie Scroll** | A scroll-scrubbed section pinches and warps into a tapered genie-bottle neck, then restores cleanly. |
| **3D product flip** | Product card rotates 180 degrees in perspective to reveal back-side specs with a spring curve and highlight sweep. |
| **Clip-path reveal** | Geometric `clip-path` wipes reveal cards, images, or headings with zero layout reflow. |
| **Video Text Mask** | Live video or animated texture plays inside display typography via `background-clip: text` or SVG mask; pause offscreen and keep real text. |
| **3D Scroll Character** | Scroll progress blends poses/camera on an articulated 3D character rig in WebGL with a static fallback pose. |
| **Image Stack Intro** | Stacked photos fan/deal into the layout on load or hover with staggered springs, shadows, and z-index. |
| **Elastic Text** | Split glyphs stretch toward the pointer/drag and rubber-band back into place with spring physics. |
| **Particle Dispersion** | Text/imagery scatters into drifting particles and reassembles on scroll/hover/state change using GPU point buffers. |
| **Hover Index** | Hovering list rows swaps a shared floating preview image or metadata layer; mirror on keyboard focus. |
| **3D object train** | Linked 3D meshes follow a continuous spline track with spacing and orientation for process/product sequences. |
| **X-ray hover** | Pointer reveals a wireframe, blueprint, or alternate layer beneath the surface via dual-layer clip/shader mask. |
| **Rolodex Carousel** | Cards rotate vertically around a 3D perspective drum, with the active card facing the viewer. |
| **Pixel Storm** | Images/UI shatter into grid cells, blow through a turbulent pixel storm, and reassemble; cap density and provide crossfade fallback. |
| **Dark Mode Wipe** | Theme switch expands as a circular wipe from the toggle point using View Transitions or radial clip-path. |
| **Number Odometer** | Digit strips roll vertically like an odometer and snap to target values using tabular numerals. |
| **Text Decode** | Monospace glyphs scramble and resolve left-to-right into final copy; keep final text accessible and duration short. |
| **Drag Lift** | Pointer capture lifts a card with scale, shadow, and tilt, then settles on release with clear drop targets. |
| **Avatar fan-out** | Stacked avatars spread horizontally like a hand of cards with spring stagger and adequate touch targets. |
| **Toast Stack** | New alerts push older toasts back with depth fade; cap count, pause timers on focus/hover, and use `aria-live`. |
| **Swipe actions** | Rows drag horizontally to reveal action trays with open/closed thresholds and keyboard/menu equivalents. |
| **Checkmark draw** | SVG checkmark traces itself with `stroke-dashoffset` and ease-out to confirm completion. |
| **Carousel depth** | Active slide stays centered and sharp while neighbors recede via translateZ, scale, and opacity falloff. |
| **Delete collapse** | Removed rows collapse height/margin smoothly so neighbors close the gap; manage focus and announce removal. |
| **Pulse to confirm** | Press-and-hold fills a progress ring/pulse before committing a destructive action; releasing early cancels. |
| **Expand the same element** | Clicked card/row morphs into its detail view using shared-element transitions, View Transitions, or FLIP. |
| **Crossfade icons with blur** | State icons crossfade with opacity, slight scale, and blur over 150–200 ms while keeping the hit area fixed. |
| **Rubber band past the edge** | Dragging/overscrolling beyond bounds meets nonlinear resistance and springs back on release. |
| **Reveal with masks** | Content emerges through an animated mask edge, gradient, or clip-path rather than a plain fade. |
| **Stage the focus** | Dim, blur, or desaturate nonessential UI to spotlight the current step/feature with a dismissible, keyboard-accessible tour. |
| **Fitts law (Fitts's Law)** | Acquisition time depends on target distance and size; make primary actions large, close to cursor/thumb, and use screen edges for persistent targets. |
| **Hicks law (Hick's Law)** | Decision time grows with choice count/complexity; limit visible options, group them, and defer advanced settings. |
| **Doherty threshold** | Keep responses under roughly 400 ms; acknowledge input immediately with optimistic UI or skeletons and avoid blocking spinners. |
| **Postels Law (Postel's Law)** | Be liberal in what you accept and conservative in what you send: normalize flexible input and emit strict validated data. |
| **Recognition over Recall** | Show options, previews, recent items, and labeled icons instead of forcing users to remember commands or context. |
| **Labor Illusion** | Show honest, meaningful work stages during waits to increase perceived value; never fake delays. |
| **Inlien Validatio (Inline Validation)** | Validate at field level after blur/completion, show inline guidance, and avoid premature errors on every keystroke. |
| **Progressive Discolsuser (Progressive Disclosure)** | Reveal advanced options or details only when needed, keeping the common path and defaults simple. |
| **Skeleon Screens (Skeleton Screens)** | Reserve final layout with matching placeholder shapes while loading, then swap to content without layout shift. |
| **Optimistic IO (Optimistic UI)** | Apply expected results immediately for safe reversible actions, reconcile with the server, and roll back visibly on failure. |
| **The 0.1 second rule** | Acknowledge interactions within ~100 ms using immediate transform/opacity feedback and defer heavy work. |
| **The Default Effect** | Users tend to keep preselected options; choose ethical, privacy-preserving, accessible defaults and clear consent choices. |
| **Uncertain Waits** | Use indeterminate progress, clear status, cancel/background options, and no fake percentages when duration is unknown. |

### 7. Color Themes

| Theme | Detailed Description |
|---|---|
| **Sky Blue + Cloudy White + Amber Red** | Airy, optimistic editorial palette for SaaS, travel, productivity, and clean marketing pages. |
| **Red Orange + Snowy White + Yellow Punk** | Loud, energetic poster palette for launches, events, sports, and youth/creative brands. |
| **Deep Blue + Pure White + Bubblegum Pink** | Confident modern palette with playful accent for fintech, portfolios, and consumer apps. |
| **Lavender + Chartreuse + Tomato Red** | Experimental high-contrast trio for creative studios, music, and fashion. |
| **Jet Black + Hot Pink + Chartreuse** | Cyber-noir nightlife palette for gaming, crypto/tech, and bold dark portfolios. |
| **Warm Ivory + Emerald Green + Vermilion** | Warm, organic, premium palette for hospitality, food, wellness, and editorial brands. |

## Rust UI Stack

- Use **GPUI** or **CPUI** for native Rust desktop interfaces, resident shells, and GPU-accelerated UIs.
- Keep hot render/input paths lock-free and separate background async work (`tokio`) from UI state updates.

## Backend Performance Defaults

- Enable SQLite `WAL` mode, `synchronous = NORMAL`, and separate read connections for concurrent `GET` routes.
- Serve hot read paths from in-memory caches (`RwLock` + `bytes::Bytes`) with explicit invalidation on mutation.
- Configure Rust release profiles with `lto = "fat"`, `codegen-units = 1`, and `strip = "symbols"` where binary size and throughput matter.
