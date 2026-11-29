# Tern (working name)

> Your internship search, organized. Discover listings, track every application, send approved outreach, and learn from your own results. Built for every major.

**Status:** pre-alpha. Follow the [roadmap](docs/ROADMAP.md).

<!-- Replace with a hero GIF once Week 3 ships -->

## Why this exists

Most students juggle spreadsheets, email threads and half-remembered deadlines. Existing trackers handle the list; outreach tools are built for sales volume. Tern puts four jobs on one timeline per company:

1. **Discover** internships from public sources (tech and non-tech).
2. **Track** applications with a deadline-first Today view.
3. **Reach out** to people with a human-approved, rate-limited email flow.
4. **Learn** from your own data, with honest statistics instead of vibes.

## Principles

- Nothing is sent, changed or deleted on your behalf without a visible, reversible approval step.
- Least-privilege access. Your data is exportable and deletable at any time.
- AI is optional and post-v1; when it lands it is bring-your-own-key and only uses facts you provided.
- Accessible, fast, and animated with purpose.

## Planned features

Listings feed with closing-soon flags, CSV import of an existing tracker, Kanban and calendar, reminders and digests, resume versions, Gmail outreach with approval queue, reply detection, warm-path suggestions, interview and offer tools, analytics with confidence intervals, read-only share links, instant demo mode.

## Tech

Next.js, TypeScript, Tailwind, shadcn/ui, Motion, Postgres with Drizzle, Auth.js, Vitest, Playwright. Details in `docs/adr/`.

## Quick start

```bash
git clone <your-repo-url> && cd tern
cp .env.example .env.local
docker compose up -d        # Postgres + local mail catcher
bash scripts/bootstrap.sh   # scaffolds the Next.js app (first run only)
npm run dev
```

## Project management

Run `bash scripts/seed-github-issues.sh` once (needs the GitHub CLI, signed in) to create labels, one milestone per week and about 80 starter issues.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Security issues: see [SECURITY.md](SECURITY.md).

## License

MIT. See [LICENSE](LICENSE).
