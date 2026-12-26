# Features

Each feature entry: what it does, where it lives, and how it's implemented. **When you add, change, or remove a feature, add/update its entry here** (see [`CONTRIBUTING.md`](CONTRIBUTING.md)).

## Onboarding

First-launch-only 4-page carousel explaining the value prop (page 1 says that zpayr takes no cut but the user's bank may charge for incoming transfers, especially on business accounts), the fixed-account model, code generation, and direct-to-your-account control (no zpayr account or middleman). Skippable except on the last page (the button there just finishes onboarding instead). The 4th page previously pitched the free/zpayr-Pro plan split — reworded since pricing is currently hidden from the app; see [`06-business-model.md`](06-business-model.md).

- `lib/screens/onboarding_screen.dart`
- Seen/not-seen state: `shared_preferences` key `zpayr.onboarding_seen`, checked by `_StartupGate` in `lib/main.dart`.

## Bank account setup ("fixed values")

One form — account holder name, IBAN, optional BIC, optional local-only nickname, optional reference abbreviation — that is the single source of truth for every QR code generated. Validated for SEPA country, length and checksum; a hint asks for the holder name exactly as registered with the bank, because banks compare name and IBAN (Verification of Payee); IBAN input auto-formats into 4-character blocks while typing.

- `lib/screens/bank_account_screen.dart`
- Model: `lib/models/bank_account.dart`
- Validation: `lib/services/iban_validator.dart` (SEPA length table + ISO 7064 MOD 97-10)
- Persistence: `lib/services/bank_account_service.dart` → OS Keychain/Keystore via `flutter_secure_storage`
- State: `lib/providers/bank_account_provider.dart`

### Reference abbreviation

An optional short string (`BankAccount.referencePrefix`, e.g. `"INV-"`, ≤20 chars) saved alongside the account. It is **not** a fixed/locked value like the holder name or IBAN — it only *seeds* the payment sheet's reference field the next time a code is generated (`PaymentSheet.initState` in `lib/screens/payment_sheet.dart`), so a recurring invoice-number prefix doesn't have to be retyped every time. The user can still freely edit or clear it per code before generating; it's persisted the same way as the rest of the account (secure storage), but never encoded into the QR payload itself beyond whatever ends up in the final reference text.

## Brand identity & bottom navigation

The app's visual identity: a deep-navy/teal palette (`lib/theme/app_colors.dart`, `AppColors.primary`/`AppColors.secondary`) and the rounded **Baloo 2** typeface (`lib/theme/app_theme.dart`, bundled in `assets/fonts/`), replacing the earlier indigo/Inter treatment. The brand mark (`ZpayrMark` in `lib/widgets/zpayr_logo.dart`) is a debit card (teal chip, "Z", number line) inside a rounded teal scan frame — reused in every app bar and on onboarding/paywall, and mirrored by the app-icon generator (below) for the launcher icon on every platform. The card's fill is theme-aware (`AppColors.textPrimaryFor(context)`) rather than a fixed navy, since a fixed dark navy fill is nearly invisible against the dark theme's near-black background.

**Dark-mode contrast:** every small accent icon/text/selected-state color in the app (bank-account and legal-link icons, the Settings appearance selector's selected option, the subscription section's Pro badge, and — the theme-level version of the same bug — every `OutlinedButton`/`TextButton` in the app, e.g. the payment sheet's "New code"/"Back" buttons) uses `AppColors.secondary` (teal) or a theme-aware neutral instead of the bare `AppColors.primary` navy — navy only appears as a full-bleed button/container fill with white content on top, never as a foreground color on a themed surface, since deep-navy-on-near-black has essentially no contrast in dark mode. The `OutlinedButtonThemeData`/`TextButtonThemeData` fix lives in `lib/theme/app_theme.dart` (`_outlinedButtonTheme`/`_textButtonTheme`) since both are shared by the light and dark `ThemeData` — easy to miss because the bug isn't in any individual screen's code. (The Settings language selector was chip-based when this fix landed; it's now a `DropdownButton`, whose menu styling comes from the framework rather than this custom coloring.)

**Buttons are flat**, matching the reference mockups: `GradientButton` and `FloatingCta` are a solid brand-color fill with no glow shadow or glossy sheen overlay (both were removed).

**App bars and the bottom nav carry a slight elevation**, unlike buttons: `AppBarTheme` (`lib/theme/app_theme.dart`, both light and dark) sets `elevation: 2`, and `AppBottomNav`'s `BottomAppBar` (`lib/widgets/app_bottom_nav.dart`) sets `elevation: 8` — both pair it with an explicit `shadowColor` and `surfaceTintColor: Colors.transparent`, since Material 3's default elevation look is a colored surface-tint overlay rather than a visible drop shadow; both had to be set explicitly to actually see a shadow (cast upward, above the bar, in the bottom nav's case).

Below the "Übersicht" tab, a bottom navigation (`lib/widgets/app_bottom_nav.dart`, hosted by `lib/screens/main_shell.dart`'s `MainShell`) replaces the old single-screen layout: **Übersicht** (Home) and **Mehr** (Settings), plus a floating teal scan button *docked into the bar itself* — Flutter's standard `Scaffold.floatingActionButton` + `FloatingActionButtonLocation.centerDocked`, with `AppBottomNav` built as a `BottomAppBar` using `CircularNotchedRectangle` to carve out the notch the button sits in. (This replaced an earlier hand-positioned `Stack`/`Positioned` overlay — the docked FAB is simpler and keeps the notch/button aligned by construction.) Tapping it opens `PaymentSheet` (`PaymentSheet.open`, flies out of the button's own on-screen position via `FlyFromRectRoute`) — the app's **only** entry point into code generation; nothing on Übersicht itself is editable. Tab content is kept alive via `IndexedStack`, not rebuilt on every switch. A third tab, **Kunden** (`lib/screens/customers_screen.dart`), exists in the codebase but is intentionally not wired into `MainShell` — zpayr has no customer data model yet, so the tab is hidden rather than shipped as a permanent "coming soon" placeholder. There used to be a separate "Transaktionen" tab too; it was merged into Übersicht (see below) since both were just showing the same local receipt log at different lengths.

The bar's items are split into two independent halves (each its own `Expanded` with `MainAxisAlignment.spaceEvenly`), not one `Row` of equally-flexed items — this matters even at just 2 visible tabs (1 per side today) because it's what keeps the notch (and the docked button above it) centered regardless of how many tabs end up on each side, rather than relying on the current count happening to split evenly.

- `lib/theme/app_colors.dart`, `lib/theme/app_theme.dart`
- `lib/widgets/zpayr_logo.dart`, `tool/generate_icon.dart`
- `lib/widgets/app_bottom_nav.dart`, `lib/screens/main_shell.dart`
- `lib/widgets/gradient_button.dart`, `lib/widgets/floating_cta.dart`

## Übersicht tab (home)

One screen, three parts, top to bottom: the receiving account (read-only masked IBAN/holder name, hidden entirely if the account isn't set up yet); the **last generated code**, rebuilt as a live, scannable QR from the newest log entry (only shown once at least one code exists); and — filling the rest of the screen — the full local transaction history below that. The Übersicht/Transaktionen split used to be two separate tabs (Übersicht showing the newest 3, Transaktionen showing everything) until they were merged: same underlying receipt log, just different lengths, so a second tab wasn't earning its place. No payment-*creation* UI lives on this screen at all — generating a *new* code is the same single flow everywhere, reachable via the docked floating scan button (see "Brand identity & bottom navigation" above and "Payment code generation" below); the last-code card is display-only.

The last-code card (`_LastCodeCard`) rebuilds the EPC QR payload (`EpcQrBuilder.build`) from the newest `QrGenerationRecord`'s amount/reference, since the log itself only stores those fields, not the payload — it uses the *current* receiving account (or `ExampleAccount.build`, same fallback as the payment sheet, if none is set up), so if the account changed since that code was generated, the redrawn code reflects the current account rather than what was actually scanned at the time. Acceptable for a glanceable "here's your last code" card; not a re-issuable receipt.

The list below it — `UsageProvider.fullHistory()` re-reads and sorts the entire local log (`UsageLimiterService.exportLog()`), one card per entry (reference or a "Payment code" fallback, date + time, amount), with an empty state explaining that generated codes will show up here once any exist. It's a receipt trail, not a payment-status list: since the app can't detect whether the customer actually paid (see "Payment code generation"), each row only shows that a code was generated, never a success/fail indicator.

- `lib/screens/home_screen.dart` (`_ReceivingCard`, `_LastCodeCard`, `_EmptyState`, `_TransactionTile`)
- `lib/providers/usage_provider.dart` (`fullHistory()`)

## Kunden tab (built, not wired in)

zpayr has no customer/CRM data model — every payment code is generated on the spot, with no account needed on either side of the transfer. The screen (an honest "coming soon" placeholder rather than invented customer data) exists but is **not currently reachable in the app** — `MainShell` only lists Übersicht/Mehr. Wire it back into `MainShell._tabs` and `AppBottomNav`'s `items` once customer data is an actual feature.

- `lib/screens/customers_screen.dart` (unreferenced by any screen — kept for the future feature, not dead code to delete)

## Payment code generation

The core feature, and the app's **only** editable surface — `PaymentSheet` (`lib/screens/payment_sheet.dart`), opened exclusively via the docked floating scan button (`PaymentSheet.open`, any tab). It appears as a centered floating card (not a bottom sheet — see "Screens and flows" for the presentation details), flying out of the button's own on-screen position via `FlyFromRectRoute` (a custom `PageRouteBuilder`). Fields: amount (numeric-only keyboard, autofocused as soon as the sheet opens), reference (optional, single line, ≤140 chars — pre-filled with the account's saved reference abbreviation, if any; see "Reference abbreviation" above), and a collapsible "Payment details" section.

Submitting:
1. Checks the daily quota (`UsageProvider.canGenerate`) — blocks with a dedicated "limit reached" stage if exhausted and not Pro.
2. Resolves the account to embed: the real stored `BankAccount` if complete, otherwise the shared example fallback (see below).
3. Builds the EPC069-12 payload from that account + form values (`EpcQrBuilder.build`).
4. Records the generation (`UsageProvider.recordGeneration`, for quota + local receipt log — feeds the Übersicht tab's transaction list).
5. Renders the QR (`qr_flutter`, via `PaymentQrCard`, error-correction level M) with a dominant `AmountDisplay`, an honest blue "Ready to scan" `StatusBadge` (recipient visible for a quick trust check; reference/reference-id/creation-time behind a collapsed "Payment details" toggle), and a single "New" action to start another code — never claims more than "the code is ready," since the app has no way to detect that the customer has actually scanned or paid (see the bank-fee disclaimer). There is no share/export action — removed along with `share_plus` (see [`CHANGELOG.md`](CHANGELOG.md)); a code is meant to be scanned directly off the device it was generated on.

**Instant transfers can't be preset.** EPC069-12 v3.1 (19 March 2024, section 2.2) allows only `SCT` as identification code and has no field for instant payment. Some web pages mention `INST`; it is not in the standard and could make banking apps reject the code. The result screen tells the user that the payer selects the instant transfer (`paymentSheetInstantHint`).

**Two accounts (free).** Up to two bank accounts can be stored (`BankAccountService.maxAccounts`). Switch in Settings (radio button), on the Übersicht card or in the payment sheet; the choice is remembered. Switching also swaps the prefilled reference abbreviation unless the user already typed something. Accounts can be removed on the bank account screen.

Codes are always EUR: the standard has no other currency, so the former currency picker produced the same number of euros and was removed. `AmountParser` accepts `1234,56`, `1234.56` and fully grouped forms (`1.234,56`) and rejects ambiguous input (`1.234`) instead of guessing. The last-code card is hidden for old log entries in another currency.

### No bank account yet: example-account fallback

`PaymentSheet.open` doesn't block when the bank account isn't set up (it used to redirect straight to a bottom snackbar pointing at Settings — it no longer does). Instead, if the stored account is incomplete at submit time, the sheet builds the QR from a clearly-fake fallback (`ExampleAccount.build`, `lib/services/example_account.dart`: holder name = `paymentSheetExampleHolderName`, e.g. "Beispielkonto (Testdaten)"; IBAN `DE89370400440532013000`, the same placeholder IBAN already used as the Bank Account form's hint text) instead of blocking generation entirely — so a first-time user can try scan-to-pay end to end before setting up a real account. The example marker is embedded directly in the EPC payload's beneficiary-name field, so it's visible even inside the payer's banking app, on top of two in-app warnings:
1. **First time only, ever** (persisted flag `zpayr.example_account_warning_shown` in `shared_preferences`, checked by `ExampleAccount.maybeWarn`): a red frosted-glass banner (`lib/widgets/top_glass_snackbar.dart`, `TopGlassSnackbar.showWarning`) slides down from the top of the screen — a normal bottom `SnackBar` reads as routine, and this needed to read as more urgent.
2. **Every time**, for as long as that result is on screen: the usual blue "Ready to scan" badge is replaced with a red warning `StatusBadge` (same copy as the banner).

The form also shows a small non-blocking hint (`paymentSheetUsingExampleAccountHint`) near the Generate button while the account is incomplete, instead of disabling it.

- Account fallback + warning: `lib/services/example_account.dart` (`ExampleAccount`) — kept as its own module even though `PaymentSheet` is the only caller now, since it's the safety-critical piece and stayed easiest to reason about in isolation.
- Sheet: `lib/screens/payment_sheet.dart`; custom transition: `lib/widgets/fly_from_rect_route.dart`
- Warning banner: `lib/widgets/top_glass_snackbar.dart`
- Payload builder: `lib/services/epc_qr_builder.dart`
- QR rendering: `qr_flutter` package, wrapped by `lib/widgets/payment_qr_card.dart` — a square-cornered (not rounded) white card, framed flush by the brand's teal corner brackets so the code reads as sitting *inside* the frame rather than the brackets floating past its edges, and sets error-correction level M (~15% recovery) rather than qr_flutter's default L (~7%), matching the EPC069-12/GiroCode implementation guidelines and the website's own QR generator (`website/js/qr-generator.js`, `website/js/donation-qr.js`), which already used M
- Reusable result UI: `lib/widgets/amount_display.dart`, `lib/widgets/status_badge.dart`

## Free-tier usage limiting

3 QR generations per calendar day on the free plan, enforced entirely on-device — **temporarily disabled** (`UsageLimiterService.canGenerate` always returns `true`) while the business model, including subscriptions and possible user accounts, is finalized; see [`06-business-model.md`](06-business-model.md). Pro has no cap. A rolling 90-day local log still backs both the (currently unused) daily count and a future export/receipt trail, and still feeds the Übersicht tab's last-code card and history.

- `lib/services/usage_limiter_service.dart` (`freeDailyLimit = 3`)
- Model: `lib/models/qr_generation_record.dart`
- State: `lib/providers/usage_provider.dart`
- Storage: `shared_preferences` key `zpayr.usage.log.v1`

## zpayr Pro (subscription paywall)

**Pricing UI is temporarily hidden while the business model is finalized** — see [`06-business-model.md`](06-business-model.md). The Settings entry point was removed, so the only remaining trigger ("Daily free limit reached" stage of the payment sheet → "See zpayr Pro") is itself unreachable while the free-tier quota gate is also disabled. Nothing was deleted: re-enabling either the Settings row or the quota gate brings pricing back with no further code changes.

Flat-rate "unlimited generations" subscription via [Adapty](https://adapty.io). Falls back to a static explanation (no purchase button) if Adapty products aren't configured yet, instead of a broken buy flow. Includes "Restore purchases".

- `lib/screens/paywall_screen.dart`
- `lib/services/subscription_service.dart` (Adapty SDK wrapper, Android/iOS only)
- `lib/services/adapty_config.dart` (placeholder API key/placement/access-level IDs — must be replaced before shipping)
- `lib/providers/subscription_provider.dart`
- **Debug-only "unlock Pro" toggle**, previously in Settings (gated on `kDebugMode`, no effect in release builds), for exercising the unlocked flow without a sandbox purchase — removed along with the rest of the Settings subscription row; `SubscriptionProvider.setDebugUnlocked` still exists for when that row comes back.

## Settings

Central hub: bank account summary (tap to edit), legal links (in-app Legal & Fees screen, plus external Terms/Privacy/Imprint links — Terms and Privacy are hosted at zpayr.com, the imprint opens the operator's legal notice on zbilt.com; see [`07-legal-and-compliance.md`](07-legal-and-compliance.md)), and the app version/build label. The subscription/usage status row (+ restore purchases, + debug Pro toggle) was removed for now — see [`06-business-model.md`](06-business-model.md).

- `lib/screens/settings_screen.dart`

## Legal & fees guidance

Plain-language in-app page: zpayr isn't a payment institution and never touches money; the user's own bank may still charge fees, with a note on personal and business accounts; SEPA transfers aren't instantly reversible; EPC is EUR-only; bank data lives only in the device Keychain/Keystore. Explicitly framed as guidance, not legal advice. Linked from Settings and from the QR result screen.

- `lib/screens/legal_screen.dart`

## Appearance (light / dark / system)

A user-selectable theme override in Settings → Appearance: System (follows the OS setting — the previous, only behavior), Light, or Dark. Persisted locally so the choice survives restarts.

- `lib/providers/theme_mode_provider.dart` — `ThemeModeProvider`, persists to `shared_preferences` key `zpayr.theme_mode` (`'system' | 'light' | 'dark'`)
- Wired via `MaterialApp.themeMode` in `lib/main.dart`
- UI: `_AppearanceSection` in `lib/screens/settings_screen.dart` (three-way segmented selector)
- `lib/theme/app_theme.dart` already defined full `light()`/`dark()` `ThemeData` before this feature; what was missing was (a) a way to pick light mode independent of the OS, and (b) theme-aware colors — see next paragraph.

**Contrast fix bundled with this feature:** most screens previously overrode text color with the bare `AppColors.textSecondary`/`textMuted`/`textPrimary` constants, which are the *dark*-theme palette — so secondary/muted text stayed dark-theme-colored even when the light theme was active. Fixed by adding brightness-aware helpers `AppColors.textSecondaryFor(context)` / `textMutedFor(context)` / `textPrimaryFor(context)` (`lib/theme/app_colors.dart`) and switching every such override to use them. Onboarding now also follows the selected brightness: its branded ambient gradient, title/subtitle, icon panel, and security pattern use an indigo-paper light treatment in Light mode rather than forcing a dark splash.

## Language

A user-selectable app language in Settings → Language: a single-row dropdown (`DropdownButton`, framework-styled menu, no custom chip styling) listing all 8 supported locales (English, Español, Français, Deutsch, Italiano, Português, Nederlands, Polski). Was previously a `Wrap` of selectable chips (`_LanguageChip`); replaced with a dropdown since a picker for 8 options reads more like a form field than a set of toggles. Persisted locally so the choice survives restarts.

- `lib/providers/locale_provider.dart` — `LocaleProvider`, persists to `shared_preferences` key `zpayr.locale`
- Wired via `MaterialApp.locale` in `lib/main.dart`
- UI: `_LanguageSection` in `lib/screens/settings_screen.dart`

## App icon generation (dev tool, not shipped)

Programmatic icon generation via `package:image`, no external design tool — draws the same debit-card mark and rounded scan frame as `ZpayrMark`, and also writes `store-assets/icons/icon-1024.png` and `website/img/favicon.png` (full-bleed white background, since platform tooling applies its own corner/adaptive masking) onto a 1024×1024 source PNG, then `flutter_launcher_icons` fans that out to Android, iOS, web, and Windows launcher icons in one run.

- `tool/generate_icon.dart` → `assets/icon/icon.png` → `flutter_launcher_icons` config in `pubspec.yaml` (`dart run tool/generate_icon.dart && dart run flutter_launcher_icons`)

## Store screenshot capture (dev tool, not shipped)

Onboarding screenshots for App Store/Play Store listings are captured directly from the real onboarding screen (not mocked separately), so they always match what ships.

- `test/screenshot/onboarding_screenshots_test.dart` → `store_assets/ios_6.7in/`, `store_assets/android_phone/`
