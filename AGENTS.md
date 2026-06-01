# AGENTS.md — Vino Drafter Agent

Coding standards for the Vino Drafter Agent project. Heavily based on the excellent standards from the OpenAI Agents SDK (the runtime we are adopting).

## Repository Structure

- Source: `src/vino_drafter/`
- Tests: `tests/`
- Legacy prototype (reference/migration only): original flat files from before PR1
- Design: See the reviewed design document in the bootstrap PR for the full architecture and 13-PR plan

## Workflow

```bash
make format
make lint
make typecheck
make test
make ci
```

Prefer `uv run` or Makefile targets.

## Key Rules

- Full sentences in comments, ending with period.
- Small focused changes.
- Pydantic v2 strict models (`extra='forbid', strict=True`) for public data.
- All external calls behind `MOCK_*` feature flags until hardened.
- Use structlog, never bare print in production paths.
- Preserve tracing context from the SDK.
- Tests + cassettes for anything touching real APIs.

## PRs

Small, independently valuable, matching the approved PR Plan in the design doc. Must pass `make ci`. Update architecture docs when relevant.

## Legacy

New work happens only in `src/`. Legacy files are for extraction of business rules and golden fixtures only.

This system handles real client contracts and payments. Build it with care.
