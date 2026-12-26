# Architecture

See `diagrams/app-flows.drawio` (page 2, "Architecture and Data Flow") for the visual version of this document.

## Layers

```
UI (screens/widgets)
   │  watch / read (provider package)
   ▼
Providers (ChangeNotifier)
   │  call
   ▼
Services (business logic / storage / SDK wrappers)
   │
   ▼
Storage / external systems (Keychain-Keystore, SharedPreferences, Adapty → App/Play Store)
```

One path deliberately **skips providers**: the payment sheet calls `EpcQrBuilder` (and transitively `IbanValidator`) directly. Those two classes are pure Dart with zero Flutter dependency, specifically so the exact same payload logic can be ported into a headless context later (an n8n Function node, a small backend service) — see [`06-business-model.md`](06-business-model.md).

## State management

[`provider`](https://pub.dev/packages/provider) (`ChangeNotifier` + `MultiProvider`), wired in `lib/main.dart`. Three providers, each a thin reactive wrapper over one service:

| Provider | File | Wraps | Purpose |
|---|---|---|---|
| `BankAccountProvider` | `lib/providers/bank_account_provider.dart` | `BankAccountService` | Up to two bank accounts and the active one; other screens can switch but details are written only from the Bank Account screen |
| `UsageProvider` | `lib/providers/usage_provider.dart` | `UsageLimiterService` | Today's remaining free-generation count |
| `SubscriptionProvider` | `lib/providers/subscription_provider.dart` | `SubscriptionService` | Pro entitlement (`isPro`), plus a `kDebugMode`-only override for testing the unlocked flow without a real purchase |
| `ThemeModeProvider` | `lib/providers/theme_mode_provider.dart` | `shared_preferences` directly (no separate service — it's a single persisted enum, not worth a service layer) | User-selected `ThemeMode` (system/light/dark), read by `MaterialApp.themeMode` in `main.dart` |

## Services

| Service | File | Notes |
|---|---|---|
| `BankAccountService` | `lib/services/bank_account_service.dart` | On iOS, clears Keychain leftovers on the first start after a reinstall. Reads/writes the account via `flutter_secure_storage` (OS Keychain/Keystore) — not `shared_preferences`, because it's financial data |
| `UsageLimiterService` | `lib/services/usage_limiter_service.dart` | Enforces the 3-codes/day free quota; keeps a rolling 90-day local log via `shared_preferences` |
| `SubscriptionService` | `lib/services/subscription_service.dart` | Thin wrapper around the Adapty SDK; no-ops while `adapty_config.dart` holds the placeholder key (`kAdaptyConfigured`) and on web/desktop since Adapty's Flutter plugin only supports Android/iOS |
| `EpcQrBuilder` | `lib/services/epc_qr_builder.dart` | Pure Dart. Builds the EPC069-12 text payload from a `BankAccount` + amount + reference. Throws `ArgumentError` on invalid input — callers must validate the form first |
| `AmountParser` | `lib/services/amount_parser.dart` | Pure Dart. Turns typed text into an amount; returns null for ambiguous input such as `1.234` |
| `IbanValidator` | `lib/services/iban_validator.dart` | SEPA country + length table and ISO 7064 MOD 97-10 checksum, used both for form validation and defensively inside `EpcQrBuilder` |

## Startup sequence

`lib/main.dart`:
1. `MultiProvider` constructs all three providers (each starts loading its state immediately in its constructor).
2. `_StartupGate` reads the `zpayr.onboarding_seen` flag from `shared_preferences` via a `FutureBuilder`, without blocking `main()`.
3. Shows `OnboardingScreen` (first launch, or if the flag read fails — fails open rather than hanging) or `MainShell`, the bottom-nav shell (Übersicht/Mehr, plus a Kunden tab that exists but isn't wired in) wrapping `HomeScreen` and `SettingsScreen`.

## Project layout

```
lib/
  main.dart                  # App entry, provider wiring, startup gate
  models/                    # Plain data classes (BankAccount, QrGenerationRecord)
  providers/                 # ChangeNotifier state (bank account, subscription, usage)
  services/                  # Business logic, storage, SDK wrappers (no Flutter UI deps)
  screens/                   # One file per full screen or sheet
  widgets/                   # Shared/reusable UI (glass card, gradient button, logo, custom route)
  theme/                     # App colors and ThemeData (light/dark)
tool/generate_icon.dart      # Production app icon generator
tool/generate_icon_candidates.dart # Generates three non-production 1024px icon candidates for design selection
test/                        # Unit tests (EPC/IBAN logic) + screenshot capture + boot smoke test
website/                     # Static marketing site + web QR generator (zpayr.com); privacy-policy.html and eula.html are the exact filenames the app links to; the app's imprint link goes to zbilt.com/legal
store-assets/                # App Store / Play Store listing assets: icon master, screenshot placeholders, feature graphic, release notes
```

## Platform targets

Android: `minSdk` 29 (Android 10), `compileSdk` 37, `targetSdk` from Flutter (36). Build tools are the newest set this Flutter release (3.50) fully supports: Gradle 9.5.0, Android Gradle Plugin 9.3.1, Kotlin 2.4.20. Newer versions exist, but AGP 9.4+ needs a Gradle version Flutter does not support yet. Widgets come from the `material_ui` / `cupertino_ui` packages, not `package:flutter/material.dart` (deprecated).

The Flutter app has runners for Android, iOS, web, Windows, and Linux. The
Linux target uses Flutter's standard GTK/CMake runner in `linux/`. On Fedora,
building it requires `cmake`, `ninja-build`, and `gtk3-devel` to be installed
on the development machine.

### Website note (`website/`)

The web QR generator (`website/js/epc.js`) is a faithful JS port of `EpcQrBuilder` + `IbanValidator` + `AmountParser` and produces byte-identical payloads to the app — if the Dart side changes, the port must be updated in the same change (and vice versa). QR rendering (the generator and the amount-open donation QR on the landing page) uses `qrcode-generator` 2.0.4, self-hosted in `website/js/vendor/`; `stringToBytes` must be set to its UTF-8 function, since the library defaults to Latin-1 and would garble names like "Müller". Baloo 2 is self-hosted in `website/fonts/`. The site makes no third-party requests. The website defaults to `prefers-color-scheme` (matching the app's default `ThemeMode.system` behavior) but also offers an explicit light/dark toggle (`website/js/theme.js`) in the nav bar; a chosen theme is persisted in `localStorage` (`zpayr-theme`) and applied via a `data-theme` attribute on `<html>`, with a small inline script in each page's `<head>` applying the stored choice before first paint to avoid a flash of the wrong theme. `website/js/i18n.js` provides URL-driven (`?lang=`), non-persisted German/English/Spanish/French/Italian/Portuguese/Dutch/Polish navigation, hero, and donation localisation. All remaining page and generator text is in `website/js/i18n-content.js` (English, Spanish; German is in the HTML, other languages fall back to English), and each legal page holds German, English and Spanish versions in `data-lang-block` articles. Run `node tool/check_website.js` before publishing; it preserves the locale on internal `.html` links.

## Visual design system

Shared visual pieces live in `lib/widgets/` and `lib/theme/`, applied consistently across screens rather than styled ad hoc per screen. The palette is deep navy (`AppColors.primary`) + teal accent (`AppColors.secondary`), set in `lib/theme/app_colors.dart`; the typeface is **Baloo 2** (`lib/theme/app_theme.dart`, bundled in `assets/fonts/`, never downloaded).

Tokens live in `lib/theme/app_colors.dart`: `AppRadius` (8/12/16/20/24, cards at `xl`=20) and `AppSpacing` (4/8/12/16/20/24/32/40/48) — widgets should reach for these constants rather than hardcoding new gap/radius values.

| Piece | File | Purpose |
|---|---|---|
| `AppBackground` | `lib/widgets/app_background.dart` | Ambient backdrop behind every main screen (Home, Transactions, Customers, Settings, Bank Account, Paywall, Legal) — a flat, subtle top-to-bottom theme-color gradient, deliberately not a decorative glow/blur. Onboarding keeps its own stronger, intentionally-branded gradient instead (a splash moment, not the ambient default) |
| `BankCard` | `lib/widgets/bank_card.dart` | The app's actual card surface — solid theme surface color, hairline border, soft shadow, no blur/translucency. Used across Home, Transactions, Settings, Bank Account, and the payment sheet's QR card. (`GlassmorphicCard` in `lib/widgets/glassmorphic_card.dart` is an older frosted-glass variant kept in the codebase but not used by any current screen) |
| `GradientButton` | `lib/widgets/gradient_button.dart` | Inline primary CTA — solid brand-color fill (name kept for backwards compatibility), colored glow shadow, plus a faint top-to-center white sheen (`Positioned.fill` inside a `ClipRRect`) for a glossy, raised look. `AppRadius.lg` (16) corners, 56px tall. Used inline: Home's "New payment code" (inside the "Neue Zahlung erstellen" card) and the Paywall's product purchase buttons |
| `FloatingCta` | `lib/widgets/floating_cta.dart` | The floating save/create CTA — a brand-styled `FloatingActionButton.extended` (white-on-primary, same glow shadow) mirroring `GradientButton`'s API (`label`/`icon`/`loading`/null-to-disable). Every action that saves or creates something floats pinned above the content/keyboard instead of scrolling with the form: Bank Account's "Save account", and the payment sheet's per-stage actions ("Generate QR code", "New", "See zpayr Pro") |
| `AppBottomNav` | `lib/widgets/app_bottom_nav.dart` | The bottom navigation: a `BottomAppBar` (Übersicht/Mehr — Kunden exists but isn't wired in) with a `CircularNotchedRectangle` notch for `MainShell`'s docked `FloatingActionButton` (`floatingActionButtonLocation: centerDocked`), which opens `PaymentSheet` from any tab; hosted by `MainShell` (`lib/screens/main_shell.dart`) |
| `ZpayrMark` | `lib/widgets/zpayr_logo.dart` | The brand mark — a navy debit card (teal chip, "Z", number line) inside a rounded teal scan frame. `paintScanFrame` in the same file also draws the frame around payment codes. Used in every app bar and on onboarding/paywall; mirrored by `tool/generate_icon.dart` for the launcher icon |
| `AmountDisplay` | `lib/widgets/amount_display.dart` | The dominant, large-type rendering of a payment amount + currency symbol — used in the payment sheet's result stage so the amount reads as the most important element on screen |
| `PaymentQrCard` | `lib/widgets/payment_qr_card.dart` | The scan-to-pay QR on its white quiet-zone card, with an optional "scan with a banking app" caption underneath; wraps a `RepaintBoundary` so the caller can screenshot just the code for sharing |
| `StatusBadge` | `lib/widgets/status_badge.dart` | Icon + title + description callout on a tinted surface, used for the payment sheet's honest "ready to scan" status (color is never the only signal) |

## Why the naming: "fixed values" vs. "editable surface"

This distinction recurs throughout the code and docs because it's the app's core UX constraint:
- **Fixed values** = account holder name, IBAN, BIC. Set once in `BankAccountScreen`; nothing else can change them.
- **The only editable surface** = the `PaymentSheet` (amount, reference), reachable exclusively via `MainShell`'s docked floating scan button — `HomeScreen` itself has no payment-creation UI at all any more, just the read-only receiving-account card and recent activity.
