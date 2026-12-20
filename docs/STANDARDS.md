---
title: Standards and Rationale
description: Why concise AGENTS.md works, YAML frontmatter schema, coding standards, and skills-first execution.
status: accepted
owner: platform
updated: 2026-12-20
tags: [agents, standards, docs, frontmatter, skills]
source_of_truth_for: [AGENTS.md design rules, docs frontmatter schema, coding standards]
---

# Standards and Rationale

`AGENTS.md` is the cross-tool open standard for repository-level AI agent instructions (supported by Codex, Claude Code, Cursor, Copilot, Zed, Aider, and Windsurf).

## Why Concise Beats Bloated

1. **Token budget & accuracy**: Long, auto-generated instruction files dilute attention and increase reasoning cost. Keep `AGENTS.md` under ~150 lines and under OpenAI Codex's 32 KB project cap.
2. **Non-obvious invariants only**: Document exact commands, architectural boundaries, and failure modes an agent cannot infer by reading `Cargo.toml` or `package.json`.
3. **Imperative & scannable**: Use short bullets, bold lead-ins, and explicit `Always` / `Never` rules rather than conversational prose.

## Documentation Frontmatter Schema

Every Markdown file under `docs/` must begin with YAML frontmatter:

```yaml
---
title: Document Title
description: One-line summary of what this document covers.
status: accepted # draft | accepted | deprecated
owner: platform
updated: 2026-12-20 # YYYY-MM-DD
tags: [topic, subsystem]
source_of_truth_for: [invariants or modules owned by this doc]
---
```

When behavior changes, update the owning doc and bump `updated` in the same commit.

## Coding Standards Summary

- **Design for testability**: Keep domain logic pure and isolate external I/O behind thin adapters so tests run offline in milliseconds.
- **Explicit error handling**: Never swallow errors or rely on `.unwrap()` / bare `except:` in production paths.
- **Meaningful comments**: Explain *why* a constraint, workaround, or invariant exists; avoid narrating obvious syntax.
- **Skills first**: When a specialized skill (`SKILL.md`) exists for a domain (UI, animation, Rust, TDD, code review, debugging), read and follow it before writing code.

## Reference Repositories & Inspirations

Patterns in this repository are distilled from production open-source `AGENTS.md` implementations:

| Repository | Pattern Adopted |
|---|---|
| [`agentsmd/agents.md`](https://github.com/agentsmd/agents.md) | Open standard format, **Always / Ask first / Never** tri-tier boundaries, scoped commands |
| [`openai/codex`](https://github.com/openai/codex) | 32 KB project cap, exhaustive `match`/`switch` (avoid wildcard `_`), never hand-edit generated files |
| [`vercel/next.js`](https://github.com/vercel/next.js) | Verify APIs against installed bundled docs/types, preserve dev server HMR, package-scoped filters |
| [`calcom/cal.diy`](https://github.com/calcom/cal.diy) | `import type`, direct imports over barrel files, minimal `select` queries, page-level auth checks, small PRs |
| [`supabase/supabase`](https://github.com/supabase/supabase) / [`agent-skills`](https://github.com/supabase/agent-skills) | Guard against stale training data; enforce security policies (RLS, `security_invoker`) at the boundary |
| [`getsentry/sentry`](https://github.com/getsentry/sentry) | Hierarchical subdirectory `AGENTS.md` loading, objective non-sycophantic tone, explicit commit attribution |
| [`astral-sh/ruff`](https://github.com/astral-sh/ruff) / [`uv`](https://github.com/astral-sh/uv) | Isolate scratch/repro files outside repo root so they do not inherit root configs; mirror sibling tests |
| [`zed-industries/zed`](https://github.com/zed-industries/zed) | Single cross-tool `AGENTS.md` source of truth (no fragmented `.cursorrules`/`.windsurfrules` drift) |
| [`anomalyco/opencode`](https://github.com/anomalyco/opencode) | Explicit acyclic package dependency direction (`core` → `protocol` → `server`) and `type(scope): summary` PRs |
