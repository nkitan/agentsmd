# AGENTS.md

Operational and engineering standards for AI coding agents and contributors. Keep this file concise, scannable, and limited to non-obvious project rules. In monorepos, place localized `AGENTS.md` files in subdirectories to scope package rules.

## 1. Repository Layout & Docs

- **Clean root**: Keep only `README.md`, `AGENTS.md`, `LICENSE`, `.gitignore`, and top-level project manifests at the repository root.
- **Documentation (`docs/`)**: Place all guides, specs, architecture notes, and ADRs in `docs/`. Maintain one owning document per topic (single source of truth) and update it in the same commit as behavior changes.
- **Frontmatter required**: Every `docs/*.md` file must include YAML frontmatter:
  `title`, `description`, `status`, `owner`, `updated` (`YYYY-MM-DD`), `tags`, `source_of_truth_for`.
- **Scripts (`scripts/`)**: Keep all setup, build, verify, and deploy scripts in `scripts/`. Scripts must be executable, idempotent, safe by default, and kept in sync with repo state.
- **Context pointers**:
  - Standards & rationale: `docs/STANDARDS.md`
  - Architecture & layout: `docs/ARCHITECTURE.md`
  - Git & release hygiene: `docs/GIT_WORKFLOW.md`
  - Toolchains & UI stacks: `docs/UI_AND_TOOLCHAINS.md`
  - UI catalog, motion & 3D assets: `docs/UI_CATALOG.md`

## 2. Toolchains & Commands

Use the standard toolchain per language—never mix package managers:

- **JavaScript / TypeScript**: `bun` (`bun install`, `bun run dev`, `bun run build`, `bun test`)
- **Python**: `uv` (`uv sync`, `uv run pytest -q`, `uv run ruff check`)
- **Rust**: `rustup` + `cargo` (`cargo check`, `cargo test --workspace --no-fail-fast`, `cargo clippy --workspace --all-targets`)
- **This repository**: `./scripts/verify.sh` (validates root layout, `docs/` frontmatter, `scripts/` syntax, and internal links)

## 3. Skills First

- Before starting specialized work (UI design, animations, Rust, TDD, code review, git conflicts, debugging), check available skills and read the relevant `SKILL.md` first.
- Follow skill workflows rather than improvising ad-hoc patterns.

## 4. Coding Standards & Architecture

- **Pure core, explicit seams**: Separate pure domain logic from I/O behind clear interfaces/adapters so tests run fast and offline without host side effects. Keep dependency flow acyclic (core → protocol/domain → app/server).
- **Small, cohesive functions**: Keep nesting shallow, use early returns, and extract shared helpers instead of duplicating logic.
- **Exhaustive matching & generated code**: Avoid wildcard `_` fallback arms in `match`/`switch` where enums should stay compiler-checked. Never hand-edit generated files; update the source generator instead.
- **Strict typing & error handling**:
  - **Rust**: Zero `.unwrap()` / `.expect()` in production paths; return typed errors (`thiserror`) and propagate with `?`. Document public items with `///`.
  - **Python**: Start modules with `from __future__ import annotations`, type-annotate public APIs, use `pathlib.Path` and frozen `@dataclass`, catch narrow exceptions.
  - **TypeScript**: `strict: true`, `noUnusedLocals`, `noUnusedParameters`; never use `any` (narrow `unknown` safely). Use `import type { ... }` and prefer direct file imports over barrel (`index.ts`) re-exports.
- **Verify against installed versions**: Check bundled docs/types (e.g., `node_modules/*/dist/docs/`, lockfiles) before relying on memory for fast-moving frameworks. Place scratch/repro files outside the repo root so they do not inherit root configs.
- **Comments & docstrings**: Explain *why* non-obvious invariants exist, not *what* the code reads like. Preserve existing unrelated comments.
- **Defensive boundaries**: Validate paths (`safe_join` / canonical confinement), inputs, and subprocess exit codes. Avoid `shell=True`; quote generated shell arguments; default destructive commands to `--dry-run`. Enforce auth/permission checks at route/page/query boundaries (never bypass RLS or similar policies).
- **Shell scripts**: Use `#!/usr/bin/env bash` with `set -euo pipefail`, validate prerequisites up front, and pass `bash -n`.

### Boundaries

- **Always**: Run scoped tests/lints after edits, keep diffs focused, match sibling test conventions, and update the owning `docs/*.md` when behavior changes.
- **Ask first**: Before adding heavy dependencies, altering database schemas/migrations, changing CI workflows, or deleting user files.
- **Never**: Commit secrets or `.env` files, hand-edit generated artifacts, suppress errors/types (`@ts-ignore`, bare `except:`), or run destructive git commands without approval.

## 5. Performance & UI Standards

- **Performance**: Avoid locks on hot read paths (use WAL-mode SQLite read connections, `RwLock` + zero-copy bytes, or caching with explicit invalidation). Cap diff/API payloads, pause background polling when `document.hidden`, and keep frontend entry bundles lean via vendor chunking.
- **Web UIs**: Build with **shadcn/ui**, **MagicUI**, **21st.dev**, **Tailwind CSS**, **Lucide** icons, **DiceBear** (avatars with deterministic offline SVG fallback), and **unDraw** (theme-aware vector illustrations). See `docs/UI_CATALOG.md` for vetted registries, motion/3D/audio libraries, CSS craft rules (concentric radius, alpha borders, OKLCH, `100dvh`), visual styles, and color themes.
- **Rust UIs**: Build native desktop/shell interfaces with **GPUI** or **CPUI**.
- **Motion & craft**: Prefer crisp, high-contrast palettes and zero-reflow transitions (`transform`, `opacity`, `clip-path`, `background-color`, `color`, `border-color`). Honor `@media (prefers-reduced-motion: reduce)`.

## 6. Git & Verification Workflow

- **Verify before committing**: Run scoped checks for touched packages, then the project test suite, linter, typecheck, and `./scripts/verify.sh` after the final edit. Never claim an unverified or interrupted check passed.
- **Conventional Commits**: Use atomic commits with `feat:`, `fix:`, `perf:`, `docs:`, `refactor:`, `test:`, or `chore:` prefixes (e.g., `feat(auth): enforce constant-time token check`). Keep PRs focused (~500 lines / ~10 files max when practical).
- **Safe git execution**: Use `GIT_TERMINAL_PROMPT=0` in automation. Isolate concurrent agent runs in `git worktree` checkouts. Never run destructive commands (`reset --hard`, `push --force`) without explicit approval.
- **Zero leaked artifacts**: Never commit `.env`, secrets, local databases, `node_modules/`, `.venv/`, `target/`, or `dist/`.
- **Single source of truth**: Keep agent rules in `AGENTS.md` (with optional `CLAUDE.md -> AGENTS.md` symlink) instead of duplicating across tool-specific rule files.
