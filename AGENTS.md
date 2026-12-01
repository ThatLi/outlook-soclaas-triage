# Telegram visual clutter policy

Telegram should present durable information in the daily brief and minimize separate messages.

- Treat queued, processing, acknowledgement, and success messages as temporary.
- Prefer updating the existing brief for progress and results.
- Persist every temporary message ID and its cleanup trigger, including across restarts.
- Delete temporary messages after their result is visible in the brief. When no current brief covers the result, keep it readable until the next valid command.
- Retain actionable errors until resolved or superseded by a successful equivalent command, then clean them up. Preserve partial successes.
- Retry temporary deletion failures without repeating the underlying action or resending confirmations. Record permanent failures and expired deletion windows.
- Preserve daily briefs and explicitly requested durable output. Do not clear unrelated chat history.
- Every change affecting Telegram messages must include lifecycle tests proving cleanup and preservation behavior, including failures and recovery.
- Completion requires verified delivery and cleanup behavior. Run `npm run test:lifecycle`, `npm test`, and `npm run typecheck` in `relay`; the lifecycle check must run for every pull request in CI.
- Never claim Telegram deletion is guaranteed when the service refuses it. Report deployment and migration requirements and any untracked historical messages.
