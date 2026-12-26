# zpayr documentation

This folder is the single source of truth for how zpayr works, alongside the code itself. It is kept in sync with the app: **any time a feature, screen, flow, business rule, or dependency changes, the relevant file(s) here — including the diagram — must be updated in the same change.** See [`CONTRIBUTING.md`](CONTRIBUTING.md) for the exact rule.

## Contents

| File | What it covers |
|---|---|
| [`01-overview.md`](01-overview.md) | What zpayr is, who it's for, the one-sentence pitch |
| [`02-architecture.md`](02-architecture.md) | Layers (UI / providers / services / storage), state management, project layout |
| [`03-features.md`](03-features.md) | Feature-by-feature reference: what it does, where it lives, how it's implemented |
| [`04-screens-and-flows.md`](04-screens-and-flows.md) | Screen-by-screen walkthrough and user flows (companion to the diagram) |
| [`05-data-and-storage.md`](05-data-and-storage.md) | Data models, what's stored where, retention |
| [`06-business-model.md`](06-business-model.md) | Free vs. Pro, pricing constraints, Adapty, the metered-billing gap |
| [`07-legal-and-compliance.md`](07-legal-and-compliance.md) | Regulatory framing, in-app legal copy, what still needs a lawyer |
| [`diagrams/app-flows.drawio`](diagrams/app-flows.drawio) | draw.io file: screen-flow diagram + architecture/data-flow diagram (2 pages) |
| [`CHANGELOG.md`](CHANGELOG.md) | Dated log of features/changes and which docs were touched for each |
| [`CONTRIBUTING.md`](CONTRIBUTING.md) | The "keep docs in sync" rule for humans and for Claude/AI assistants |

## Opening the diagram

`diagrams/app-flows.drawio` opens in [draw.io / diagrams.net](https://app.diagrams.net) (desktop app, VS Code extension, or the web app — "File → Open from → Device"). It has two pages:

1. **Screen Flow** — every screen/sheet in the app and the navigation actions that connect them (onboarding → home → settings → bank account, and the payment-sheet form → generating → result/limit-reached path).
2. **Architecture and Data Flow** — the four layers (UI → Providers → Services → Storage/external systems) and which service backs which piece of state, including where the EPC QR payload is actually built.

## Source of truth

Code is always authoritative over docs if they disagree. When you find a mismatch, fix the docs (or flag it) — don't silently trust stale documentation over the code you're reading.
