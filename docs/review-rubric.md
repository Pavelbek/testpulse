# Review rubric

Used by the AI reviewer on every PR and by the weekly mentor review.
Score 1–5. A phase is done when the average is >= 3.5 and no criterion is below 3.

| Criterion | 3 = acceptable | 5 = strong |
|---|---|---|
| Correctness & tests | happy path + main errors covered, CI green | edge cases, integration tests, tests read like a spec |
| Design & architecture | layers separated, no logic in controllers | module boundaries enforced by ArchUnit, decisions in ADRs |
| Code quality | readable, idiomatic Spring, no dead code | modern Java (records, sealed types), precise names and errors |
| Security & reliability | input validation, no secrets in code | idempotency, timeouts, rate limiting, access tests |
| AI-native process | plan in PR, journal kept, CLAUDE.md current | own skills/subagents/hooks in use, visible corrections of Claude |
| Understanding | answers 2 of 3 explain-back questions unaided | explains trade-offs and alternatives like in an interview |
