# Business model

> Free version: unlimited codes and up to two bank accounts. No donation option in the app; voluntary support runs through PayPal on the website (see [`07-legal-and-compliance.md`](07-legal-and-compliance.md)).

## Pricing UI is currently hidden (app and website)

Every user-facing surface that showed the Free/Pro plan split or a "buy Pro" entry point has been hidden for now, on top of the free-tier gate already being disabled (below) — pricing isn't finalized and shouldn't be presented as live yet. Nothing described in this doc was deleted; each of these is a small, localized change to restore:

- **Settings** (`lib/screens/settings_screen.dart`): the subscription/usage status row (plan name, "Restore purchases", debug-only "unlock Pro" toggle) was removed from the screen. `PaywallScreen`, `SubscriptionProvider`, and `SubscriptionService` are untouched — restoring the row is adding back the `_SectionLabel`/`_SubscriptionSection` block that used to sit between the language and legal sections (see the 2026-08-26 pricing-removal changelog entry for the exact prior placement).
- **Onboarding** (`lib/screens/onboarding_screen.dart`): the 4th page pitched "3 codes/day free, zpayr Pro removes the limit" — reworded to a pricing-free message about direct-to-account settlement (`onboardingPage4*` l10n keys, all 8 locales). The page slot, icon field, and trust-badge layout are unchanged.
- **Website** (`website/index.html`): the "Preise" (Free / zpayr Pro) section was removed, and a pricing-related advantage bullet was replaced with a pricing-free one ("Offener Standard").
- The payment sheet's "Daily free limit reached → See zpayr Pro" stage was left as-is — it's already unreachable while the quota gate below is disabled, so it isn't a live pricing surface right now either.

## Free tier

3 QR code generations per calendar day, aimed at private/personal use. Enforced entirely on-device by `UsageLimiterService` (`lib/services/usage_limiter_service.dart`) — no server round-trip, no server-side enforcement. A determined user could reset it (clear app data, reinstall), which is an accepted tradeoff for a purely local free tier.

**Temporarily disabled:** `UsageLimiterService.canGenerate` currently always returns `true`, so the daily cap isn't enforced for anyone (free or Pro) right now, while the business model — including whether a subscription becomes required for more than the current free scope, and whether user accounts get introduced — is finalized. `freeDailyLimit`, `remainingFree()`, and the "Daily free limit reached" paywall-upsell flow ([`04-screens-and-flows.md`](04-screens-and-flows.md)) are all still in place; re-enabling the gate is restoring one line in `canGenerate`. The in-app legal screen and `website/eula.html` §5 say that zpayr is free, without a limit, for private and business use; both must change before the cap returns. `website/eula.html` §6 already discloses to users that this kind of change (subscription requirement, user accounts) may come later.

## Pro tier — what the brief asked for vs. what's implemented

The original brief described Pro as **usage-based**: "unlimited generations, billed ~$0.05/code/day." That's *metered* pricing.

**Apple's and Google's in-app purchase systems only support fixed-price consumables or subscriptions — not arbitrary per-use metering.** There is no IAP product type that bills "$0.05 × however many codes you generated today."

What's actually implemented: a **flat-rate "unlimited generations" subscription** via [Adapty](https://adapty.io) (`lib/services/subscription_service.dart`, config in `lib/services/adapty_config.dart`). Buying it removes the daily cap entirely — it does not track or bill per-generation.

### If the literal metered price is required

You need a companion backend/web billing flow outside the app stores (e.g. Stripe metered billing), because that's the only way to actually charge per-unit. Two things already in the codebase support building that later without re-instrumenting:

- `EpcQrBuilder` and `IbanValidator` are pure Dart with no Flutter/UI dependency (`lib/services/epc_qr_builder.dart`, `lib/services/iban_validator.dart`) — the exact same payload logic can be ported into a headless context (an n8n Function node, a small backend service) for bulk/scheduled generation outside the app.
- `UsageLimiterService.exportLog()` returns the full local generation log (timestamp, amount, currency, reference per code) — the data such a backend would need to invoice against.

**Important caveat:** the free-tier quota and Pro paywall gating described in this doc are on-device concerns. If usage-based billing moves to a separate backend/automation context, that context needs its own equivalent of quota/entitlement checking — it does not inherit the app's local gating automatically.

## How per-code metered billing would actually work (investigation)

This walks through what it would concretely take to bill "$0.05 per generated code" instead of the flat-rate Pro subscription that's actually implemented. **Nothing below is built** — this is the design/feasibility answer, because building it means standing up infrastructure and accounts (a backend host, a Stripe account, a customer-identity scheme) that are product/ops decisions, not something to scaffold speculatively into the client.

