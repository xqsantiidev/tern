#!/usr/bin/env bash
# Creates labels, one milestone per week, and starter issues.
# Needs the GitHub CLI (gh) signed in: gh auth login
# Usage: bash scripts/seed-github-issues.sh [owner/repo]
set -euo pipefail
command -v gh >/dev/null || { echo "Install the GitHub CLI: https://cli.github.com"; exit 1; }

REPO="${1:-$(gh repo view --json nameWithOwner -q .nameWithOwner)}"
echo "Seeding $REPO"

TITLES=(
  "Week 0: Foundation and design system"
  "Week 1: Auth, data model, app shell"
  "Week 2: Applications core"
  "Week 3: Kanban, Today view, reminders"
  "Week 4: Listings ingestion v1"
  "Week 5: All majors, search, alerts"
  "Week 6: Documents and profile"
  "Week 7: Gmail connect and sending"
  "Week 8: Reply sync, suggestions, ghost detector"
  "Week 9: Contacts, warm paths, sequences"
  "Week 10: Interview and offer toolkit"
  "Week 11: Analytics"
  "Week 12: Landing, demo mode, motion pass"
  "Week 13: Hardening"
  "Week 14: Launch"
)

for t in "${TITLES[@]}"; do
  gh api "repos/$REPO/milestones" -f title="$t" -f description="See docs/ROADMAP.md" >/dev/null 2>&1 || echo "milestone exists: $t"
done

ISSUES=$(cat <<'DATA'
W0|setup|Create repo from starter and enable branch protection
W0|setup|Scaffold Next.js, Tailwind, shadcn/ui, Drizzle
W0|setup|Add Vitest, Playwright, axe, lint-staged, commitlint
W0|design|Implement design tokens and motion tokens
W0|docs|Write README vision and architecture placeholder
W0|setup|Verify CI is green on a fresh clone
W1|auth|Auth.js Google sign-in, sessions, protected routes
W1|data|First migration: users, profiles, companies, applications, application_events
W1|ui|App shell: sidebar, top bar, theme toggle, responsive layout
W1|ui|Command palette skeleton (Ctrl/Cmd+K)
W1|ux|Onboarding: term, fields, locations, work authorization
W1|test|Ownership tests: user A cannot read or write user B rows
W2|tracking|Application CRUD with Zod validation
W2|tracking|Status model and application_events timeline
W2|tracking|Table view: sort, filter, column chooser
W2|ui|Detail drawer with focus trap and timeline
W2|tracking|Duplicate detection warning
W2|tracking|Quick add from pasted URL (SSRF-safe)
W3|tracking|Kanban board with dnd-kit and optimistic updates
W3|a11y|Keyboard and menu alternative for drag and drop
W3|tracking|Today view: 48h actions, follow-ups, interviews
W3|notify|Reminders and daily digest email
W3|tracking|Calendar view and .ics export
W3|ux|Saved views and keyboard shortcuts
W4|discovery|Source adapter interface, runner and source_runs table
W4|discovery|Simplify and Pitt CSC adapter (check license, attribute)
W4|discovery|Greenhouse, Lever, Ashby adapters with slug config
W4|discovery|Normalization, company matching, dedupe_key
W4|ui|Inbox with filters and Save to pipeline
W4|test|Fixture-based adapter tests and idempotency test
W5|discovery|USAJOBS adapter (internships and Pathways)
W5|discovery|Adzuna adapter with caching and rate limits
W5|discovery|Field taxonomy and category mapping
W5|discovery|Full-text and trigram search; saved searches and digests
W5|discovery|Freshness checker and possibly_closed flag
W6|docs|Resume and cover-letter upload with versions
W6|security|Upload hardening: type and size limits, signed URLs
W6|profile|Profile and preferences driving Inbox ranking
W6|docs|Deterministic keyword match with explanation and tests
W7|email|Gmail OAuth (send scope) with encrypted token storage
W7|email|Composer: templates, variables, unfilled-variable hard fail
W7|email|Approval queue, daily cap, spacing, undo window
W7|email|Suppression list and unsubscribe-style line
W7|compliance|Start Google OAuth verification paperwork
W7|test|Cap, spacing and token-encryption tests
W8|email|Gmail watch and verified Pub/Sub push endpoint
W8|email|Sync from stored historyId, fallback sync, watch renewal
W8|email|Thread matching and rules-based classifier v1
W8|ux|Status suggestions with evidence snippet (user confirms)
W8|tracking|Ghost detector: derived flag and prompt
W8|test|Labeled email fixtures and accuracy report
W9|network|Contacts CRM and interactions
W9|network|CSV import for own connections export
W9|network|Warm-path suggestions with explainable score
W9|email|Follow-up sequences with per-step approval
W9|ai|BYOK AI drafts with source references and fact checker
W9|email|Bounce handling and contact invalidation
W10|prepare|Interview rounds, prep checklist, thank-you templates
W10|prepare|STAR story bank
W10|prepare|CS module as optional plugin (coding log, OA notes)
W10|offers|Offer comparison: weighted matrix and deadline countdown
W11|insights|Funnel and per-stage drop-off
W11|insights|Reply rate by channel, template, follow-up with Wilson intervals
W11|insights|Time to response and per-company response history
W11|insights|Season forecast from listing_snapshots
W11|insights|Weekly review report
W11|privacy|Data export and read-only share links
W12|landing|Landing page: hero, scroll narrative, sections
W12|landing|Instant demo sandbox with seeded data
W12|ux|Onboarding checklist, empty states, product tour
W12|seo|SEO, Open Graph images, sitemap, PWA
W12|motion|Motion audit and reduced-motion pass
W13|security|Authorization test sweep, rate limits, CSP, audit log
W13|privacy|Account deletion, privacy policy, terms, retention
W13|a11y|axe in CI plus keyboard and screen-reader pass
W13|reliability|Error boundaries, backups and restore drill
W13|test|E2E: sign in, add, drag, approve and send, delete account
W14|docs|Docs site, self-hosting guide, ADR index
W14|release|README demo, v1.0.0 tag and release notes
W14|launch|Launch posts and feedback form
W14|docs|Case study write-up
DATA
)

echo "$ISSUES" | cut -d'|' -f2 | sort -u | while read -r l; do
  gh label create "$l" --repo "$REPO" --force >/dev/null 2>&1 || true
done

echo "$ISSUES" | while IFS='|' read -r week label title; do
  [ -z "$week" ] && continue
  n="${week#W}"
  gh issue create --repo "$REPO" \
    --title "$title" \
    --label "$label" \
    --milestone "${TITLES[$n]}" \
    --body "Part of **${TITLES[$n]}**. Definition of done: see docs/ROADMAP.md. Add tests, an accessibility check, and a screenshot or clip to the PR." >/dev/null
  echo "created: [$week] $title"
done
echo "Done."
