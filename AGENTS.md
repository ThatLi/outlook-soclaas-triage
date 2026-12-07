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

# Quality-of-life preservation contract

Preserve the application's existing user-visible quality-of-life behavior, including PR #13 and subsequent improvements. The baseline is the current behavior documented in [Cloud-Bot.md](docs/Cloud-Bot.md), [User-Guide.md](docs/User-Guide.md), and the existing regression tests. The requirements below are a minimum, not an exhaustive list. Preserve current improvements rather than reverting to PR #13's original implementation.

## Protected behavior

- Keep task feedback quiet: `/done`, `/dismiss`, `/waiting`, `/reopen`, and `/read` update today's applicable briefs without separate success replies when those briefs cover the targets. Keep progress visible even when a section is collapsed.
- Show pending mailbox actions until Outlook confirms each item. Preserve `☐` open, `☑` done, `☒` dismissed, waiting, and read annotations. `/read` must not complete a task. Newer waiting/reopen changes take precedence over older mailbox acknowledgements.
- Preserve per-item partial successes, actionable failures, and successful retry recovery. Duplicate updates, acknowledgements, delivery retries, and cleanup retries must not repeat the underlying action or resend already delivered confirmations.
- Delete accepted task commands only after feedback is delivered and all affected brief parts are current. Preserve invalid commands and unrelated chat content. Keep concise fallback feedback when no current editable brief covers a target, including deleted or inaccessible briefs; retain uncovered results until the next valid command. Invalid commands must not dismiss them.
- Update all applicable briefs from the current Singapore date while keeping older daily editions frozen and readable. Retain existing task rows, original section membership, completed/dismissed rows, and remaining-work counts. Fresh editions regroup tasks and omit closed tasks; new tasks appear in fresh editions. Preserve metadata refreshes within existing rows.
- Preserve rich, collapsible priority sections, visible dates/totals/sync health/warnings/feedback, task IDs, deadlines, senders, and separate activity/news sections when enabled. Preserve legacy digest navigation for existing messages.
- Keep large briefs complete through bounded, numbered continuation messages and labeled task fragments. Checkpoint successful parts, retry failed parts without resending successful parts, suppress unchanged edits, respect Telegram retry delays, and remove surplus parts only after replacement content succeeds. Inaccessible briefs must not block unrelated deliveries.
- Preserve temporary `/list`, `/sync`, and `/retry` acknowledgement/result cleanup, durable briefs and requested output, persistent cleanup recovery, and recorded permanent/expired deletion outcomes under the visual clutter policy above.
- Preserve informational email handling: separate `#i` references from task IDs, reject mixed or unsupported mutations, show quiet per-item read progress, remove confirmed reads from current editions without completing tasks, and preserve partial successes and clear fallback identification. Fresh editions use the documented 72-hour window; existing editions retain their summaries and membership except confirmed-read removal.
- Preserve temporary `/show` preview behavior: the next valid command retires prior preview messages and their commands, cancels unsent superseded parts, and preserves the new response, briefs, and actionable errors. Preserve preview eligibility, caching opt-in, expiry, encrypted retention, and privacy controls.
- Preserve cloud operation while Windows is offline, once-per-Singapore-day scheduled briefs, explicit synchronization commands, and truthful freshness indicators. Only a fully completed successful Outlook sync may advance the last-successful-sync timestamp.

## Approval and regression requirements

- Obtain the user's explicit approval before removing, disabling, weakening, or materially changing any existing quality-of-life behavior. This includes changes to defaults, timing, visibility, command semantics, state precedence, retention, recovery, or compatibility. A refactor, simplification, dependency upgrade, or passing test suite is not approval. A general request to improve or fix the application is not approval to discard existing behavior.
- Before requesting approval, present the concrete proposed behavior change, its user impact, affected features/tests, and any deployment or migration requirements. Continue independent work that preserves existing behavior; do not implement the unapproved change. Approval applies only to the specific change described.
- For behavior-preserving work, trace the affected documented contracts and regression tests before editing. Add or update meaningful tests for affected behavior, including failure/recovery and preservation cases. Do not delete, skip, or weaken regression assertions to accommodate an unapproved behavior change.
- Keep the PR #13 feedback, rich-digest, informational-read, preview, and message-lifecycle regression coverage in `relay/test/cloud.test.ts` (or equivalent coverage if reorganized). Keep `npm run test:lifecycle` exercising all applicable lifecycle coverage and running on every pull request in CI. Run it, `npm test`, and `npm run typecheck` in `relay` for changes affecting these behaviors, plus relevant Python tests for bridge/local changes.
- Report what was preserved, any explicitly approved behavior changes, checks performed, and live-verification limits. Documentation-only edits to this contract do not require application test runs unless they change executable configuration or application behavior.
