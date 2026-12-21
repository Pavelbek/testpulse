# CLAUDE.md — TestPulse

TestPulse ingests CI test reports (JUnit XML, later Allure), stores run history,
detects flaky tests and uses an LLM to classify why a test failed.
This is a learning + portfolio project: the owner is a QA automation engineer
growing into an AI-native backend engineer. Optimise for code he can understand
and explain, not for cleverness.

## Stack
- Java 25, Spring Boot 4.1 (Spring Framework 7), Maven wrapper (`./mvnw`)
- PostgreSQL + Spring Data JPA + Flyway (migrations in `src/main/resources/db/migration`)
- Spring Modulith: modules `ingestion`, `analytics`, `ai`, `notifications`
- Spring AI + Claude API (module `ai` only)
- Tests: JUnit 5, AssertJ, Testcontainers (PostgreSQL), RestAssured, ArchUnit
- Formatting: Spotless (palantir-java-format); coverage: JaCoCo

## Commands
- Build + all tests: `./mvnw verify`
- Unit tests only: `./mvnw test`
- Format: `./mvnw spotless:apply`
- Run locally: `docker compose up -d db && ./mvnw spring-boot:run`

## Package layout
`dev.testpulse.<module>` — each module has `api` (public types, events),
`internal` (everything else). Modules talk only through `api` types or
application events. Never import another module's `internal` package.

## Coding rules
- Controllers are thin: validate, map, delegate to a service. No business logic.
- DTOs are Java `record`s. Entities never leave the service layer.
- Errors: throw domain exceptions, map them to `ProblemDetail` in one `@RestControllerAdvice`.
- Constructor injection only, no field `@Autowired`.
- No secrets in code or `application.yml`; use env vars.
- Every schema change = a new Flyway migration. Never edit an applied migration.
- Prefer clarity over abstraction. No generic "BaseService" hierarchies.

## Testing rules
- Write or update tests BEFORE implementation when the task has acceptance criteria.
- Integration tests use Testcontainers, never H2.
- Each endpoint: happy path, validation error (400), auth (401/403), not found (404).
- Test names describe behaviour: `rejectsReportWithoutProjectKey()`.
- LLM calls are mocked in unit tests; real calls only in the `evals` profile.

## Workflow with the owner
- Start non-trivial tasks in plan mode; ask clarifying questions before coding.
- Keep changes small: one issue = one branch = one PR.
- After implementing, run `./mvnw verify` and report results honestly.
- When you use an unfamiliar Spring feature, add a 1–2 sentence explanation
  in the PR description so the owner can learn it.
- Do not change CLAUDE.md, CI workflows or `docs/review-rubric.md` unless asked.

## Language
- All code, comments, commit messages, PR descriptions, issues and docs are in English.
- Chat with the owner may be in Russian; never let it leak into the repository.

## Learned rules
<!-- Add a line here every time you correct Claude on the same thing twice. -->
- Do not add dependencies or features the owner declined in planning
