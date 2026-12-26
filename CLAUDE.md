# zpayr — instructions for Claude Code

## Documentation must stay in sync

`docs/` is the maintained documentation for this app (overview, architecture, features, screens/flows, data storage, business model, legal, and a draw.io diagram of the app and its flows).

**Whenever you implement a feature, change, update, or fix, update the relevant file(s) in `docs/` — including `docs/diagrams/app-flows.drawio` if screens, navigation, providers, or services changed — as part of the same piece of work, and add a line to `docs/CHANGELOG.md`.** Full rule and per-doc mapping: [`docs/CONTRIBUTING.md`](docs/CONTRIBUTING.md).

Start at [`docs/README.md`](docs/README.md) for the index. If code and docs disagree, trust the code and fix the docs.

## Project basics

Flutter app (Android + iOS). See [`docs/02-architecture.md`](docs/02-architecture.md) for layout and layering, and the top-level `README.md` for build/test commands.
