# ADR 0001: Modular monolith with Spring Modulith

Date: 2026-12-07 · Status: accepted

## Context
One developer, 4–6 hours a week. The domain has clear parts (ingestion,
analytics, AI classification, notifications) that should stay decoupled.

## Decision
Build a single Spring Boot application split into Spring Modulith modules.
Modules communicate through public `api` types and application events.
Boundaries are verified in tests (Modulith `verify()` / ArchUnit).

## Consequences
- One deployable, one database, simple local setup.
- Events can later move to RabbitMQ without changing module code.
- A module can be extracted into a service if ever needed; not planned.
