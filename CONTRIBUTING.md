# Contributing

Thanks for helping. Keep changes small and well explained.

## Workflow

1. Open or pick an issue. Comment so work is not duplicated.
2. Branch from `main`: `feat/...`, `fix/...`, `chore/...`, `docs/...`.
3. Use Conventional Commits (`feat: add kanban drag`).
4. Open a pull request using the template. Squash merge after review and green CI.

## Definition of done

- Tests added or updated; `npm run lint`, `npm run typecheck`, `npm test` pass.
- Accessibility checked (keyboard path, focus, contrast).
- Docs updated. Decisions with trade-offs get an ADR in `docs/adr/`.
- Screenshot or short clip attached for UI changes.

## Ground rules for this project

- Never add code that sends email, edits data or deletes data without a visible approval step.
- Never log tokens, email bodies or personal data.
- Do not scrape sites whose terms forbid it. Use official or public endpoints.
- Respect `prefers-reduced-motion` in every animation.
