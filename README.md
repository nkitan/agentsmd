# agentsmd

Opinionated, battle-tested `AGENTS.md` standards and repository template distilled from production workspaces and open-source conventions (`openai/codex`, `supabase`, `vercel`, `anthropic`).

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
│   └── UI_AND_TOOLCHAINS.md    # Bun, uv, rustup+cargo, Web UI & Rust GPUI/CPUI stacks
└── scripts/
    ├── verify.sh               # Validates layout, frontmatter, script syntax, and links
    └── install-agents.sh       # Installs AGENTS.md (and optional CLAUDE.md symlink)
```

## Quick Start

Verify this repository:

```bash
./scripts/verify.sh
```

Install `AGENTS.md` into another repository:

```bash
./scripts/install-agents.sh /path/to/repo --symlink-claude
```

## Documentation Index

- [Standards & Rationale](docs/STANDARDS.md) — Why concise `AGENTS.md` wins, YAML frontmatter schema, and skills-first workflow
- [Architecture](docs/ARCHITECTURE.md) — Repository layout, single-source-of-truth docs, and hierarchical monorepo rules
- [Git Workflow](docs/GIT_WORKFLOW.md) — Conventional Commits, atomic changes, worktree isolation, and secret hygiene
- [UI & Toolchains](docs/UI_AND_TOOLCHAINS.md) — `bun`, `uv`, `rustup`+`cargo`, Web UI (`shadcn/ui`, `MagicUI`, `21st.dev`, `DiceBear`, `unDraw`), and Rust UI (`GPUI` / `CPUI`)
