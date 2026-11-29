# Tern: Project Brief for AI Agents and Contributors

Working name: **Tern** (placeholder; final name undecided). Brief written 2026-11-28. This file is the single source of context for any AI agent or human joining the project. Read all of it before changing anything.

---

## 0. How to use this document

**Audience:** an AI coding agent working inside the repository at the developer's request, and any human contributor.

**Order of authority when sources disagree:**
1. The developer's current instruction in the chat.
2. This brief.
3. Decision records in `docs/adr/`.
4. Your own assumptions (avoid; ask instead).

If this brief disagrees with what you actually see in the repo, say so and ask. Do not silently pick one.

### Operating rules for the agent

1. Work on **one GitHub issue at a time**, in milestone order (Week 0, then Week 1, and so on), unless the developer says otherwise.
2. Never commit directly to `main`. Branch from the latest `main` using `feat/...`, `fix/...`, `chore/...`, or `docs/...`.
3. Use Conventional Commits (for example `feat: add kanban drag`). Keep commits small.
4. Open pull requests with the repo template and include `Closes #N` for the issue(s) addressed.
5. Before every commit run lint, type check and tests. Never claim something works unless you ran it. If a command fails, show the exact error text.
6. **Never commit secrets.** `.env.local` is git-ignored; only `.env.example` (placeholders) is tracked. Never print tokens, keys or email contents in logs, code or chat.
7. **Do not run `scripts/seed-github-issues.sh` again.** It already created 15 milestones and 81 issues; running it twice duplicates them.
8. Do not add features, refactors or dependencies outside the current issue without asking first. Dependencies not listed in section 17 need approval.
9. Verify versions and APIs against official documentation at install time. Next.js, Motion, Auth.js, shadcn/ui and the Gmail API change frequently. Do not rely on memory.
10. The developer is a student building this to learn and for their portfolio. After each meaningful step, give one or two sentences on what changed and why. Prefer clear code over clever code. Explain jargon the first time it appears.
11. Environment is **Windows with PowerShell** (Git Bash available for `.sh` scripts). Give commands that work in PowerShell, and say when Git Bash is required.
12. Follow the product rules in section 3. They are non-negotiable.
13. If a requirement is ambiguous, ask one concise question and propose a default.
14. Accessibility and reduced-motion support are requirements, not polish.

### Definition of done for any pull request

- Tests added or updated; `npm run lint`, `npm run typecheck` and `npm test` pass.
- Accessibility checked (keyboard path, visible focus, contrast, reduced motion).
- Docs or an ADR updated when behavior or a decision changed.
- No secrets, tokens or personal data in code, logs or fixtures.
- A screenshot or short clip is attached for UI changes.

---

## 1. Project snapshot

| Item | Value |
|---|---|
| Repository | `https://github.com/xqsantiidev/tern` |
| Local path | `C:\Developer\Projects\Tern` |
| Terminal app | Terax (terminal with Git panel and built-in AI agent) |
| OS / shell | Windows, PowerShell |
| Developer | Computer science student at UMBC, seeking CS internships; the app must serve all majors |
| Purpose | Portfolio and resume project; real tool for students; open source |
| Default branch | `main` |
| Planned timeline | 14 weeks at roughly 10 to 15 hours a week (Week 0 to Week 14) |

### Current state

Done:
- Starter kit pushed to GitHub: README, MIT license, contributing and security docs, issue and PR templates, Dependabot config, CI workflow, Docker Compose file, two ADRs, roadmap, helper scripts, and `design/` tokens and motion presets.
- Placeholders (`YOUR NAME`, `YOUR-EMAIL`, `YOUR-USER`) were replaced by the developer.
- Dependabot opened three pull requests (GitHub Actions version bumps). The developer reported resolving the conflict on one and finishing them. Verify `main` is up to date with `git pull`.
- 15 milestones and 81 issues were seeded from the roadmap.

Not done:
- The Next.js app does **not** exist yet (no `package.json`). CI skips until it does.
- Private vulnerability reporting is not enabled (GitHub offers it for public repositories; check repo visibility first).
- Branch protection on `main` is not enabled (turn on after Week 0 when CI runs).
- Node.js version on the developer's machine has not been verified (need 20.9 or newer; CI uses 24).
- Docker is not needed until Week 1 (database).

### Repository layout (starter)

```
tern/
  .github/
    ISSUE_TEMPLATE/ (bug_report.yml, feature_request.yml, config.yml)
    workflows/ci.yml
    PULL_REQUEST_TEMPLATE.md
    dependabot.yml
  design/ (tokens.css, motion.ts, README.md)
  docs/
    ROADMAP.md
    adr/ (0000-template.md, 0001-human-approved-sending.md, 0002-stack.md)
  scripts/ (bootstrap.sh, seed-github-issues.sh)
  .env.example  .gitignore  docker-compose.yml
  CONTRIBUTING.md  LICENSE  README.md  SECURITY.md
```

Notes:
- `scripts/bootstrap.sh` scaffolds Next.js into a temp folder, merges it without overwriting existing files, installs libraries, and runs the shadcn/ui init. Check `npx create-next-app --help` first, since flags change.
- `ci.yml` has a `check` job (lint, typecheck, test, build with a Postgres service) and an `e2e` job (runs only on `main` when `playwright.config.ts` exists). Both skip until the files they need exist.

---

## 2. Product vision

### One-line pitch
An open-source internship command center for students of every major: discover listings, track applications, run human-approved outreach, and learn from your own results.

### The problem
Students juggle many spreadsheets, email threads and half-remembered deadlines. A student post-mortem of 47 applications across 6 spreadsheets concluded that deadline tracking should be the primary feature, not a column. Students on r/internships describe sending 100 to 200 applications with mostly silence and ask for ghost prediction and interview reviews. Existing trackers handle the list but not the relationships, and cold-email tools for students are mostly closed, paid and built around volume.

