# Data and storage

## Models

### `BankAccount` (`lib/models/bank_account.dart`)

| Field | Type | Notes |
|---|---|---|
| `holderName` | `String` | Beneficiary name, ≤70 chars (EPC069-12 limit) |
| `iban` | `String` | Stored without spaces, upper-case |
| `bic` | `String` | Optional — SEPA no longer requires it within EU/EEA, some banking apps still show it |
| `label` | `String` | Optional local-only nickname, never encoded into the QR |
| `referencePrefix` | `String` | Optional abbreviation (≤20 chars, e.g. `"INV-"`) that seeds the payment sheet's reference field on each new code — not fixed like the other fields, just a starting point the user can edit/clear per code |

`isComplete` = holder name and IBAN both non-empty (BIC/label/referencePrefix are always optional). `maskedIban` produces a display form like `DE89 3704 •••• •••• •• 00`.

### `QrGenerationRecord` (`lib/models/qr_generation_record.dart`)

| Field | Type | Notes |
|---|---|---|
| `id` | `String` | UUID v4 |
| `timestamp` | `DateTime` | Generation time |
| `amount` | `double` | |
| `currency` | `String` | Always `EUR`; entries from before the currency picker was removed may differ |
| `reference` | `String` | May be empty |

One record per completed generation (i.e. after the QR was actually built and shown, not on every keystroke).

## Storage locations

| What | Where | Why | Owner |
|---|---|---|---|
| Bank account (holder name, IBAN, BIC, label, reference abbreviation) | OS Keychain (iOS) / Keystore (Android) via `flutter_secure_storage` | Financial data — deliberately not in plain `shared_preferences`. The reference abbreviation isn't itself sensitive, but it lives on the same record as the rest of the account, so it's stored the same way | `BankAccountService` |
| Onboarding-seen flag (`zpayr.onboarding_seen`) | `shared_preferences` | Non-sensitive, needs to be readable before providers finish loading | `main.dart` `_StartupGate` |
| Usage/generation log (`zpayr.usage.log.v1`) | `shared_preferences`, JSON-encoded list | Enforces the daily free quota; rolling 90-day window (older entries pruned on every write) | `UsageLimiterService` |
| Theme mode (`zpayr.theme_mode`) | `shared_preferences` (`'system' \| 'light' \| 'dark'`) | Non-sensitive UI preference | `ThemeModeProvider` |
| Pro entitlement | Not stored locally — always re-derived from the Adapty SDK's profile (`Adapty().getProfile()` / `didUpdateProfileStream`) | Avoids a spoofable local "isPro" flag | `SubscriptionService` |

**Second account:** slot 1 uses the same fields under `zpayr.bank2.*`; slot 0 keeps the original `zpayr.bank.*` names, so older installs keep their account. `zpayr.bank.active` holds the active slot. Each log entry stores `accountSlot` and `ibanTail` (last four characters), never the full IBAN; the last-code card is only shown if that account still exists with that IBAN.

Nothing here is sent to a zpayr-operated server — there isn't one. All persistence is on-device. Android backup and device transfer are switched off (`allowBackup="false"`, `res/xml/data_extraction_rules.xml`). iOS may include app data in the user's own backup. iOS also keeps Keychain entries after an uninstall, so `BankAccountService` clears them on the first start after a reinstall (`zpayr.installed` marker in `shared_preferences`).

## What the EPC QR payload actually encodes

Built by `EpcQrBuilder.build` (`lib/services/epc_qr_builder.dart`), an EPC069-12 plain-text payload, newline-separated, trailing empty optional fields dropped:

```
BCD                  service tag
002                  version 2
1                    character set (UTF-8)
SCT                  SEPA Credit Transfer
<BIC>                beneficiary BIC (optional)
<holder name>        truncated to 70 chars
<IBAN>                normalized (no spaces, upper-case)
EUR<amount>          e.g. EUR42.00 — always EUR per spec
                     purpose code (always omitted)
                     structured creditor reference (always omitted — reference is unstructured)
<reference>          truncated to 140 chars
```

`EpcQrBuilder` throws `ArgumentError` if the account is incomplete, the IBAN is not a valid SEPA IBAN, or the amount is outside `0.01 … 999,999,999.99`. Line breaks inside values are replaced by spaces, since the payload is line-based — callers (the payment sheet's form validators) are expected to have already ruled these out.

## Exporting usage data

`UsageLimiterService.exportLog()` returns the full local log. Nothing currently calls it in the shipped app — it exists so a future server-side billing integration (see [`06-business-model.md`](06-business-model.md)) has a ready-made source of per-generation timestamp/amount data to invoice against, without having to add new instrumentation later.
