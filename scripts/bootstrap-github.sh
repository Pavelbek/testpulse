#!/usr/bin/env bash
# Creates labels, 7 phase milestones and the first issues for TestPulse.
# Run once from the repo root after `gh auth login`. Safe to re-run for labels;
# milestones/issues are skipped if they already exist.
set -euo pipefail

REPO=$(gh repo view --json nameWithOwner -q .nameWithOwner)
echo "Bootstrapping $REPO"

# --- Labels ---------------------------------------------------------------
gh label create backend  --color 1d76db --description "Spring / Java work"          --force
gh label create ai-skill --color 8250df --description "Claude Code technique"       --force
gh label create infra    --color 0e8a16 --description "CI, Docker, deploy"          --force
gh label create docs     --color c5def5 --description "README, ADR, journal"        --force

# --- Milestones (title|due date) ------------------------------------------
milestones=(
  "Phase 0: Foundation|2026-12-20"
  "Phase 1: Ingestion API|2027-01-17"
  "Phase 2: Analytics & security|2027-02-14"
  "Phase 3: AI features & evals|2027-03-14"
  "Phase 4: Async & integrations|2027-04-04"
  "Phase 5: Production readiness|2027-05-02"
  "Phase 6: Portfolio packaging|2027-05-23"
)
existing=$(gh api "repos/$REPO/milestones?state=all&per_page=100" -q '.[].title')
for m in "${milestones[@]}"; do
  title=${m%%|*}; due=${m##*|}
  if grep -Fxq "$title" <<<"$existing"; then
    echo "milestone exists: $title"
  else
    gh api "repos/$REPO/milestones" -f title="$title" -f due_on="${due}T23:59:59Z" >/dev/null
    echo "milestone created: $title"
  fi
done

# --- Issues ---------------------------------------------------------------
existing_issues=$(gh issue list --state all --limit 200 --json title -q '.[].title')
issue() { # title | milestone | labels | body
  if grep -Fxq "$1" <<<"$existing_issues"; then echo "issue exists: $1"; return; fi
  gh issue create --title "$1" --milestone "$2" --label "$3" --body "$4" >/dev/null
  echo "issue created: $1"
}

P0="Phase 0: Foundation"
issue "Install Claude Code CLI + JetBrains plugin" "$P0" "ai-skill" \
"- [ ] CLI installed, \`claude\` on PATH
- [ ] Plugin from JetBrains Marketplace, \`/ide\` connects to IntelliJ
- [ ] Try plan mode (Shift+Tab) and diff review in the IDE"
issue "Generate Spring Boot 4.1 skeleton with Claude (plan mode)" "$P0" "backend,ai-skill" \
"Acceptance criteria:
- Java 25, Maven wrapper, deps: Web, Data JPA, PostgreSQL, Flyway, Validation, Actuator, Testcontainers, Modulith
- Spotless + JaCoCo plugins configured
- \`./mvnw verify\` green, one Testcontainers context-load test
- Package root \`dev.testpulse\` as in CLAUDE.md"
issue "docker-compose with PostgreSQL" "$P0" "infra" \
"- \`docker compose up -d db\` starts Postgres 17
- App connects via env vars, no credentials in application.yml"
issue "Connect AI review: /install-github-app" "$P0" "infra,ai-skill" \
"- Secret CLAUDE_CODE_OAUTH_TOKEN present
- Keep our custom .github/workflows/claude-code-review.yml
- First PR receives a rubric-scored review"

P1="Phase 1: Ingestion API"
issue "Write a 1-page PRD for report ingestion" "$P1" "docs" \
"Act as the 'client'. Who sends reports, what format, limits, error cases, success metric."
issue "Domain model + Flyway migrations" "$P1" "backend" \
"Project, TestRun, TestCase, TestResult. Indexes for lookups by project and test name."
issue "POST /api/v1/runs: upload JUnit XML" "$P1" "backend" \
"- Validates project key and XML
- Persists run + results
- 400/404 via ProblemDetail
- Testcontainers + RestAssured tests written first"
issue "GET /api/v1/runs with pagination + OpenAPI docs" "$P1" "backend" \
"springdoc-openapi, sorted newest first, page size limit."

echo "Done. Open: https://github.com/$REPO/milestones"