### What already exists (so we do not pretend to be first)
- Trackers: Teal, Huntr, Simplify, JobShinobi, many Notion and spreadsheet templates.
- Open source: JobOps (self-hosted, Gmail sync, scraping), JobSync, ShortList, Trackr, many student Next.js + Prisma CRUD repos.
- Listings: the SimplifyJobs / Pitt CSC GitHub repo (tech internships, structured data file updated daily).
- Student cold-outreach tools: Whali, Lynx Reach, InTouch, FetchrLy, Elvixs, SmartReach.

Conclusion: a basic tracker is not distinctive. Distinctiveness must come from the layers above CRUD, executed with high engineering quality.

### Differentiators (the thesis)
1. **One timeline per company:** applications, emails, replies, contacts, interviews and offers together.
2. **Deadline-first Today screen:** the home page answers "what do I do next?"
3. **Human-approved outreach with guardrails:** approval queue, daily cap, spacing, suppression list, undo window, audit log.
4. **Honest analytics:** reply rates with confidence intervals and minimum-sample warnings, computed from the user's own data.
5. **Warm-path suggestions:** surface people you already share context with at a company (explainable scoring).
6. **All majors:** field taxonomy and non-tech sources (for example USAJOBS), with optional modules such as the CS prep module.
7. **Self-hostable and privacy-first:** bring-your-own AI key, export and delete everything, least-privilege scopes.
8. **Instant demo mode:** a no-login sandbox with seeded data so recruiters can try it in seconds.

### Research notes that shaped the design (treat vendor statistics as marketing)
- Referral applicants showed advantages at both the interview and offer stages in a classic study of a large retail bank (Fernandez and Weinberg, 1997). Popular articles quote bigger conversion gaps from secondary sources; treat those as directional only.
- A large LinkedIn study (about 20 million users, published in Science, 2022) found weak ties helped most when people already shared some mutual connections. Warm-path ranking should favor shared context, not volume.
- Free listing sources: USAJOBS Search API (free key, identifying User-Agent email required, internship and Pathways roles); Adzuna free developer tier with small rate limits; Greenhouse, Lever and Ashby public job-board endpoints. The old Indeed Publisher API no longer exists. Sources disagree on Adzuna limits; check current terms.
- Gmail: sending scope is "sensitive"; reading scopes are "restricted" and require extra verification and a security assessment when message data is stored on servers. Free Gmail allows up to 500 sends a day, but experienced senders stay far lower and blocks can come from bounces and complaints well below that cap.
- Instagram, TikTok and YouTube content was not directly researchable by the tools available; the developer may add their own notes on student vocabulary before building the landing page.

---

## 3. Non-negotiable product rules

1. **No email leaves the system without explicit user approval.** AI may draft; it never approves or sends. (See ADR 0001.)
2. **No status change or deletion happens silently.** The system may suggest; the user confirms. Anything destructive is reversible (undo or soft delete) where feasible.
3. **Least privilege.** Request the narrowest OAuth scopes; explain each before the consent screen.
4. **Tokens and secrets are encrypted at rest and never logged.** Email bodies are not logged and are stored only if the user opts in.
5. **AI uses only user-provided facts** (resume text, contact notes, listing text, template). Each personalized sentence shows its source. Missing facts become visible placeholders, never guesses.
6. **Every AI feature has a manual path** and works when no AI key is configured.
7. **No scraping of sites that forbid it, and no LinkedIn scraping.** Use official or public endpoints and user-supplied imports.
8. **Statistics show uncertainty.** Always show intervals and minimum-sample warnings; never declare a winner from tiny samples.
9. **Accessibility:** WCAG 2.2 AA on core flows; full keyboard operation including a keyboard alternative to drag and drop; respect `prefers-reduced-motion`.
10. **Privacy:** full data export and full account deletion (including OAuth revocation and token deletion) before any public sign-up.

---

## 4. Scope

### Goals (v1)
Deadline-first tracking, multi-source listings for all majors, resume versions, approved Gmail outreach with reply detection, contacts and warm paths, interview and offer tools, analytics, read-only share link, polished landing page with demo mode, production-grade security, accessibility and tests.

### Non-goals (v1)
Auto-applying to jobs; fully automatic sending; scraping forbidden sites; employer accounts or a public job board; native mobile apps (responsive installable web app only); selling or sharing user data.

### Personas
- **Maya, CS junior:** 60+ applications for summer software roles; needs deadlines, referrals, interview prep, the CS module.
- **Daniel, biology sophomore:** research, lab and clinical-exposure internships; emails to professors and program coordinators; needs outreach tooling and a field-aware feed.
- **Priya, first-generation business student:** small network; needs warm-path hints, templates and a weekly routine.
- **Alex, career advisor (secondary):** receives a read-only share link from a student.

---

## 5. Functional requirements

Priority: **M** must (v1), **S** should (v1 if time), **C** could (after v1).

### Accounts and profile
- ACC-1 (M) Google sign-in, sign-out, session expiry and revocation.
- ACC-2 (M) Onboarding: target term (for example Summer 2027), fields or majors, locations, work-authorization flags, pay preference.
- ACC-3 (M) Full data export (JSON and CSV) and full account deletion.
- ACC-4 (C) More identity providers (Microsoft, email link).

### Discovery
- DIS-1 (M) Aggregate listings from pluggable sources into one schema.
- DIS-2 (M) Search and filters: term, field, location, remote, paid, sponsorship, posted date.
- DIS-3 (M) Save to pipeline in one action (creates an application in Interested, keeps a link to the listing).
- DIS-4 (S) Saved searches with daily or weekly digest alerts.
- DIS-5 (S) Freshness checker, a "possibly closed" flag, and a "closing soon" flag for listings whose `closes_at` falls inside a user-set window.
- DIS-6 (C) Season forecast from historical posting dates.

