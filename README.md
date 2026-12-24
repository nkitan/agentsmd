# agentsmd

Opinionated, battle-tested `AGENTS.md` standards and repository template distilled from 20+ flagship and high-star niche OSS repos (`openai/codex`, `vercel/next.js`, `calcom/cal.diy`, `supabase`, `sentry`, `ruff`, `zed`, `opencode`, `steipete/agent-scripts`, `badlogic/pi-mono`, `ghostty`, `yazi`, `mise`, `obra/superpowers`, `simonw/tools`, `bun`, `biome`, `hono`, `effect`, `vitest`, `jj`, `crush`, `goose`, `aider`). See [Reference Repositories & Inspirations](docs/STANDARDS.md#reference-repositories--inspirations) for the exact pattern adopted from each repo.

## Repository Layout

```text
agentsmd/
├── AGENTS.md                   # Core machine-readable agent & contributor rules
├── README.md                   # Human-facing overview and documentation index
├── LICENSE                     # MIT License
├── docs/
│   ├── STANDARDS.md            # Rationale, frontmatter schema, and AGENTS.md checklist
│   ├── ARCHITECTURE.md         # Layout, single-source-of-truth docs, monorepo scaling
│   ├── GIT_WORKFLOW.md         # Conventional Commits, worktrees, pre-push verification
│   ├── UI_AND_TOOLCHAINS.md    # Bun, uv, rustup+cargo, Web UI & Rust GPUI/CPUI stacks
│   └── UI_CATALOG.md           # Researched UI websites, libs, 3D tools, craft rules, themes
├── ref/
│   └── UI                      # Curated source checklist that feeds UI docs
└── scripts/
    ├── verify.sh               # Validates layout, frontmatter, script syntax, and links
    └── install-agents.sh       # Installs AGENTS.md (and optional CLAUDE.md symlink)
```

## Quick Start

Verify this repository:

```bash
./scripts/verify.sh
```

Install `AGENTS.md` (and optional `CLAUDE.md` symlink or `docs/` guides) into another repository:

```bash
./scripts/install-agents.sh /path/to/repo --symlink-claude --with-docs
```

## Documentation Index

- [Standards & Rationale](docs/STANDARDS.md) — Why concise `AGENTS.md` wins, YAML frontmatter schema, and skills-first workflow
- [Architecture](docs/ARCHITECTURE.md) — Repository layout, single-source-of-truth docs, and hierarchical monorepo rules
- [Git Workflow](docs/GIT_WORKFLOW.md) — Conventional Commits, atomic changes, worktree isolation, and secret hygiene
- [UI & Toolchains](docs/UI_AND_TOOLCHAINS.md) — `bun`, `uv`, `rustup`+`cargo`, Web UI (`shadcn/ui`, `MagicUI`, `21st.dev`, `DiceBear`, `unDraw`), and Rust UI (`GPUI` / `CPUI`)
- [UI Design Catalog](docs/UI_CATALOG.md) — Vetted UI websites, component registries, motion/3D/audio libraries, AI motion skills, CSS craft rules, design styles, animations, and OKLCH themes
