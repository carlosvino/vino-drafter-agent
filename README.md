# Vino Drafter Agent

Production-grade multi-agent system that automates 80-90% of architectural drafter intake for Vino Contracting.

**Status (Post-PR1 Bootstrap)**: Professional foundation established. Real agent functionality lands in subsequent PRs.

## Target Behavior

Given a trigger (primarily JobTread payment confirmation or GoHighLevel data):

- Extract contract scope from GoHighLevel
- Research property + jurisdiction data (Regrid, USGS, building codes)
- Run automated compliance and quality guardrails using modern agent primitives
- Generate professional, versioned drafter package (structured JSON + PDF + Google Drive links)
- Deliver with full audit trail and notifications

## Current State

- Clean `src/vino_drafter/` layout with modern Python packaging (uv)
- Tooling: ruff, mypy, pytest, pre-commit, GitHub Actions CI (lint + type + test + pip-audit + basic secret scanning)
- This project follows the reviewed 13-PR incremental plan from the design session (see the opening PR for the full design document, Key Decisions, and PR Plan)

The original CrewAI-based prototype files remain in the repo history and working tree for reference and migration.

## Development

```bash
uv sync --dev
make ci          # format-check + lint + typecheck + test
```

See AGENTS.md for standards (modeled on the OpenAI Agents SDK we are adopting).

## Roadmap

Follows the exact PR Plan from the design document:
- PR1 (this): Hygiene + tooling + CI (done)
- PR2: Strict Pydantic models + migration helpers
- PR3: First runnable OpenAI Agents SDK orchestration (with mocks)
- Later PRs: Real integrations, guardrails, Drive/PDF, webhooks, observability, deployment

The complete design (including Mermaid diagrams, alternatives considered, security model, and quantified goals) is the spec for this work.

## License

Proprietary — Vino Contracting.