### Tracking
- TRK-1 (M) Application CRUD with internship fields (term, deadline type, work mode, pay, source channel).
- TRK-2 (M) Status model and an event history row for every change.
- TRK-3 (M) Table, Kanban, calendar and Today views over the same data.
- TRK-4 (M) Reminders with snooze; email digest at a chosen local time.
- TRK-5 (M) Duplicate detection warning on create.
- TRK-6 (S) Quick add from a pasted URL (SSRF-safe), plus a drag-to-bookmarks bookmarklet that captures the listing URL from the current tab.
- TRK-7 (S) `.ics` export for deadlines and interviews.
- TRK-8 (S) CSV/spreadsheet import of an existing tracker: column mapping, dry-run preview with per-row errors, duplicate detection, and an undoable single batch.

### Documents
- DOC-1 (M) Resume and cover-letter versions linked to applications.
- DOC-2 (S) Deterministic keyword match between a listing and a resume, with explanations of matched and missing terms.

### Outreach
- OUT-1 (M) Connect Gmail with send scope; tokens encrypted at rest.
- OUT-2 (M) Composer with templates, variables, and a hard failure if any variable is unfilled.
- OUT-3 (M) Approval queue; nothing sends from a draft without explicit approval.
- OUT-4 (M) Daily cap (default 20), randomized spacing, suppression list, 10 to 20 second undo window.
- OUT-5 (M) Reply sync by thread; a reply cancels pending follow-ups.
- OUT-6 (S) Follow-up sequences (initial plus up to two follow-ups), each approved before queuing.
- OUT-7 (C, post-v1) Optional bring-your-own-key AI drafts from user-provided facts only, with visible sources. Deferred: templates with hard variable checks ship first and cover the same job without the fact-checking risk.
- OUT-8 (C) Outlook and Microsoft 365 support.

### Network
- NET-1 (M) Contacts: company, role, how you know them, last and next touch, notes.
- NET-2 (S) CSV import of the user's own connections export.
- NET-3 (S) Warm-path suggestions on a saved listing.
- NET-4 (S) Coffee-chat log and follow-up reminders.

### Interviews and offers
- INT-1 (M) Interview rounds with prep checklist, notes and outcome.
- INT-2 (S) STAR story bank tagged by competency.
- INT-3 (S) CS module (coding-practice log, online-assessment notes) as an optional plugin, off by default for other majors.
- OFF-1 (M) Offer records, side-by-side comparison, weighted decision matrix, deadline countdown.

### Analytics and sharing
- ANA-1 (M) Funnel and per-stage drop-off.
- ANA-2 (M) Reply rate by channel, template and follow-up number with Wilson intervals and minimum-sample warnings.
- ANA-3 (S) Weekly review report with three suggested actions.
- ANA-4 (S) Read-only share link (expires, revocable, contacts hidden by default).

### Non-functional requirements
- NFR-1 Performance: LCP 2.5 s or better, INP 200 ms or better, CLS 0.1 or better on landing and Today pages; list interactions under 100 ms on 5,000 rows (virtualized).
- NFR-2 Accessibility: WCAG 2.2 AA on core flows.
- NFR-3 Security: ownership checks on every query; encrypted secrets; rate limiting; audit log for sends and exports.
- NFR-4 Privacy: least-privilege scopes; store minimum email content; documented retention.
- NFR-5 Reliability: ingestion and sync jobs idempotent with retries and visible failures.
- NFR-6 Portability: one command runs the dependencies locally via Docker Compose.
- NFR-7 i18n-ready: strings in message files; dates and time zones use the user's time zone.

---

## 6. Information architecture and key flows

**Public:** Landing, Demo (sandbox), Privacy, Terms, Docs, Open-source page.

**App (signed in):**
- **Today** (default): due in 48 hours, follow-ups, interviews, suggestions, ghost prompts.
- **Inbox:** listings feed, filters, saved searches.
- **Pipeline:** Kanban, table and calendar toggle; saved views.
- **Application detail:** overview, timeline, documents, contacts, outreach threads, interview rounds, notes.
- **Network:** contacts, warm paths, coffee chats.
- **Outreach:** approval queue, scheduled, sent, replies, templates, sequences.
- **Prepare:** stories, questions, CS module, mock interview.
- **Offers:** comparison workspace.
- **Insights:** funnel, channels, response history, forecast, weekly review.
- **Settings:** profile, notifications, connected accounts, AI keys, data export and deletion, share links.
- **Command palette** (Ctrl/Cmd+K) everywhere.

**Flows**
1. *Discover to apply:* Inbox, filter, open listing, Save (application created in Interested, event logged), set deadline, attach resume version, mark Applied (event logged, reminder created).
2. *Warm outreach:* open saved listing, see warm paths, pick contact, choose template, draft (manual or AI with sources), review, Approve, queue sends within caps, thread linked to the application.
3. *Reply handling:* Gmail notification, sync from stored history ID, match thread, classify, show suggestion with evidence snippet, user confirms status change, pending follow-ups cancelled.
4. *Ghost handling:* no events for N days, Today shows a prompt, user follows up, snoozes or archives.
5. *Offer decision:* add offers, set weights, compare, deadline banner, mark Accepted, then review remaining active applications for withdrawal.

---

## 7. Domain model

All user-owned tables carry `user_id`, `created_at`, `updated_at`, and are accessed only through data-access helpers that require a user ID. UUID primary keys. Soft delete (`deleted_at`) wherever undo is promised.

