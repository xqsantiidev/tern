# ADR 0001: Outreach requires human approval

- Status: accepted
- Date: 2026-11-17

## Context
The product helps students email people. Fully automatic sending would be fast to build but risks the user's own Gmail account (blocks can follow bounces and complaints well below the 500 per day free-account cap), harms recipients, and produces impersonal messages. Google also treats mail-reading scopes as restricted and sending scopes as sensitive.

## Decision
No email leaves the system until the user explicitly approves it. Approved messages enter a queue with a daily cap (default 20), randomized spacing, an undo window, a suppression list, and an audit log. A reply on a thread cancels pending follow-ups. AI may draft but never approve or send.

## Alternatives considered
- Autopilot sending with volume controls: rejected for account risk and quality.
- Draft-only (copy and paste): safe but loses the tracking and reply-detection value.

## Consequences
Slower raw volume, higher quality, safer for users, and an easier story for Google's OAuth verification. Requires queue, caps and audit tooling to be built early (Week 7).
