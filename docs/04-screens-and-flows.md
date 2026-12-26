# Screens and flows

Companion to `diagrams/app-flows.drawio` → page **"Screen Flow"**. Open the diagram for the visual graph; this file gives the same information as prose plus the exact navigation trigger for each edge.

## Screen inventory

| Screen / sheet | File | Reachable from |
|---|---|---|
| Onboarding | `onboarding_screen.dart` | App launch (first time only, or if the "seen" flag fails to read) |
| Main Shell (bottom-nav host) | `main_shell.dart` | Onboarding "Get started"/"Skip" |
| ↳ Übersicht (home) tab | `home_screen.dart` | Main Shell, "Übersicht" tab (default) — receiving account + last generated code (rebuilt as a live QR) + full transaction history combined (the former separate "Transaktionen" tab was merged into this one) |
| ↳ Mehr tab | `settings_screen.dart` | Main Shell, "Mehr" tab |
| *(Kunden tab — built, not wired in)* | `customers_screen.dart` | Not currently reachable; see [`03-features.md`](03-features.md) |
| Bank Account | `bank_account_screen.dart` | Übersicht tab ("Set up your bank account" card, only when incomplete); Settings (bank account row) |
| Payment Sheet | `payment_sheet.dart` | Main Shell's docked floating scan button (any tab), `PaymentSheet.open` — the app's only entry point into code generation; no account precondition (see the "no bank account yet" flow below) |
| Paywall | `paywall_screen.dart` | Payment Sheet ("See zpayr Pro" when quota exhausted) only — **currently unreachable in the UI** (that stage itself never triggers while the quota gate is disabled). The Settings entry point was removed for now; see [`06-business-model.md`](06-business-model.md) |
| Legal & Fees | `legal_screen.dart` | Settings ("Legal & fees hints"); Payment Sheet result (info banner) |

## Flow: first launch

1. `_StartupGate` (`main.dart`) reads `zpayr.onboarding_seen`.
2. Not seen → `OnboardingScreen`, 4 pages, "Skip" available except on the last page.
3. Finishing (either "Get started" on the last page, or "Skip") sets the flag and replaces the route with `MainShell`, opened on its "Übersicht" tab.

## Flow: bottom navigation