- **users:** id, email, name, avatar, time_zone, locale.
- **profiles:** user_id, school, graduation_term, fields[], locations[], work_auth flags, pay_preference, ai_provider, ai_key_encrypted (optional), modules_enabled[].
- **companies:** id, name, normalized_name, domain, careers_url, size_band, notes. Unique on normalized_name plus domain.
- **listings** (global, shared reference data, no personal data): id, source, source_id, company_id, title, description_text, locations[], term, field, remote_mode, paid, sponsorship, posted_at, closes_at, url, dedupe_key, status (active, possibly_closed, closed), first_seen_at, last_seen_at. Unique on (source, source_id); index on dedupe_key.
- **listing_snapshots:** listing_id, seen_at, status, hash (powers the season forecast).
- **source_runs:** id, source, started_at, finished_at, fetched, inserted, updated, failed, error_summary.
- **applications:** id, user_id, company_id, listing_id (nullable), role_title, term, location, work_mode, pay_text, deadline_at, deadline_type (fixed, rolling), status, source_channel (apply, cold_email, referral, campus, other), resume_version_id, notes, archived_at.
- **application_events:** id, application_id, type (created, status_changed, note, email_sent, email_received, interview_scheduled, reminder, suggestion_accepted), from_status, to_status, payload (minimal JSON), occurred_at, actor (user, system).
- **contacts:** id, user_id, name, email (nullable), company_id, role, relationship (alumni, recruiter, professor, friend, other), how_met, shared_context[] (school, club, past employer), last_touch_at, next_touch_at, notes, invalid_email.
- **interactions:** id, contact_id, kind (coffee_chat, call, message, event), occurred_at, notes.
- **email_accounts:** id, user_id, provider, address, scopes[], refresh_token_encrypted, key_id, history_id, watch_expires_at, status.
- **templates:** id, user_id, name, subject, body, variables[], kind (cold, follow_up, thank_you, referral_ask).
- **outreach_threads:** id, user_id, application_id (nullable), contact_id, provider_thread_id, state, last_activity_at.
- **outreach_messages:** id, thread_id, direction (out, in), provider_message_id, subject, body_snippet, body_stored (nullable, off by default), state, scheduled_for, approved_at, approved_by, sent_at, failure_reason, source_facts (JSON recording where each personalized line came from).
- **sequences / sequence_steps:** ordered steps with delay_days and template_id; approval always required.
- **suppression_list:** user_id, email, reason (do_not_contact, bounced, replied_unsubscribe, manual), created_at.
- **documents / resume_versions:** file reference, label, extracted_text, skills[], uploaded_at.
- **reminders:** id, user_id, application_id (nullable), due_at, kind, snoozed_until, done_at.
- **saved_searches:** id, user_id, filters (JSON), cadence, last_sent_at.
- **interview_rounds:** id, application_id, round_label, scheduled_at, interviewer, prep_checklist (JSON), notes, outcome.
- **stories (STAR):** id, user_id, title, situation, task, action, result, tags[].
- **offers:** id, application_id, pay, housing_stipend, location_cost_index, work_mode, return_offer_note, deadline_at, weights (JSON), score_cache.
- **share_links:** id, user_id, token_hash, scope (pipeline_readonly), expires_at, revoked_at, hide_contacts.
- **audit_log:** id, user_id, action (send, export, delete, connect, disconnect), target, ip_hash, occurred_at.

**Indexes to plan:** applications (user_id, status) and (user_id, deadline_at); listings full-text (GIN on title plus description) and trigram on company name; application_events (application_id, occurred_at); outreach_messages (thread_id, sent_at); reminders (user_id, due_at).

---

## 8. State machines

### Application status
Forward moves are free; backward moves require confirmation and are logged.
- Interested, Preparing, Applied.
- From Applied: Online assessment, Phone screen, Interview, Offer, Rejected, Withdrawn.
- From Offer: Accepted or Declined.
- **Ghosted is derived, not stored.** An application at Applied or later with no events for N days (default 21 for rolling roles; 30 days after the deadline for fixed roles). It never overrides a real status and clears as soon as any event arrives.

### Outreach message state
`draft` to `pending_approval` to `approved` to `scheduled` to `sending` to `sent`. Side exits: `cancelled` (user action, or automatically on reply), `failed` (retryable up to a limit), `bounced`. Incoming messages are stored with direction `in`.
- A message leaves `draft` only if all variables are filled and the recipient is not suppressed.
- A reply on a thread cancels all scheduled follow-ups on that thread.
- A bounce adds the address to the suppression list and marks the contact's email invalid.

---

## 9. Listing ingestion

**Adapter contract:** every source implements `id`, `fetch(since?)`, `normalize(raw)`, `healthCheck()`. Adapters never write to the database; a runner does.

**Runner:** scheduled per source; idempotent upserts on (source, source_id); writes a `source_runs` row; failures are isolated per source; exponential backoff; concurrency of 1 per source; identifying User-Agent (required by USAJOBS); respects robots.txt and rate limits.

**Sources at v1**
- Simplify / Pitt CSC repo data file (check its license; attribute in the UI; cache with ETag).
- Greenhouse, Lever and Ashby public job-board endpoints for company slugs kept in a config file.
- USAJOBS Search API (internship and Pathways hiring paths).
- Adzuna (secondary; heavily cached; small free tier).
- Manual add and pasted URL.

**Normalization**
- `dedupe_key` = lowercase company + normalized title + sorted locations + term.
- Company match by normalized name, then domain. Fuzzy matches go to a review queue and are never auto-merged.
- Term inferred from title and description (for example "Summer 2027"); unknown stays null.
- Field mapping from source categories to the app taxonomy: Computer Science, Engineering, Biology and Life Sciences, Business, Finance, Health, Education, Arts and Media, Public Service, Other.

**Freshness:** a daily job rechecks active listings older than N days; a 404 or closed-page marker sets `possibly_closed`; a listing whose `closes_at` falls inside the user's closing-soon window (default 7 days) is flagged `closing_soon`. Both flags are advisory, never a status change, and the user can always override.

