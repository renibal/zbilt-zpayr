# Overview

**zpayr** turns a fixed IBAN into a scan-to-pay QR code for a standard SEPA bank transfer — with no cut taken by card networks or checkout providers (Stripe, PayPal, SumUp, etc.).

- **Platform**: Flutter app, Android + iOS (`pubspec.yaml` targets both; Adapty billing is Android/iOS-only, see [`06-business-model.md`](06-business-model.md)).
- **Design system**: shared "Zbilt-Zatalog" system (Baloo 2 typeface, navy/teal palette) used across the other Zbilt apps (Pixplique, TickTag).
- **Core idea**: the receiving bank account is a *fixed value*, set once in Settings (up to two accounts, switchable). Everything else in the app is read-only except a single "New payment code" action, which opens the *only* editable surface (amount and reference, always EUR) and produces a QR code that banking apps with SEPA QR support can scan.
- **zpayr never touches money.** It only formats a standards-compliant QR payload; the payer's own bank executes an ordinary bank transfer.

## Who it's for

Freelancers, small sellers, and anyone taking occasional bank-transfer payments who wants a scan-to-pay experience without paying card-network or payment-processor fees. The app is currently free without a limit, for private and business use (see [`06-business-model.md`](06-business-model.md)).

## Standard used

[EPC069-12](https://en.wikipedia.org/wiki/EPC_QR_code) — the European Payments Council's SEPA credit transfer QR standard, the same format behind Germany's "GiroCode" and equivalent schemes across the EU/EEA. It is EUR-only by spec.

## Related docs

- Feature list: [`03-features.md`](03-features.md)
- How screens connect: [`04-screens-and-flows.md`](04-screens-and-flows.md) and `diagrams/app-flows.drawio`
- Business model constraints: [`06-business-model.md`](06-business-model.md)
