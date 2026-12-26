# Keeping this documentation in sync

**Rule: every feature, change, update, or revision to the app gets a matching update to `docs/` in the same piece of work — not as a follow-up.**

This applies whether the change is made by a person or by an AI coding assistant (Claude Code or otherwise) working in this repository. See the root `CLAUDE.md` for the assistant-facing version of this instruction.

## What counts as "a change" that needs a docs update

- A new screen, sheet, or navigable state → update [`04-screens-and-flows.md`](04-screens-and-flows.md) and both pages of `diagrams/app-flows.drawio` (add nodes/edges as needed).
- A new or changed feature (including changes to existing behavior: quota numbers, validation rules, supported currencies, share behavior, etc.) → update the matching entry in [`03-features.md`](03-features.md).
- A new provider, service, model field, or storage location → update [`02-architecture.md`](02-architecture.md) and/or [`05-data-and-storage.md`](05-data-and-storage.md).
- A pricing, billing, or Adapty/store-integration change → update [`06-business-model.md`](06-business-model.md).
- A change to in-app legal copy, external legal URLs, or regulatory framing → update [`07-legal-and-compliance.md`](07-legal-and-compliance.md).
- Any of the above → add one line to [`CHANGELOG.md`](CHANGELOG.md).

## How to update the diagram

`diagrams/app-flows.drawio` is plain XML (mxGraph format) — it can be hand-edited, but the draw.io/diagrams.net app (desktop, VS Code extension, or web) is much easier for adding/moving boxes. It has two pages:

1. **Screen Flow** — add a box (screen color, `fillColor=#dae8fc;strokeColor=#6c8ebf` for a screen; `#e1d5e7`/`#9673a6` for a payment-sheet internal state) and connect it with a labeled edge describing the trigger (button label, condition).
2. **Architecture and Data Flow** — if you add a provider or service, add it to the matching column and wire it to whatever it reads/writes.

Keep the four-color convention (screen / sheet-state / provider / service-storage-external) — it's what makes the diagram scannable at a glance.

## Docs-vs-code precedence

If a doc and the code disagree, the code is right. Fix the doc; don't let staleness compound.