---

## 10. Email subsystem

**Scopes:** hosted app uses the send-only scope. Reply reading uses a restricted scope, so build it for self-host or Google's testing mode (up to 100 test users) first. Request each scope separately with a plain-language explanation before Google's consent screen. Start Google's OAuth verification paperwork early (around Week 7) if a public launch is planned (privacy policy URL, homepage, demo video, scope justification).

**Token handling:** envelope encryption of refresh tokens with a key from the environment or a KMS; support key rotation; revoke on disconnect; never log tokens.

**Sending**
- A queue worker picks `scheduled` messages whose time has arrived.
- Enforces: per-user daily cap (default 20), minimum randomized spacing between sends, and at most one initial message per recipient per company per week.
- Preflight checks immediately before sending: variables filled, recipient not suppressed, account active, user under cap.
- Undo window of 10 to 20 seconds after approval before a message becomes `scheduled`.

**Reply sync**
- On connect, call `users.watch` for the inbox label and store the returned `historyId`.
- A Pub/Sub push endpoint verifies the push token (JWT audience and issuer) and only enqueues a sync job.
- The job calls `history.list` starting from the **stored** `historyId` (not the ID inside the notification), fetches new messages in known threads only, then updates the stored `historyId`.
- A periodic fallback sync covers delayed or dropped notifications. A daily job renews the watch before it expires.
- Only threads that originated from Tern (or are explicitly linked) are processed. Do not read unrelated mail.

**Classifier v1 (rules):** out-of-office, auto-reply, rejection, interview invitation, scheduling request, referral offer. Output is label, confidence and an evidence snippet. Low confidence shows as "needs review". A bring-your-own-key AI classifier may sit behind the same interface but can only add labels; it never changes status.

**Storage minimization:** by default store headers, snippet and classification only; full bodies only if the user opts in. Logs contain no tokens or bodies.

**AI drafting rules (post-v1, OUT-7 only):** these apply if and when AI drafts ship. Inputs limited to resume text, contact notes, listing text and the template; every personalized sentence carries a hoverable source reference; missing facts become visible placeholders; a post-check rejects drafts containing company or person facts not present in the provided context. Until then, composing is manual or template-based, and every AI feature must still have a manual path (rule 6).

---

## 11. Analytics definitions

- **Funnel stages:** Interested, Applied, Screen (online assessment or phone), Interview, Offer; conversion between consecutive stages over a chosen window.
- **Reply rate:** replies divided by delivered outreach messages (excluding bounces), grouped by channel, template or follow-up number.
- **Wilson score interval (95%):** for k successes out of n, let p = k/n and z = 1.96. Bounds = ( p + z^2/(2n) +/- z * sqrt( p(1-p)/n + z^2/(4n^2) ) ) / ( 1 + z^2/n ).
- **Minimum samples:** label a rate "early" below n = 10; do not compare two groups unless both have n of at least 20; always show the interval.
- **Comparing templates:** show both intervals; call a difference "likely" only if the intervals do not overlap and the minimum samples are met.
- **Time to first response:** median and 90th percentile by channel.
- **Warm-path score (explainable):** per contact at a company add 3 for a direct relationship, 2 for same school, 1 each for shared club or past employer, plus 1 if last touch was within 90 days. Always show the reasons, not just the number.
- **Season forecast:** earliest and median posting date per company per term from `listing_snapshots`; shown only with at least two observed seasons.

---

## 12. Interfaces

Prefer React Server Components and Server Actions for the app; route handlers for webhooks, cron and exports. Every action validates input with Zod, checks the session, checks ownership, and returns typed results.

- **Applications:** create, update, change status, archive, duplicate-check, bulk update.
- **Listings:** search, save, dismiss, report-wrong.
- **Outreach:** createDraft, approve, cancel, sendNow (still approval-gated), pauseSequence.
- **Webhooks and jobs (route handlers):** `/api/gmail/push` (Pub/Sub, verified), `/api/cron/ingest`, `/api/cron/digest`, `/api/cron/renew-watch`, `/api/cron/freshness`. Each is protected by a secret header and rate limited.
- **Exports:** `/api/export` streams JSON or CSV for the signed-in user only.
- **Rate limits:** auth attempts, send actions, search, share-link views, public demo endpoints.

---

## 13. Security and privacy

| Threat | Control |
|---|---|
| Cross-tenant data access | One data-access layer that requires a user ID; automated tests that attempt cross-user reads and writes |
| Token theft | Envelope encryption, key rotation, revoke on disconnect, never log secrets |
| Abuse of sending | Caps, spacing, approval, suppression list, audit log, alerts on send spikes |
| XSS and injection | Output encoding, strict Content-Security-Policy, parameterized queries, sanitize HTML from emails and listings |
| Upload risks | Type and size limits, private storage, signed URLs, scanning hook |
| SSRF (URL quick-add, link checker) | Allow only http and https, block private address ranges, set timeouts and size caps |
| Dependency risk | Pinned versions, Dependabot, secret scanning, review new packages |
| Share-link leakage | Hashed tokens, expiry, revocation, contacts hidden by default |

**Privacy commitments:** plain-language data inventory in the docs (what, why, how long, how to delete); account deletion removes rows, files and tokens and revokes OAuth access; listings are shared reference data with no personal data; no third-party ad or behavioral tracking; any product analytics are opt-in, aggregated and self-hostable.

---

## 14. Design system and motion

**Tone:** calm, confident, a little playful at success moments; dense but never cluttered.