1. `MainShell` (`main_shell.dart`) keeps its tabs — Übersicht, Mehr — alive in an `IndexedStack`, so switching tabs never rebuilds their state. `AppBottomNav` (`lib/widgets/app_bottom_nav.dart`) is a `BottomAppBar` with a `CircularNotchedRectangle` notch, set as `Scaffold.bottomNavigationBar`. (A third tab, Kunden, exists as a screen but isn't listed in `MainShell._tabs` — see [`03-features.md`](03-features.md).)
2. The scan button is `Scaffold.floatingActionButton` with `floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked` — Flutter docks it into the bar's notch automatically. Tapping it calls `PaymentSheet.open` directly (`FlyFromRectRoute`), regardless of which tab is currently showing. It is not a tab and doesn't participate in `MainShell`'s `IndexedStack`/`currentIndex`.

## Flow: setting up the receiving account

1. The Übersicht tab shows a setup prompt card instead of the receiving-account card while `!account.isComplete`.
2. Tapping it (or the bank-account row in Settings) opens `BankAccountScreen`, pre-filled with whatever is currently stored (empty on first use).
3. Form validates holder name (non-empty) and IBAN (SEPA country, length, checksum via `IbanValidator.isValid`); BIC and nickname are optional.
4. "Save account" is a floating button (`FloatingCta` on `Scaffold.floatingActionButton`) pinned bottom-right above the form and keyboard — it never scrolls away with the fields. Saving writes through `BankAccountProvider.save` → `BankAccountService.save` → secure storage, then pops back.
5. `HomeScreen` now shows the read-only receiving-account card instead of the setup prompt.

## Flow: generating a payment code (happy path)

1. From any tab, tap the docked floating scan button. `PaymentSheet.open` → `FlyFromRectRoute` animates the sheet expanding from that button's position, landing as a centered floating card (not a bottom sheet — see "Navigation mechanics notes" below). The amount field autofocuses immediately (numeric-only keyboard: `TextInputType.numberWithOptions(decimal: true)`, so mobile shows just the number pad, not a full keyboard). If the account has a saved reference abbreviation, the reference field opens pre-filled with it (cursor placed at the end).
2. Enter amount (EUR only; ambiguous input such as `1.234` shows an error), optionally edit the reference (≤140 chars).
3. Tap the floating "Generate QR code" button (pinned under the sheet's scrollable form, not part of it; always enabled — a small hint appears above it instead if the bank account isn't complete yet, see below).
4. Sheet checks `UsageProvider.canGenerate(isPro)`. If allowed: brief "Preparing…" stage (~420 ms, cosmetic), then resolves the account (real, or the example fallback — see below), builds the payload (`EpcQrBuilder.build`), and logs it (`UsageProvider.recordGeneration`).
5. Result stage, still the same centered card: QR code (teal corner brackets, error-correction level M), recipient/amount/reference summary, and a link to Legal & Fees. The stage's single action — "New" (back to the form, same sheet instance) — floats pinned under the scrollable content in the same slot the form's generate button used, now as the full-width primary `FloatingCta` rather than sharing the row with a "Share" button (removed — no way to re-add the sharing UI without reintroducing `share_plus`). The limit-reached stage pins "See zpayr Pro" + "Back" the same way.

## Flow: generating a code with no bank account set up

1. The form never blocks: if `!account.isComplete`, a small hint (`paymentSheetUsingExampleAccountHint`) appears near the Generate button instead of disabling it.
2. Submitting builds the QR from `ExampleAccount.build` (`lib/services/example_account.dart` — a clearly-fake holder name + the same placeholder IBAN already used as the Bank Account form's hint) instead of the real, incomplete account.
3. **The first time this ever happens** (persisted `shared_preferences` flag, checked by `ExampleAccount.maybeWarn`): a red frosted-glass banner slides down from the top of the screen (`TopGlassSnackbar.showWarning`, `lib/widgets/top_glass_snackbar.dart`) — distinct from the app's normal bottom `SnackBar`s, deliberately more urgent.
4. **Every time**, the result stage's blue "Ready to scan" badge is replaced by a red warning badge with the same copy, for as long as that result is on screen.

## Flow: hitting the free-tier limit

**Currently unreachable** — `UsageLimiterService.canGenerate` always returns `true` while the free-tier gate is temporarily disabled (see [`06-business-model.md`](06-business-model.md)). The stage and its UI are intact for when the gate is re-enabled:

1. Same as above through step 4, but `canGenerate` returns `false` (3 free generations already used today, not Pro).
2. Sheet switches to the "Daily free limit reached" stage instead of generating.
3. "See zpayr Pro" closes the sheet and pushes `PaywallScreen`. "Back" returns to the form stage without closing the sheet.

## Flow: upgrading to Pro

**Currently unreachable from the UI** — the only entry point was the limit-reached stage above (itself unreachable while the quota gate is disabled) plus a Settings → subscription row, which was removed for now (pricing isn't finalized yet; see [`06-business-model.md`](06-business-model.md)). `PaywallScreen`, `SubscriptionProvider`, and `SubscriptionService` are untouched, so restoring either entry point brings this back:

1. Entry points: the limit-reached stage above, or (previously) Settings → subscription row.
2. `PaywallScreen` loads live products from Adapty (`SubscriptionService.getPaywall` → `getPaywallProducts`). If Adapty isn't configured (placeholder key) or returns nothing, shows a static "pricing isn't configured yet" card instead of a non-functional buy button.
3. Buying a product: `SubscriptionService.purchase` → on success, `SubscriptionProvider` picks up the new entitlement via the Adapty profile stream and the screen pops.
4. "Restore purchases" is available here for re-establishing entitlement on a new device/reinstall (also previously available in Settings).

## Flow: settings and legal

- Settings is the "Mehr" bottom-nav tab: a single scrollable list — bank accounts (one or two, radio button picks the active one) → **Appearance** (System/Light/Dark selector, `_AppearanceSection`) → legal section (in-app Legal & Fees page, plus external Terms of Use / Privacy Policy / Imprint links opened via `url_launcher`) → app version label. The subscription/usage status row (+ restore purchases, + debug Pro toggle in debug builds) was removed from this list for now — see [`06-business-model.md`](06-business-model.md).
- Tapping a System/Light/Dark option calls `ThemeModeProvider.setMode`, which updates `MaterialApp.themeMode` immediately (no restart) and persists the choice.
- Terms and Privacy open `https://zpayr.com/...`. The imprint opens `https://www.zbilt.com/legal` (`/de/legal` and `/es/legal` for German and Spanish) — see [`07-legal-and-compliance.md`](07-legal-and-compliance.md).

## Navigation mechanics notes

- The bottom-nav tabs (`MainShell`) switch via local `setState` over an `IndexedStack` — no `Navigator` route involved, so tab state (scroll position, in-flight `FutureBuilder`s) survives switching away and back.
- Screens pushed from a tab (Bank Account, Settings sub-pages, Legal) use standard `MaterialPageRoute` push/pop; Paywall uses the same mechanism but is currently only ever pushed from the (unreachable) payment-sheet limit-reached stage, not from a tab.
- The payment sheet is the one exception: `FlyFromRectRoute` (`lib/widgets/fly_from_rect_route.dart`) is a custom `PageRouteBuilder` (non-opaque, dismissible barrier) that scales/fades in from the triggering button's on-screen `GlobalKey` position (`PaymentSheet.open`, called by the docked floating scan button), so it reads as "the button expanding" rather than a generic modal. Unlike a typical Flutter bottom sheet, the sheet's content is presented as a **centered floating card** (`Center` + a width-capped, all-corners-rounded `Container`, not `Align(bottomCenter)` with only the top corners rounded) — no drag handle, since there's no "swipe down" gesture on a centered card.
- Within the payment sheet, stage transitions (`form` → `generating` → `result`/`limitReached`) are handled by an internal `AnimatedSwitcher` + enum state — it's one route with four visual states, not four routes. The sheet's layout is two zones: a scrollable stage body and, pinned beneath it, the stage's floating primary action (see `FloatingCta` in [`02-architecture.md`](02-architecture.md)) — so save/create actions never scroll away or hide behind the keyboard (the sheet's `AnimatedPadding` tracks `viewInsets`, shrinking the space `Center` has to work with so the card shifts up rather than being covered).