### Why it can't be client-only

`UsageLimiterService` already counts generations and enforces a cap entirely on-device (`lib/services/usage_limiter_service.dart`). That's sufficient for "block after N free codes," but not for billing, for two reasons:
1. **It's not tamper-proof.** A local counter can be reset by clearing app data or reinstalling — fine for gating a free tier (worst case, someone gets extra free codes), not fine as the basis for an invoice.
2. **Apple/Google IAP genuinely cannot meter.** They sell fixed-price consumables/subscriptions. There is no App Store/Play Store product type that charges "$0.05 × however many times you did X today." Confirmed by reading Adapty's product model in `lib/services/subscription_service.dart` — it only exposes `AdaptyPaywallProduct`s with a fixed `price`, nothing usage-based.

So metered billing necessarily means: **billing happens outside the app stores**, via a backend that a Pro user authenticates against directly (not through Adapty/IAP for the metered part).

### The pieces that would be needed

1. **Customer identity.** The app currently has no accounts/login — nothing to attach a Stripe customer ID to. This is the actual blocker to start with: either add lightweight auth (email + magic link, or a device-bound API key issued on first launch) or piggyback on Adapty's existing user/profile ID if Adapty is kept as the identity layer for both tiers.
2. **A generation-event sink.** Every completed `QrGenerationRecord` (`lib/models/qr_generation_record.dart` — already has `id`, `timestamp`, `amount`, `currency`, `reference`) gets POSTed to a backend endpoint, best-effort/async, right after `UsageProvider.recordGeneration()` runs in `PaymentSheet._submit` (`lib/screens/payment_sheet.dart`). The record's `id` (UUID v4) is the natural idempotency key for that POST, so retries/offline replay don't double-count.
3. **A durable queue for offline use.** Generating a code shouldn't require network (it doesn't today — `EpcQrBuilder` is pure Dart/offline). So the event needs to queue locally and flush when connectivity returns. `UsageLimiterService.exportLog()` already returns the full local history in the right shape to seed this — a periodic sync job could just diff "local log" against "last synced record id" and push the gap.
4. **A backend that aggregates and bills.** Receives events, dedupes by record `id`, aggregates per customer per day, and reports usage to Stripe's metered billing API (`meter events` / usage records against a metered price) on a subscription tied to that customer. This is the only actually-new infrastructure — everything client-side above is glue around data the app already produces.
5. **Reconciliation.** Because the client-side count is provisional (can be lost on uninstall, delayed by offline queueing), the backend's aggregate — not the on-device counter — is what's authoritative for invoicing. The on-device `UsageLimiterService` cap would then arguably need to relax to "soft" (just a UX nudge) once a user has real backend billing active, since the punitive/enforcement role shifts server-side.

### Bottom line

- Nothing in the current codebase blocks building this later — the pure-Dart `EpcQrBuilder`/`IbanValidator` split and the shape of `QrGenerationRecord`/`exportLog()` exist specifically so this path stays open (see the module doc-comments referencing this).
- It requires product decisions this doc can't make: whether to add real user accounts, which backend host, and setting up a Stripe (or equivalent) account. Flag if you want to scope that as its own piece of work — it's backend + auth, not a Flutter-only change.
- Until then, the shipped mechanism is intentionally the simpler one: flat-rate "unlimited" Pro via Adapty, described above.

## Adapty setup (before shipping)

`lib/services/adapty_config.dart` has placeholder values that must be replaced:

| Constant | Meaning |
|---|---|
| `kAdaptyApiKey` | Public SDK key from your Adapty project (App settings → General) |
| `kAdaptyPlacementId` | Placement ID for the zpayr paywall, configured in the Adapty dashboard |
| `kAdaptyProAccessLevel` | Access level ID granted by the Pro product(s) (Paywalls → Access levels) |

Until a real key is set, the Adapty SDK is never started and contacts no server (`kAdaptyConfigured`). Update section 4.4 of the privacy policy before setting it. The user is treated as free tier, and `PaywallScreen` shows a static "pricing isn't configured yet" message instead of a broken buy button.

## Platform support

Adapty's Flutter plugin has no web/desktop implementation. `SubscriptionService._supported` gates every Adapty call to Android/iOS; elsewhere, Pro entitlement simply never activates (stays free-tier).

## Debug-only Pro unlock

Settings has a "Debug: unlock Pro" toggle, visible only when `kDebugMode` is true and with zero effect in release builds (`SubscriptionProvider.setDebugUnlocked` early-returns outside debug mode). Exists purely so the unlimited-Pro UI/flow can be exercised without a real purchase or an Adapty sandbox setup.