**Tokens:** the starter provides `design/tokens.css` (light and dark themes, colors, radii, shadows, motion variables, reduced-motion rule) and `design/motion.ts` (duration, easing, spring presets, `fadeUp`, `drawerRight`, `staggerDelay`).
- Color: 10-step neutral scale per theme, one accent, semantic roles (success, warning, danger, info). Status color always paired with an icon or label. Verify text contrast on every status color in both themes.
- Type: clean sans (Geist or Inter) for the app; optional display face for landing headlines; scale 12, 14, 16, 18, 24, 32, 48; tabular numerals for counts and money.
- Spacing and radius: 4 px base, 8 px grid; radii 6, 10, 16 px.
- Density: comfortable and compact modes. Dark and light themes from day one.

**Motion rules**
- Motion explains state change; it is never decoration.
- UI transitions 120 to 300 ms; longer motion only for onboarding and the landing page.
- Durations: fast 120 ms, base 200 ms, slow 320 ms, page 450 ms.
- Springs for things you touch (drag, drawers); eased tweens for fades and color.
- Animate `transform` and `opacity`; avoid animating layout properties on large lists.
- Stagger only the first screenful of a list (about 30 ms per item).
- Respect `prefers-reduced-motion`: wrap the app in Motion's `MotionConfig` with `reducedMotion="user"` and keep the CSS rule in `tokens.css`. Never hide content behind an animation.

**Tool choices:** Motion for React (package `motion`, import from `motion/react`) for enter and exit, layout animation and gestures; React View Transitions for list-to-detail transitions; GSAP (free, including ScrollTrigger) only for the landing page scroll narrative; plain CSS for hover states, skeleton shimmer, focus rings and theme changes.

**Signature moments (do these well):** drag a card while columns re-count; command palette opens with soft scale and blur; status pill morphs color and label; send flow ends in a calm check; funnel chart draws once.

**Components to build once and reuse:** button, input, select, combobox, date picker, tabs, dialog, drawer, popover, tooltip, toast, command palette, data table, Kanban column and card, status pill, filter chip, empty state, skeleton, stat card, chart wrapper with table fallback, file dropzone, stepper.

**Accessibility specifics:** visible focus ring everywhere; skip link; keyboard path and a "Move to..." menu alternative for drag and drop; live regions for async results and undo toasts; charts expose data as a table and a text summary; labels and error messages tied to form fields.

---

## 15. Quality bars

**Performance:** landing LCP 2.5 s or better on a mid-range phone over a throttled connection; under 170 KB compressed JavaScript on first load (the lazy-loaded scroll-narrative chunk excluded); lists over 200 rows virtualized; server p95 under 300 ms for reads and 600 ms for writes (excluding third-party calls); responsive images, subset fonts. Target Lighthouse 95 or higher on landing and Today.

**Testing**
- Unit (Vitest): status transitions, dedupe key, variable filling, caps and spacing, Wilson interval, warm-path score, match score, classifier rules.
- Integration: data-access layer with ownership checks against a real test database; adapter normalization on recorded fixtures (no live network in CI).
- E2E (Playwright): sign in, onboarding, add application, drag status, save listing, approve and send to a test inbox, receive a reply, delete account.
- Accessibility: axe on core pages in CI plus a manual keyboard and screen-reader pass each release.
- Visual: screenshot checks for key screens in both themes.
- Resilience: retries, idempotency, a failing adapter.

**Observability:** error tracking with source maps; structured logs with request IDs and redaction; dashboards for ingestion health, queue depth, send results, sync lag, watch expiry, digest delivery; alerts for two failed ingestion runs, send failure spikes, sync lag, and watch expiry.

---

## 16. Environments and configuration

- **Environments:** local (Docker Compose), preview (per pull request), production.
- **Docker Compose services:** `db` (Postgres 17), `mailpit` (local SMTP at port 1025, web UI at 8025). The `web` and `worker` services are added later.
- **Migrations:** run in CI before deploy; backward-compatible by default. Daily database backups with a tested restore.

