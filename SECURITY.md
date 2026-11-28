# Security policy

## Reporting a vulnerability

Please do not open a public issue. Use GitHub's private vulnerability reporting on this repository, or email the maintainer at santiii.dev@proton.me. Expect an acknowledgement within 7 days.

## Scope highlights

- OAuth tokens are encrypted at rest and never logged.
- Every query is scoped to the signed-in user.
- Sending is approval-gated, capped and audited.

A fuller threat model lives in `docs/` once Week 13 is complete.
