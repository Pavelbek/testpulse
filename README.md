# TestPulse

> Flaky-test detection and AI failure triage for any CI. Built with Java 25, Spring Boot 4 and Claude Code.

🚧 Work in progress — see [docs/PROGRESS.md](docs/PROGRESS.md).

## What it does
- Ingests JUnit XML reports from CI via REST
- Keeps run history and computes a flakiness index per test
- Classifies failures (product bug / test bug / infrastructure / flaky) with an LLM, measured by evals
- Notifies via webhook / Slack

## Stack
Java 25 · Spring Boot 4.1 · Spring Modulith · PostgreSQL · Flyway · Spring AI · RabbitMQ · Testcontainers · Docker

## Run locally
_Coming in Phase 1:_ `docker compose up`

## Built with Claude Code
This project is developed in an AI-native workflow:
- [CLAUDE.md](CLAUDE.md) — project rules for the agent
- `.claude/` — custom skills, subagents and hooks (from Phase 2)
- AI review on every PR against [docs/review-rubric.md](docs/review-rubric.md)
- [docs/ai-journal.md](docs/ai-journal.md) — what worked, where the AI was wrong

## Architecture decisions
- [ADR 0001 — Modular monolith](docs/adr/0001-modular-monolith.md)