**Environment variables** (see `.env.example`; real values only in git-ignored `.env.local` or the host's secret store):
`DATABASE_URL`, `AUTH_SECRET`, `AUTH_GOOGLE_ID`, `AUTH_GOOGLE_SECRET`, `TOKEN_ENCRYPTION_KEY` (32-byte base64), `PUBSUB_TOPIC`, `PUBSUB_AUDIENCE`, `RESEND_API_KEY`, `SMTP_URL`, `USAJOBS_API_KEY`, `USAJOBS_USER_AGENT_EMAIL`, `ADZUNA_APP_ID`, `ADZUNA_APP_KEY`, `STORAGE_BUCKET`, `STORAGE_ACCESS_KEY`, `STORAGE_SECRET_KEY`, `SENTRY_DSN`, `CRON_SECRET`. Users' own AI keys are stored encrypted per user in the database, never in environment variables.

---

## 17. Technology decisions

Pin exact versions when installing and verify against official docs. Notes reflect November 2026.

- **Framework:** Next.js 16.x, App Router. Version 16.4 (October 2026) recommends Cache Components for every new app and enables them by default in `create-next-app`; it ships with React 19.3. View Transitions are available from React 19.2.
- **Language/UI:** TypeScript (strict), Tailwind CSS, shadcn/ui (Radix primitives), lucide-react.
- **Animation:** `motion` (formerly Framer Motion; sources disagreed on whether the current major is 12 or 13, so check npm); GSAP only for the landing scroll narrative.
- **Drag and drop:** dnd-kit (check current package names before installing).
- **Command palette:** `cmdk`.
- **Database:** Postgres (Neon or Supabase) with Drizzle ORM and migrations; full-text search (`tsvector`) plus `pg_trgm`.
- **Auth:** Auth.js (installed as `next-auth@beta` by the bootstrap script; confirm the current package and version) with Google first. Keep sign-in scopes separate from Gmail scopes.
- **Jobs:** Inngest or Trigger.dev for retries and step functions; Vercel Cron or GitHub Actions acceptable at first.
- **App email:** Resend (digests, reminders). Gmail API is only for the user's own outreach.
- **AI (post-v1 only; see OUT-7):** Vercel AI SDK behind a project-owned `LLMProvider` interface; bring-your-own-key. Nothing in Weeks 0 to 14 depends on this.
- **Files:** Supabase Storage, Cloudflare R2 or UploadThing.
- **Quality:** Vitest, Playwright, axe-core, ESLint, Prettier, Zod at every boundary, Sentry.
- **Hosting:** Vercel plus Neon or Supabase free tiers; Docker Compose for self-hosting.

Libraries the bootstrap script installs: `motion`, `zod`, `drizzle-orm`, `postgres`, `next-auth@beta`, `cmdk`, `lucide-react`, `date-fns`; dev: `drizzle-kit`, `vitest`, `@vitest/coverage-v8`, `@playwright/test`, `@axe-core/playwright`, `prettier`, `husky`, `lint-staged`, `@commitlint/cli`, `@commitlint/config-conventional`; plus `npx shadcn@latest init`.

**Open decisions (record each as an ADR when decided):** Neon vs Supabase; Inngest vs Trigger.dev vs cron; hosted verification path vs self-host-first for reply reading; license choice (MIT is the current default); community-submitted listings in v1; final product name and domain.

---

## 18. Git and GitHub conventions

- Trunk-based development: short-lived branches, squash merge into `main`.
- Branch names `feat/...`, `fix/...`, `chore/...`, `docs/...`. Conventional Commits.
- One milestone per week (15 total: Week 0 to Week 14). Issues are labeled by area (setup, design, docs, auth, data, ui, ux, test, tracking, a11y, notify, discovery, security, profile, email, compliance, network, ai, prepare, offers, insights, privacy, landing, seo, motion, reliability, release, launch).
- Pull request template checklist: tests, accessibility, docs, screenshots, no secrets.
- Required checks once CI is live: lint, types, unit; E2E on `main`; accessibility.
- Turn on branch protection for `main` after Week 0 (require pull request and passing checks).
- Dependabot opens weekly update PRs. Merge them one at a time. If one conflicts, comment `@dependabot rebase` on it.
- Keep an ADR for every decision with a trade-off. Existing ADRs: 0001 human-approved sending; 0002 stack.

---

## 19. Roadmap: 14 weeks

Each week ends with a 15 to 30 second recorded clip of the feature working (used for the README and demo). A week is done only when its definition of done is true.

**If behind, cut in this order:** AI drafting (already deferred to post-v1; do not pull it forward); Week 10 CS module; extra sources beyond USAJOBS; season forecast and share links; relationship graph and mock interviewer.

### Week 0: Foundation and design system
Build: scaffold Next.js, Tailwind, shadcn/ui, Drizzle; add Vitest, Playwright, axe, lint-staged, commitlint; wire `design/tokens.css` and `design/motion.ts` into `src/`; page-transition shell, global focus ring, light and dark themes; README vision and architecture placeholder.
Done when: `npm run dev`, `npm test` and `npm run build` pass on a fresh clone; CI is green; the empty shell renders in both themes.

### Week 1: Auth, data model, app shell
Build: Auth.js with Google, sessions, protected routes, sign-out, delete-account stub; first migration (`users`, `profiles`, `companies`, `applications`, `application_events`); app shell (collapsible sidebar, top bar, theme toggle, responsive); command palette skeleton; onboarding step 1 (term, fields, locations, work authorization).
Polish: sidebar collapse animation, route fade-slide, skeleton screens.
Done when: a new user can sign in, onboard and land on an empty Today page; ownership tests prove user A cannot read or write user B's rows.

### Week 2: Applications core
Build: status model (Interested, Preparing, Applied, Online assessment, Phone screen, Interview, Offer, Accepted, Rejected, Withdrawn; Ghosted derived); CRUD with Zod; table view with sort, filter and column chooser; detail drawer with timeline (every change writes an event); duplicate warning; quick add from pasted URL (SSRF-safe) and its bookmarklet variant; CSV/spreadsheet import with column mapping, dry-run preview and an undoable batch (stretch: drop the import to Week 3 if the week slips).
Done when: 50 seeded applications render with interactions under 100 ms; keyboard-only add and edit works.

### Week 3: Kanban, Today view, reminders
Build: Kanban with dnd-kit and optimistic updates (rollback with toast on server rejection); keyboard and menu alternative to drag; Today view (48-hour actions, follow-ups, interviews) as the default landing page; in-app reminders and daily digest email via Resend (time-zone aware, snooze and done); calendar view and `.ics` export; saved views; shortcuts (`N` new, `/` search, `1` to `4` switch view).
Polish: card lift on drag, drop settle spring, column count tickers, small skippable confetti only on Offer.
Done when: drag works with mouse, touch and keyboard; the digest arrives in the right time zone.

### Week 4: Listings ingestion v1
Build: adapter interface, runner and `source_runs`; adapters for Simplify/Pitt CSC (check license, attribute), Greenhouse, Lever and Ashby (slug config); normalization, company matching, `dedupe_key`; Inbox page with filters and Save to pipeline; also start recording `listing_snapshots`.
Done when: two full runs produce no duplicates; a broken source fails alone; the Inbox loads in under a second for 5,000 listings.

### Week 5: All majors, search, alerts
Build: USAJOBS adapter (free key, identifying User-Agent, internship and Pathways); Adzuna adapter with caching; field taxonomy and mapping; full-text plus trigram search; saved searches and digests; freshness checker with `possibly_closed` and `closing_soon`.
Done when: a biology profile and a CS profile see meaningfully different feeds.

### Week 6: Documents and profile
Build: resume and cover-letter versions; upload hardening; profile and preferences driving Inbox ranking; deterministic keyword match with explanations.
Done when: the match score is reproducible and unit tested.

### Week 7: Gmail connect and sending
Build: separate Gmail OAuth consent (send scope); encrypted token storage; composer with templates and variables; approval queue, daily cap, spacing, undo window; suppression list and unsubscribe-style line; start Google verification paperwork.
Done when: a test account sends to a test address; cap and spacing are tested; a test fails if a token is ever stored in plaintext.

### Week 8: Reply sync, suggestions, ghost detector
Build: `users.watch` with Pub/Sub push endpoint (verified); sync from stored `historyId` with fallback and watch renewal; thread matching; rules classifier v1; status suggestions with evidence snippet (user confirms); derived ghost flag and prompt; pending follow-ups cancel on reply.
Done when: at least 90% correct on a labeled sample of about 30 emails; zero follow-ups sent after a reply in tests.

### Week 9: Contacts, warm paths, sequences
Build: contacts CRM and interactions; CSV import of the user's own connections export; warm-path suggestions with explainable score; follow-up sequences with per-step approval; bounce handling.
Done when: a contact who already replied cannot enter a cold sequence, and a bounced address never receives another send.

### Week 10: Interview and offer toolkit
Build: interview rounds, prep checklist, thank-you templates; STAR story bank; question bank; optional mock interviewer; CS module plugin (coding log, online-assessment notes); offer comparison with weighted matrix and deadline countdown.
Done when: two offers compare side by side and weight changes re-rank predictably (unit tested).

### Week 11: Analytics
Build: funnel and drop-off; reply rate by channel, template and follow-up with Wilson intervals; time to response and per-company response history; season forecast; weekly review report; data export; read-only share links.
Done when: analytics match hand-calculated values on a fixture dataset; intervals are unit tested.

### Week 12: Landing, demo mode, motion pass
Build: landing page (animated hero, scroll narrative: Discover, Track, Reach out, Learn; features; open-source and privacy promises; FAQ); no-login demo sandbox with seeded data; onboarding checklist, empty states, product tour; SEO, Open Graph images, sitemap, PWA; motion audit.
Done when: Lighthouse 95 or higher on landing; reduced motion respected everywhere.

### Week 13: Hardening
Build: authorization test sweep, rate limits, strict CSP, dependency audit, secret scanning, audit log; data export, account deletion, privacy policy, terms, retention rules; axe in CI and keyboard and screen-reader pass; error boundaries, backups and restore drill; E2E for critical flows.
Done when: CI runs lint, types, unit, E2E and accessibility checks; the security checklist is committed.

### Week 14: Launch
Build: docs site (setup, self-hosting, architecture, contributing, FAQ, ADR index); README with hero GIF and demo link; tag `v1.0.0` with release notes; launch posts where project posts are allowed; case-study write-up.
Done when: five people outside the developer's circle complete onboarding unaided and feedback is collected.

---

## 20. Immediate next actions (Week 0)

Use these as the agent's first task list, confirming each with the developer.

1. `git pull` on `main` to sync merged Dependabot changes.
2. Verify Node and npm: `node -v` and `npm -v` (need 20.9 or newer; CI uses 24). Install the Node LTS if missing.
3. Create a branch: `git switch -c chore/scaffold`.
4. Run `bash scripts/bootstrap.sh` in Git Bash. First run `npx create-next-app --help` to confirm flags. If the script fails, report the exact output and fix the script in a separate commit.
5. Copy `design/tokens.css` and `design/motion.ts` into `src/` (for example `src/app/` and `src/lib/motion.ts`); import tokens after Tailwind in the global stylesheet; add `MotionConfig` with `reducedMotion="user"` at the app root.
6. Run `npm run dev` and confirm http://localhost:3000 loads; run lint, typecheck, tests and build.
7. Commit, push the branch, open a pull request that closes the Week 0 issues (look up their numbers in the Issues tab).
8. After CI is green, merge, then enable branch protection for `main`.

---

## 21. Risks and mitigations

- **Gmail verification delay:** start paperwork in Week 7; ship self-host and testing-mode paths first.
- **Account safety:** small daily cap, spacing, approval, bounce handling, suppression list.
- **Source instability or terms changes:** isolated adapters, official or public endpoints only, health dashboard, graceful degradation.
- **Scope creep:** use the cut list; park new ideas in a "later" column.
- **AI hallucination in emails:** facts only from user-provided context, visible sources, required approval.
- **Burnout:** weekly clips and a Sunday review; cut scope before cutting tests.

---

## 22. Glossary

- **ADR:** architecture decision record; a short document explaining a decision and its trade-offs.
- **Approval queue:** list of drafted emails waiting for the user's explicit approval.
- **CI:** continuous integration; automated checks that run on every push and pull request.
- **Dedupe key:** a computed string used to recognize the same listing from different sources.
- **Ghosted:** an application with no activity for N days (derived, not manually set).
- **Pub/Sub push:** Google Cloud messaging used by Gmail to notify the app of mailbox changes.
- **Suppression list:** addresses the app must never email (do-not-contact, bounced, and so on).
- **Warm path:** a link between the user and a company through shared school, club, employer or an existing contact.
- **Wilson interval:** a confidence interval for a proportion that behaves well with small samples.

---

## 23. Source notes

Gmail scope sensitivity and push notification guides (developers.google.com); Next.js 16.4 release notes (nextjs.org/blog/next-16-4); Motion vs GSAP overview (blog.openreplay.com); free job API comparison (jobspipe.dev) and USAJOBS developer docs (developer.usajobs.gov); Simplify/Pitt CSC repo (github.com/SimplifyJobs/Summer2027-Internships); open-source trackers (JobOps, JobSync); Fernandez and Weinberg (1997) referral study; LinkedIn weak-ties study (Science, 2022); a DEV Community post-mortem on 47 applications; r/internships threads on ghosting. Vendor reply-rate statistics were treated as marketing and are not used as requirements.
