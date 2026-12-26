# Documentation changelog

Dated log of app changes and which docs were touched. Newest first. See [`CONTRIBUTING.md`](CONTRIBUTING.md) for the rule this log enforces.

## 2026-12-26 — Debit-card logo, bank details removed

- **Logo:** the brand mark is now a debit card with chip, "Z" and number line inside a rounded scan frame: `ZpayrMark`, all launcher icons (Android, iOS, web, Windows), the website header and favicon, and the Play feature graphic (also moved from the old violet to teal). The frame around payment codes is rounded to match. The marketing images in `Design/` and `store_assets/OpenAI pics/` still show the old logo.
- **Privacy:** the operator's IBAN was removed from the last place in the current files (this changelog). Older git commits still contain it.
- Docs touched: 02, 03, this changelog. Diagram unchanged: no screens, navigation, providers or services changed.

## 2026-12-26 — Imprint from zbilt.com, honest bank-fee wording

- **Imprint:** the app opens the legal notice on zbilt.com (German, English, Spanish; otherwise English) instead of zpayr.com. The website's imprint, privacy policy and terms use info@zbilt.com, as on zbilt.com, because zpayr.com has no mail server.
- **Bank fees (8 languages):** onboarding page 1 and the Legal & Fees screen say that banks may charge for incoming transfers, especially on business accounts, and that many banks do not allow business use of a personal account. On short screens the onboarding uses a smaller icon, so page 1 fits without scrolling (tested in all languages). Onboarding screenshots regenerated.
- Docs touched: 02, 03, 04, 07 (fee research, open points), this changelog. Diagram unchanged: no screens or navigation inside the app changed.

## 2026-12-25 — Two accounts, PayPal support, Impressum, release signing

- **Two bank accounts** in the free version, switchable in Settings, on the Übersicht and in the payment sheet; accounts can be removed. Log entries remember which account a code was for, so the last-code card never shows a code for a different account.
- **Instant transfer:** checked against EPC069-12 v3.1: the QR code cannot request it. A hint below the code explains where the payer selects it.
- **Support:** the website uses PayPal links instead of the SEPA donation QR; the web generator shows one after a code was saved. The app stays without donations because of the store rules.
- **Legal pages:** operator data from zbilt.com, hosting (Hostinger, Cloudflare), PayPal, supervisory authority. Focus on Germany and Austria.
- **Signing:** `android/key.properties` and `android/keystore.jks` (git-ignored) use the shared Zbilt upload key.
- Tests: `test/two_accounts_test.dart`. Docs touched: 01, 03, 05, 06, 07, diagram, README, this changelog.

## 2026-12-25 — Payment correctness, truthful claims, privacy, dependency update

- **Wrong amounts fixed:** the currency picker is gone (100 CHF/USD/GBP used to produce a code for 100 EUR). New `AmountParser` rejects ambiguous input (`1.234` used to become EUR 1.23); amounts below one cent are rejected. Same rules in `website/js/epc.js`.
- **IBAN and payload:** only SEPA countries with the correct length are accepted; line breaks in name or reference no longer shift payload fields. Bank Account shows a hint about the bank's name check.
- **Website QR encoding:** umlauts and accents were encoded as Latin-1 although the payload declares UTF-8; now UTF-8.
- **Privacy:** Baloo 2 is bundled in the app and on the website (`google_fonts`, Google Fonts and jsDelivr removed). Android backup is off. iOS Keychain leftovers are cleared after a reinstall. Adapty is not started while the key is a placeholder, and its advertising-ID and install-referrer permissions are removed from the Android app.
- **Texts (8 languages):** removed "any banking app" and "bank-grade security"; legal and price texts now match the app.
- **Website:** English and Spanish translations of all pages including the legal texts (other languages fall back to English), dead EU ODR link removed, support payment clearly labelled, main button now opens the generator, false claims removed. New `tool/check_website.js` lists what blocks publishing.
- **Updates:** all direct packages to their latest versions, migration to `material_ui`/`cupertino_ui`, Gradle 9.5.0, AGP 9.3.1, Kotlin 2.4.20, `compileSdk` 37, `minSdk` 24 → 29 (Android 10). Release signing reads `android/key.properties`.
- Tests added for all of the above. Docs touched: all numbered docs, `diagrams/app-flows.drawio`, root README, store release notes, this changelog.

## 2026-08-26 — Pricing UI hidden (app + website), website hero centering, donation-title encoding fix

- **App:** removed the Settings subscription/usage row (`_SubscriptionSection`/`_SubscriptionSectionState` in `lib/screens/settings_screen.dart`, plus the now-unused `paywall_screen.dart`/`subscription_provider.dart`/`foundation.dart` imports) — Settings no longer shows the Free/zpayr Pro plan, "Restore purchases", or the debug-only "unlock Pro" toggle. `PaywallScreen`, `SubscriptionProvider`, and `SubscriptionService` are untouched, so this is reversible. Reworded the onboarding carousel's 4th page (`onboardingPage4Title/Subtitle/Trust`, all 8 locales, regenerated via `flutter gen-l10n`) away from the free/Pro pitch to a pricing-free "your account, your control" message, with its icon changed from `Icons.workspace_premium_outlined` to `Icons.account_balance_wallet_outlined`. Removed the now-dead Settings→Paywall `e9` edge from `docs/diagrams/app-flows.drawio`.
- **Website:** removed the "Preise" (Free / zpayr Pro) section from `website/index.html`, and replaced a pricing-referencing advantage bullet with a pricing-free one ("Offener Standard"). Fixed a real display bug in `website/js/i18n.js`: the German/English `donation.title` strings contained a literal `&amp;` HTML entity but are injected via `textContent` (the `data-i18n` path), which doesn't decode entities — visitors were seeing the literal text "Probieren &amp; scannen" / "Try it &amp; scan" instead of the intended ampersand. Added a new `donation.thanks` caption ("Danke für deine Unterstützung" / localized per locale) under the IBAN note on the donation card.
- **Website hero:** the hero layout (`.hero-layout` in `website/css/style.css`) is now a single centered column on all screen sizes (was a two-column grid with the donation/QR card justified to the right on desktop, only centering on the ≤760px breakpoint) — the QR card is now centered "in the middle of the screen" at every width, not just on mobile. Also fixed the hero CTA's floating-button animation (`.btn-floating`/`@keyframes hero-pulse`), which was still scaling the button (`transform: scale(1.03)`) despite an earlier changelog entry describing it as shadow-only — it now animates `box-shadow` only, so it can't visually shift or overlap neighboring content.
- Verified via headless-Firefox screenshots of the website (desktop, mobile, and `?lang=en`) and `flutter analyze` (no issues) for the app changes. Docs touched: `03-features.md`, `04-screens-and-flows.md`, `06-business-model.md`, `diagrams/app-flows.drawio`, this changelog. Website-only changes tracked here per existing precedent, not in the numbered app docs.

## 2026-08-26 — Removed Share from the result stage, "New code" → "New"

- **Share button removed** from the payment sheet's result stage (`lib/screens/payment_sheet.dart`). Deleted the now-fully-orphaned `_share`/`_sharing` state and `lib/services/qr_share.dart` (its only caller), and dropped the now-unused `share_plus` dependency from `pubspec.yaml` (`flutter pub get` also dropped its transitive `cross_file`/`mime`/`share_plus_platform_interface`). Removed the now-unused `share`/`paymentSheetShareText` l10n keys from all 8 locales.
- **"New code" → "New"**, with a new icon (`Icons.refresh_rounded`, replacing `Icons.add_rounded`) — the `newCode` l10n key's value was shortened for all 8 locales rather than the key renamed, since it's still the same button/intent. Now the sole result-stage action, it was promoted from a secondary `OutlinedButton` to the same full-width primary `FloatingCta` style the form stage's "Generate QR code" uses, rather than leaving a single half-width button where two used to sit side by side.
- `docs/diagrams/app-flows.drawio` updated: removed the `x_share` node + `d4` edge (RepaintBoundary → PNG → OS share sheet, now dead), relabeled the result-stage node and its "New code"/Share edges to match, and reworded the payer-scans edge as a direct scan (no share step) rather than deleting the "payer's banking app" node, which is still accurate.
- Docs touched: `02-architecture.md`, `03-features.md`, `04-screens-and-flows.md`, `diagrams/app-flows.drawio`, this changelog.

## 2026-08-26 — Bottom nav elevation shadow

- `AppBottomNav`'s `BottomAppBar` (`lib/widgets/app_bottom_nav.dart`) now sets `elevation: 8` with an explicit `shadowColor` (theme-aware alpha, 0.4 dark / 0.18 light), matching the app bar elevation fix from the previous entry — same reason: Material 3's default elevation is a colored surface-tint overlay, not a visible drop shadow, and this widget already sets `surfaceTintColor: Colors.transparent`.
- Docs touched: `03-features.md`, this changelog.

## 2026-08-26 — Language dropdown, square-cornered QR flush with its brackets, app bar elevation

- **Settings → Language is now a dropdown:** replaced the `Wrap` of 8 `_LanguageChip` toggle buttons with a single `DropdownButton` (`_LanguageSection`, `lib/screens/settings_screen.dart`) — more compact for 8 options, and reads as a standard picker rather than a toggle grid. `_LanguageChip` removed as dead code.
- **QR code card:** `PaymentQrCard` (`lib/widgets/payment_qr_card.dart`) lost its rounded corners (square white card now), and the teal scan-viewfinder corner brackets moved from an 8px outset past the card's edges to flush with them — the code now reads as framed *inside* the brackets rather than the brackets floating as a separate accent outside the card.
- **App bar elevation:** `AppBarTheme` (`lib/theme/app_theme.dart`, light and dark) now sets `elevation: 2` with an explicit `shadowColor` and `surfaceTintColor: Colors.transparent` (previously `elevation: 0`, flat). Material 3's default elevation look is a colored surface-tint overlay rather than a visible drop shadow, so both had to be set to actually get a shadow under the bar.
- Docs touched: `03-features.md`, this changelog.

## 2026-08-26 — Last code on Übersicht, free-tier limit disabled, EULA future-changes clause

- **Übersicht tab now shows the last generated code:** a new `_LastCodeCard` (`lib/screens/home_screen.dart`) sits between the receiving-account card and the transaction list, rebuilding a live, scannable EPC QR (`EpcQrBuilder.build`, reusing `PaymentQrCard`) from the newest `QrGenerationRecord`'s amount/reference — the log only stores those fields, not the payload, so it's rebuilt against the *current* receiving account (or `ExampleAccount.build` if none is set up, same fallback the payment sheet uses). Only shown once at least one code exists. New `homeLastCodeTitle` l10n key added for all 8 locales.
- **Free-tier daily limit temporarily disabled:** `UsageLimiterService.canGenerate` (`lib/services/usage_limiter_service.dart`) now always returns `true`. `freeDailyLimit`, `remainingFree()`, the local generation log, and the "Daily free limit reached" paywall-upsell stage are all left in place, unused for now — re-enabling later is restoring the one line that was replaced. Requested pending finalization of the business model (subscriptions, possibly user accounts).
- **EULA (`website/eula.html`) §6** now discloses in advance that the currently free feature scope may later require a zpayr Pro subscription, and that structural changes such as introducing a user account (registration/login) may be made — so this isn't sprung on users unannounced later.
- Docs touched: `03-features.md`, `04-screens-and-flows.md`, `06-business-model.md`, `07-legal-and-compliance.md`, `diagrams/app-flows.drawio`, this changelog.

## 2026-08-26 — Website theme toggle, Linux taskbar icon, domain fixed to zpayr.com

- **Website light/dark toggle:** added a sun/moon icon button (`#theme-toggle`) to the nav bar on all 5 pages, backed by `website/js/theme.js`. The site still defaults to `prefers-color-scheme` (unchanged), but a click now sets an explicit `data-theme="light"|"dark"` attribute on `<html>` and persists the choice in `localStorage` (`zpayr-theme`), overriding OS preference from then on. `style.css`'s dark-mode block was duplicated from a single `@media (prefers-color-scheme: dark)` rule set into that media query scoped with `:root:not([data-theme="light"])` (OS-dark-unless-overridden-to-light) plus a parallel unconditional `:root[data-theme="dark"]` block (explicit override regardless of OS preference). Each page's `<head>` gained a small synchronous inline script that applies any stored choice before CSS paints, avoiding a flash of the wrong theme. New `theme.toggleLabel` i18n string added for all 8 locales in `website/js/i18n.js`. Verified via headless-Firefox screenshots of both the OS-dark default (shown: sun icon) and a forced `data-theme="light"` override (shown: light background, moon icon).
- **Linux taskbar icon:** the GTK runner (`linux/runner/my_application.cc`) never called `gtk_window_set_icon*`, so windows launched directly (not via an installed `.desktop` entry) showed a generic placeholder icon instead of the zpayr mark. Added a `gtk_window_set_icon_from_file()` call resolving `assets/icon/icon.png` (already bundled into `data/flutter_assets/` via `pubspec.yaml`) relative to the running executable's path (`/proc/self/exe`), with a `g_warning` on failure. Verified via `flutter run -d linux --release`: the build log shows no icon-load warning, and the icon file exists at the exact resolved path. (`xprop` itself could not be used to double-check the live window — this desktop session runs Wayland-native, not XWayland, so the GTK window isn't visible to X11 introspection tools.)
- **Domain fix:** replaced all remaining `zpayr.app` references with `zpayr.com` (`README.md`, `docs/02-architecture.md`, `docs/04-screens-and-flows.md`, `docs/07-legal-and-compliance.md`, `lib/screens/settings_screen.dart`, `store-assets/README.md` + both release-notes files, `website/eula.html`, `website/imprint.html`, `website/privacy-policy.html`).
- Terms of Use (`website/eula.html`) and Privacy Policy (`website/privacy-policy.html`) were already present as substantively complete German-language drafts (both still carry `[placeholder]` fields flagged for legal review before publishing) — no page was missing, so no new page was added.
- Docs touched: `02-architecture.md`, this changelog.

## 2026-08-26 — Merged Übersicht + Transaktionen, fixed unreadable Outlined/TextButton in dark mode

- **Dark-mode contrast, theme-level this time:** `OutlinedButtonThemeData`/`TextButtonThemeData` (`lib/theme/app_theme.dart`) set `foregroundColor: AppColors.primary` (navy) unconditionally, shared by both the light and dark `ThemeData` — so every `OutlinedButton`/`TextButton` in the app (payment sheet's "New code"/"Back", the paywall and onboarding text buttons) had near-zero contrast against the dark theme's near-black surfaces. Same bug class as the earlier per-screen dark-mode contrast fixes, just at the shared-theme level this time, which is why it slipped through that sweep. Both now use `AppColors.secondary` (teal).
- Merged the "Transaktionen" tab into "Übersicht": one screen now shows the receiving-account card (unchanged) followed by the *full* local transaction history (previously Übersicht showed only the newest 3, in a different card style, with the full list on its own tab) — same underlying `UsageProvider.fullHistory()` data, same per-entry card style the Transaktionen tab used (`_TransactionTile`: date + time, one `BankCard` per row) rather than the old grouped-single-card-with-dividers style. `MainShell` is back to two tabs (Übersicht, Mehr) plus the docked scan button; removed `transactions_screen.dart` and the now-unused `UsageProvider.recent`/`recentLimit` (the provider only exposes `fullHistory()` now).
- Docs touched: `02-architecture.md`, `03-features.md`, `04-screens-and-flows.md`, `diagrams/app-flows.drawio`, this changelog.

## 2026-08-26 — Docked floating scan button, centered payment sheet, Übersicht simplified back to read-only

- Reworked the bottom nav to Flutter's standard docked-FAB pattern: `AppBottomNav` is now a `BottomAppBar` with a `CircularNotchedRectangle` notch, and `MainShell` sets the scan action as `Scaffold.floatingActionButton` with `floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked`, replacing the earlier hand-positioned `Stack`/`Positioned` overlay button.
- `PaymentSheet` now presents as a **centered floating card** (`Center`, all four corners rounded, width-capped, no drag handle) instead of a bottom-anchored sheet. The amount field was already autofocused with a numeric-only keyboard; unchanged, just now more visible since it's the first thing in view.
- Removed the Übersicht tab's inline "Neue Zahlung erstellen"/"Zahlungscode" cards added in the previous entry — code generation is a single flow again, reachable only via the docked floating scan button on any tab. The Übersicht tab is back to read-only (receiving account + recent activity). The teal QR corner-bracket treatment moved to `PaymentSheet`'s own result QR instead of being lost with the inline card.
- Cleanup: removed `test/home_inline_payment_test.dart` (tested the now-removed flow) and 10 l10n keys that had become unused across this and the previous redesign pass (regenerated `AppLocalizations` after).
- Docs touched: `02-architecture.md`, `03-features.md`, `04-screens-and-flows.md`, `diagrams/app-flows.drawio`, this changelog.

## 2026-08-26 — App bar alignment, GiroCode error-correction level, website light-mode default

- Fixed the Übersicht tab's app bar: the logo+wordmark title was centered by the theme's `centerTitle: true` default, drifting toward mid-screen with nothing on the trailing side to balance it — didn't match the design reference (logo flush left). Now `centerTitle: false` on that one app bar. Also added the missing `automaticallyImplyLeading: false` to the Settings ("Mehr") tab's app bar for consistency with the other tabs.
- Raised the app's QR error-correction level from qr_flutter's default L (~7%) to **M (~15%)**, matching the EPC069-12/GiroCode implementation guidelines and the website's own QR generator (`qr-generator.js`, `donation-qr.js`), which already used M. Audited `EpcQrBuilder`'s payload structure against EPC069-12 — field order, line-ending, UTF-8 declaration matching the QR encoder's actual UTF-8 byte encoding, decimal-point amount format, quiet zone — and found it already spec-compliant.
- Website: flipped the CSS so **light mode is the default** (`:root`), with `@media (prefers-color-scheme: dark)` now the override for visitors whose OS prefers dark — previously dark was the unconditional default and light only applied under `prefers-color-scheme: light`. Verified both with headless-Firefox screenshots (default, and a profile-forced light override) rather than a live OS screenshot.
- The Übersicht tab's "Zahlungscode" result card now shows the amount (`AmountDisplay`) and recipient (name · masked IBAN) above the QR, not just the code — matches what the full payment sheet's result stage already showed.
- Docs touched: `03-features.md`, this changelog.

## 2026-08-26 — Website: navy/teal rebrand

- Rolled the app's new brand identity out to `website/`: navy `#10233F` + teal `#139A8C` (was indigo `#4f46e5`/violet), Baloo 2 typeface (via Google Fonts, was Inter), and the brand mark rebuilt as an inline SVG (navy "Z" + teal scan-viewfinder corners, theme-aware via `var(--text)`/`var(--secondary)`) replacing the old gradient-square `.brand-mark` div — applied across all 5 pages (`index.html`, `qr-generator.html`, `eula.html`, `privacy-policy.html`, `imprint.html`), in both the dark default and the `prefers-color-scheme: light` override (mirroring the app's light/dark parity).
- Flattened `.btn-primary`: removed the indigo glow shadow and hover lift; `.btn-floating`'s attention animation is now a subtle scale pulse instead of a shadow pulse.
- Added `website/img/favicon.png` (the app's own generated icon, `assets/icon/icon.png`) as the site favicon — same launcher icon everywhere now.
- Verified with headless-Firefox screenshots (dark default and a light-mode-forced local preview) rather than a live OS screenshot.
- Deliberately did not copy two elements from the design mockup's website reference image: a "trusted by REWE, Rossmann, Vapiano, L'Osteria, tegut, Solarisbank" partner-logo row, and a merchant dashboard mockup with aggregate transaction analytics. Neither is real — zpayr has no such partnerships and no merchant analytics dashboard — so reproducing them on the live marketing site would misrepresent the product, the same reasoning as omitting the fake "Zahlung erhalten" success card from the app itself (see the 2026-08-26 brand-redesign entry below).
- Docs touched: this changelog (website-only visual changes are tracked here per existing precedent, not in the numbered app docs).

## 2026-08-26 — Inline payment code on Übersicht, bottom-nav spacing fix

- Fixed the bottom nav's uneven icon spacing: with 3 visible tabs (Übersicht/Transaktionen/Mehr, Kunden hidden), a single `Row` of equally-flexed items gave the 2-tab side more width than the 1-tab side, so the center gap under the floating scan button drifted off-center. `AppBottomNav` now splits left/right into two independent `Expanded` halves (each `spaceEvenly` internally), which always split the bar exactly 50/50 regardless of per-side item count.
- The Übersicht tab's "Neue Zahlung erstellen" card now generates the scan-to-pay code **inline, on the same screen** (matching the design mockups), instead of opening `PaymentSheet`: amount + reference fields (EUR only, no currency picker), and on submit a "Zahlungscode" card appears right below with the QR (now optionally framed by the brand's teal corner brackets — `PaymentQrCard(showAccentCorners: true)`), a share button, an info link to Legal & Fees, and a trust line (or the red example-account warning badge in its place). The full `PaymentSheet` (currency picker, collapsible details) is still reachable from the bottom nav's floating scan button on any tab.
- Extracted the example-account fallback + one-time warning (`ExampleAccount`, `lib/services/example_account.dart`) and the QR-share capture (`shareQrCodeImage`, `lib/services/qr_share.dart`) out of `PaymentSheet` into shared helpers, since the new inline card needs the identical safety behavior rather than a reimplementation.
- Updated `test/payment_sheet_test.dart` to exercise `PaymentSheet.open` directly (rather than tapping a Home Screen button that no longer opens the sheet) and `test/settings_and_reference_prefix_test.dart`'s reference-prefill test to check the new inline field; added `test/home_inline_payment_test.dart` for the new flow.
- Docs touched: `03-features.md`, `04-screens-and-flows.md`, `diagrams/app-flows.drawio`, this changelog.

## 2026-08-26 — Dark-mode contrast fixes, flat buttons, hidden Kunden tab, example-account fallback

- Fixed poor dark-mode contrast: several icons, the Settings language/appearance selector's selected state, and the `ZpayrMark` brand mark used a fixed navy (`AppColors.primary`) foreground color, which is nearly invisible against the dark theme's near-black surfaces. Swapped these to `AppColors.secondary` (teal) or theme-aware neutrals; `ZpayrMark`'s fill is now `AppColors.textPrimaryFor(context)` instead of a fixed navy.
- Flattened `GradientButton` and `FloatingCta`: removed the colored glow shadow and glossy sheen overlay, matching the flat button style in the reference mockups.
- Hid the "Kunden" bottom-nav tab: `customers_screen.dart` still exists but `MainShell._tabs`/`AppBottomNav` no longer reference it — zpayr has no customer data model yet, so a permanent "coming soon" tab wasn't worth shipping.
- `PaymentSheet.open` no longer blocks when no bank account is set up. Generating a code without one now falls back to a clearly-fake example account (`_exampleAccount`, embedding an "example" marker directly in the EPC payload's beneficiary name) instead of refusing to generate, so a first-time user can try the flow end to end. A red frosted-glass banner (`lib/widgets/top_glass_snackbar.dart`) warns once, ever (persisted flag), and the result stage shows a standing red warning badge in place of the normal "Ready to scan" badge for as long as example data was used.
- Also cleared the stale `build/` directory (unrelated to app code — a local Linux CMake cache had recorded an old drive-mount path that no longer matched, breaking `flutter run -d linux`).
- Docs touched: `03-features.md`, `04-screens-and-flows.md`, `diagrams/app-flows.drawio`, this changelog.

## 2026-08-26 — Brand redesign and bottom navigation

- Replaced the indigo/Inter visual identity with a navy/teal palette (`AppColors`) and the **Baloo 2** typeface (`AppTheme`), matching new marketing mockups. Redesigned `ZpayrMark` (navy "Z" with an ascending-bars bottom stroke, framed by four teal scan-viewfinder corners) and regenerated the app icon (`tool/generate_icon.dart`) for Android, iOS, web, and Windows from the same mark.
- Added a four-tab bottom navigation (`AppBottomNav`, hosted by new `MainShell`): Übersicht (existing Home), Transaktionen (new — full generation history via `UsageProvider.fullHistory()`), Kunden (new — honest "coming soon" placeholder; zpayr has no customer data model), and Mehr (existing Settings). A floating center scan button opens the payment sheet from any tab via the new `PaymentSheet.open` helper, shared with the Übersicht card's own "New payment code" button.
- Reworked the Übersicht tab: the "New payment code" action moved from a floating action button into an inline button on a restyled "Neue Zahlung erstellen" card; the app bar's settings gear icon was removed (Settings is now the "Mehr" tab).
- Deliberately did not add a "payment received / successful" status card shown in the design mockups: the app has no way to detect whether a customer actually paid, and the existing code already avoids implying a success/fail status for the same reason.
- Docs touched: `02-architecture.md`, `03-features.md`, `04-screens-and-flows.md`, `diagrams/app-flows.drawio`, this changelog.

## 2026-08-24 — Linux desktop target

- Added Flutter's standard GTK/CMake Linux runner, enabling the app to build and run as a Linux desktop application.
- Documented Fedora's required host packages (`cmake`, `ninja-build`, and `gtk3-devel`) and the `flutter run -d linux` command.
- Docs touched: `02-architecture.md`, this changelog, and the root README.

## 2026-08-22 — Hero CTA hover stability

- Fixed the hero CTA shaking on hover: its ambient animation now pulses only the shadow, leaving the standard hover `translateY` as the sole transform owner.
- Docs touched: this changelog.

## 2026-08-22 — Responsive navigation and hero CTA

- Fixed navigation overlap at narrow widths: the nav is now a single, non-wrapping row with language selection retained; only the two highest-priority navigation links remain below 760px, while legal links remain available in the footer.
- Updated the hero action to "Jetzt mit deiner Banking-App probieren" and gave it a restrained floating emphasis animation (disabled by the existing reduced-motion rule). English receives the matching CTA translation.
- Docs touched: this changelog.

## 2026-08-22 — Hero store-launch badges

- Added non-interactive Google Play and App Store badges to the landing hero. Both are explicitly marked "Coming soon" and expose `aria-disabled="true"`, so they communicate planned availability without implying a live store listing or linking to a placeholder destination. The compact badges adapt to the existing light/dark website palettes.
- Docs touched: this changelog.

## 2026-08-22 — Hero QR and website language selection

- Moved the working, amount-open Zbilt donation QR from a lower landing-page section into the hero. The primary action is now "Probieren & scannen" and points at the immediately visible code; it remains a normal EPC069-12 SEPA transfer with the amount chosen in the payer's banking app.
- Added `website/js/i18n.js`: a no-cookie/no-storage, URL-driven (`?lang=`) selector for all app locales (de, en, es, fr, it, pt, nl, pl). It localises the shared navigation plus the hero and QR-callout pitch, sets the document language, and carries the selected locale across internal HTML links.
- Added translated legal-page notices explaining that German law applies and the German text is authoritative. The full legal bodies intentionally remain German until lawyer-reviewed translations exist; the new notices explicitly state this limitation rather than presenting unreviewed machine text as legal advice.
- Docs touched: `02-architecture.md`, `07-legal-and-compliance.md`, this changelog. No Flutter navigation, provider, service, data model, or flow diagram changed.

## 2026-08-22 — Unified light appearance, donation QR, and icon candidates

- **Light appearance:** fixed the remaining Flutter light-mode breaks rather than adding a redundant second theme. `_StartupGate` now uses the active scaffold color (no dark startup flash); onboarding now follows the selected System/Light/Dark brightness with a light indigo-paper ambient gradient, theme-aware text, icon panel, and security-pattern contrast; unselected Settings language chips now use the active divider color. This completes the existing `ThemeModeProvider` / `AppTheme.light()` support and aligns the app with the website's new system-driven light palette.
- **Website light theme:** added `prefers-color-scheme: light` tokens and component overrides for navigation, hero, cards, forms, data-safety content, donation card, and footer. It follows the device appearance and deliberately stores no browser preference, matching the app's default System mode without changing the no-cookie/no-tracking posture.
- **Donation QR:** added a real, amount-open EPC069-12 SEPA QR to `website/index.html` for recipient **Zbilt**. The QR intentionally has no amount so supporters choose it in their own banking app; `website/js/donation-qr.js` constructs the browser-local payload and renders it through the existing CDN QR library. Updated the privacy-policy draft to disclose that jsDelivr loads on the landing page as well as the generator page.
- **Icon selection set:** added `tool/generate_icon_candidates.dart` and generated `store-assets/icons/candidates/01-scan-transfer.png`, `02-sepa-route.png`, and `03-z-monogram.png` (all 1024px). All reuse pieces of the zpayr mark language (scan corners, transfer direction, or z monogram); `README.md` documents their selection roles and promotion process. The production `assets/icon/icon.png` is unchanged pending selection.
- Validation: `flutter analyze` on changed Flutter/tool files, HTML validation for all website pages, JavaScript syntax checks, and the existing EPC payload vector pass. Docs touched: `02-architecture.md`, `03-features.md`, `07-legal-and-compliance.md`, this changelog. No navigation/provider/service/data-model or flow-diagram changes.

## 2026-08-22 — Website pitch and data-safety refinement

- Reworked the landing-page hero to make the core proposition more immediate: one scan starts a normal SEPA transfer directly to the recipient account, without a zpayr account, intermediary, or per-transaction zpayr fee. The supporting trust strip now communicates money flow, pricing, and data posture in the same language.
- Removed the decorative QR-like SVG after review because it could look like a malformed barcode. It is replaced by a deliberately non-scannable payment-request/scan interface illustration; real, standards-compliant QR output remains exclusively in the web generator.
- Refined the palette toward a deeper navy with indigo/cyan highlights and added a data-minimization section that accurately reflects the current privacy policy: browser-local generator input, encrypted on-device app storage, and no cookies, analytics, or advertising networks. It links to the existing DSGVO information rather than asserting unverified certification/compliance.
- Corrected landing copy around SEPA transfer and TAN terminology. No Flutter app code, navigation, providers, services, data model, legal terms, or flow diagram changed.
- Validation: `html-validate website/*.html`, JavaScript syntax checks, and the EPC payload regression vector all pass. Docs touched: this changelog.

## 2026-08-22 — Website visual and usability refinement

- Refined the static `website/` into a stronger product presentation without changing the payment model or privacy claims: the landing hero now pairs the value proposition with a clearly illustrative payment-code card, followed by a concise three-part trust bar (SEPA standard, direct settlement, local generation). Navigation includes a generator CTA, cards and process steps have more deliberate hierarchy, and primary/secondary action states are clearer.
- Improved responsive behavior and accessibility across all website pages: visible keyboard focus states, skip-to-content links, reduced-motion support, generator status announcement, responsive hero and footer layouts, and simplified small-screen navigation.
- Polished the QR generator with a framed form surface, a stronger page header, and exact decimal-format validation (one optional comma/period separator and no more than two fraction digits), preventing malformed values from being parsed as unintended amounts.
- Corrected landing-page copy: "Deine IBAN", "SEPA-Überweisung" (instead of Dauerauftrag), and the missing "in der App" wording. No Flutter app code, navigation, providers, services, data model, or flow diagram changed.
- Docs touched: this changelog.

## 2026-08-22 — Marketing website + store release assets

- **New `website/` folder** (static, no build step, app's design language): landing page (`index.html`, German) with the business reasoning for zpayr (why scan-to-pay over card readers/payment providers for freelancers & small sellers), the advantages grid, how-it-works steps, and Free/Pro pricing; a **live web QR generator** (`qr-generator.html` + `js/epc.js` + `js/qr-generator.js`) that runs entirely client-side (no requests beyond the CDN'd `qrcode-generator` lib, no cookies, no storage) with live IBAN checksum validation and SVG download; and the three legal pages using the **exact filenames the app's Settings screen links to** (`imprint.html`, `privacy-policy.html`, `eula.html` — Impressum §5 DDG, DSGVO privacy policy, AGB/Nutzungsbedingungen). Legal texts are marked lawyer-review templates with `[…]` placeholders for company details.
- `website/js/epc.js` is a faithful JS port of `EpcQrBuilder` + `IbanValidator`; verified against the same test vectors as `test/epc_qr_builder_test.dart` (all pass — byte-identical payloads). Keep it in sync with the Dart side (noted in `02-architecture.md`).
- **New `store-assets/` folder**: `icons/icon-1024.png` (regenerated via `tool/generate_icon.dart`), iOS 6.7" (1290x2796) and Android phone (1080x2400) screenshot placeholders as branded SVGs (`01-home`, `02-payment-form`, `03-qr-result`, `04-usage-limit-pro`), Android feature graphic (1024x500 SVG), `release-notes/ios.md` + `release-notes/android.md` (v1.0.0 first-release copy), and a `README.md` with per-store specs and the pre-release workflow (real screenshots replace the SVG placeholders).
- No app code, navigation, providers, services, or data models changed — `diagrams/app-flows.drawio` wasn't touched.
- Docs touched: `02-architecture.md` (project layout + website sync note), `07-legal-and-compliance.md` (legal URLs now exist as drafts in `website/`, still need hosting + legal review), this changelog.

## 2026-08-22 — Payment sheet form input polish

- **Amount field is numbers-only**: added a `FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))` to the amount field in `lib/screens/payment_sheet.dart` — letters and other symbols can no longer be typed at all (previously only the numeric keyboard was suggested, but paste/desktop keyboards could insert anything). `.` and `,` stay allowed because the validator parses both as decimal separators.
- **Currency dropdown height matches the amount field**: the amount field's 32px type made its box taller than the currency dropdown's in the same row. The dropdown now renders its selected value in the same 32px/w800 style (`isExpanded: true`, larger 28px arrow; menu items stay at a compact 20px), so both input boxes compute identical heights from identical font metrics.
- No business logic, navigation, l10n, or data-model changes; `diagrams/app-flows.drawio` wasn't touched.
- Docs touched: `04-screens-and-flows.md` (generate-flow step 2), this changelog.

## 2026-08-22 — Floating save/create buttons

- **Buttons reimplemented as floating buttons**: every action that saves or creates something now floats pinned above the content instead of being the last row of a scrollable form (the old structure). New shared widget `FloatingCta` (`lib/widgets/floating_cta.dart`) — a brand-styled `FloatingActionButton.extended` (white-on-primary, same glow shadow, `label`/`icon`/`loading`/null-to-disable API mirroring `GradientButton`) — now backs all of them:
  - **Home**: "New payment code" refactored from an inline shadow-`Container`+FAB to `FloatingCta` (visuals unchanged apart from the shadow corner now matching the FAB's real 16px shape).
  - **Bank Account**: "Save account" moved out of the form `ListView` into `Scaffold.floatingActionButton` — stays visible while scrolling and above the keyboard while editing.
  - **Payment Sheet**: restructured into two zones — scrollable stage body + a pinned action area under it (its own `AnimatedSwitcher`, keyed per stage). Form stage pins "Generate QR code" (+ the red "add a bank account first" hint when disabled), result pins "New code" (outlined, left) + "Share" (`FloatingCta`, right), limit-reached pins "Back" (left) + "See zpayr Pro" (`FloatingCta`, right). The generating stage pins nothing.
- `GradientButton` remains only for inline CTAs (Paywall product buttons); the onboarding `_PrimaryButton` is untouched.
- Test fix: `settings_and_reference_prefix_test.dart` scrolled the form by targeting the old inline "Save account" row; it now scrolls to the reference-prefix helper text (the save button, being pinned, is always visible and can't drive the scroll).
- No navigation, screens, providers, services, or l10n strings changed — `diagrams/app-flows.drawio` wasn't touched.
- Docs touched: `02-architecture.md` (widgets table: `FloatingCta`, `GradientButton` scope), `04-screens-and-flows.md` (save/generate/result flows, sheet layout note), this changelog.

## 2026-08-22 — Button theme fix, Home recent-activity list

- **Button styling bug fix**: `AppTheme` never defined `outlinedButtonTheme`/`textButtonTheme`, so `OutlinedButton`/`TextButton` fell back to Material 3 defaults (stadium/pill shape, ~40px tall) while the custom `GradientButton` uses a 16px-radius rounded rect at 56px tall — visibly mismatched where they sit side by side (e.g. "New code" next to "Share" in the payment sheet result). Added matching `OutlinedButtonThemeData`/`TextButtonThemeData` to both light and dark themes (`lib/theme/app_theme.dart`) so every button family now shares the same shape/height language. Verified via a widget test asserting the resolved `OutlinedButtonThemeData.style` (56px min height, 16px corner radius).
- **Home: recent activity**: added a "Recent activity" card to `HomeScreen` showing the last 3 generated codes (reference/fallback label, time, amount), reusing `UsageLimiterService.exportLog()` (already kept for the daily quota) via a new `UsageProvider.recent` getter — no new storage or business logic. Reuses `AmountDisplay` (compact mode) for the trailing amount. Hidden until at least one code has been generated. Deliberately has no success/fail indicator, since the app has no way to know whether a code was ever paid — see the payment-sheet scope note above.
- New l10n keys (all 8 locales): `homeRecentActivityTitle`, `homeRecentActivityFallbackLabel`.
- No navigation, provider *shape*, or data-model changes beyond the additive `UsageProvider.recent`/`recentLimit`; `diagrams/app-flows.drawio` wasn't touched.
- Docs touched: `03-features.md` (Home screen section), this changelog.

## 2026-08-22 — Payment sheet fintech redesign

- **Scope note**: the app has no live payment-confirmation backend (no scan/processing/settled webhook) — it only pre-fills a static SEPA QR code and explicitly disclaims that it "doesn't process or guarantee this payment" (`paymentSheetBankFeeDisclaimer`). So this pass restyles the real result stage as an honest "ready to scan" state, not a fabricated live payment-status flow.
- Payment sheet result stage (`lib/screens/payment_sheet.dart`) rebuilt around three new reusable widgets: `AmountDisplay` (dominant amount typography), `PaymentQrCard` (QR + quiet zone + scan caption, still wraps a `RepaintBoundary` for sharing), and `StatusBadge` (icon+title+description "ready to scan" callout, `AppColors.info`).
- Result layout is now responsive: stacked (QR → amount/status) under ~520px width, QR-left/amount-and-status-right two-column above it (tablet/desktop), inside a sheet content area capped at 680px so it doesn't stretch edge-to-edge on large screens.
- Recipient stays visible (trust check); reference, a short reference ID (from the existing `QrGenerationRecord.id`, previously discarded), and the creation time now sit behind a collapsible "Payment details" toggle instead of always-on rows.
- Amount input field enlarged (32px) in the form stage; the "generating" stage got a small QR icon inside its spinner instead of a bare `CircularProgressIndicator`.
- Design tokens: `AppRadius.sm` corrected to 8 (was unused at 6) and added `AppRadius.xxl`=24; `AppSpacing` extended with `sm2`=12, `md2`=20, `xxl`=40, `xxxl`=48 to match the intended 4/8/12/16/20/24/32/40/48 scale. `GradientButton` corner radius bumped from `AppRadius.md` (12) to `AppRadius.lg` (16).
- New l10n keys (all 8 locales): `paymentSheetReadyBadge`, `paymentSheetReadyBadgeSubtitle`, `paymentSheetScanInstruction`, `paymentSheetDetailsToggle`, `paymentSheetGeneratedAtLabel`, `paymentSheetReferenceIdLabel`.
- No business logic, navigation, providers, or data model changed — purely visual/UI, so `diagrams/app-flows.drawio` wasn't touched.
- Docs touched: `03-features.md` (payment code generation section), `02-architecture.md` (visual design system table corrected and extended), this changelog.

## 2026-08-19 — Visual design pass (ambient background, highlights)

- Added `AppBackground` (`lib/widgets/app_background.dart`) — a subtle dual-glow ambient backdrop — applied behind Home, Settings, Bank Account, Paywall, and Legal.
- `GlassmorphicCard` gained a top-edge highlight overlay for a "light catching the card" look. **Fixed a crash introduced and caught in the same pass:** the first version tried a brighter top `BorderSide` combined with `borderRadius`, which `BoxDecoration` disallows (non-uniform border + radius throws `FlutterError` at paint time) — every card on every screen would have crashed. Caught by `flutter test` (the reference-prefix widget tests from the prior entry), fixed by moving the highlight to a separate `Stack` overlay instead of the border.
- `GradientButton` gained a faint glossy top sheen.
- Added colored glow accents to the Home FAB, the Paywall brand mark, and the Payment Sheet's QR result (the glow is outside the `RepaintBoundary` so it isn't captured in the shared PNG).
- Docs touched: `02-architecture.md` (new "Visual design system" section), this changelog. No screen/navigation/provider/service changes, so `diagrams/app-flows.drawio` wasn't touched.

## 2026-08-19 — Light/dark mode selector, reference abbreviation, billing investigation

- **Light mode**: added `ThemeModeProvider` (`lib/providers/theme_mode_provider.dart`) and a Settings → Appearance System/Light/Dark selector (`_AppearanceSection` in `lib/screens/settings_screen.dart`), wired into `MaterialApp.themeMode`. Also fixed a pre-existing bug where most screens hardcoded secondary/muted text to the dark-theme palette regardless of active theme (poor contrast in light mode); added `AppColors.textSecondaryFor/textMutedFor/textPrimaryFor(context)` helpers and switched every affected override. Onboarding intentionally stays fixed-dark (branded splash).
- **Reference abbreviation**: added `BankAccount.referencePrefix` (optional, ≤20 chars), a new field on the Bank Account screen, persisted via `BankAccountService`/secure storage. `PaymentSheet` now pre-fills the reference field with it on open (editable/clearable per code).
- **Billing investigation**: confirmed (see [`06-business-model.md`](06-business-model.md)) that true per-code metered billing needs backend infrastructure (auth/customer identity, a sync endpoint, Stripe metered billing or equivalent) that doesn't exist in this app — Apple/Google IAP can't do arbitrary metering client-side. No backend was built; this was a design/feasibility check, not an implementation task. `UsageLimiterService.exportLog()` remains the ready-made local data source for whenever that backend gets built.
- Docs touched: `03-features.md`, `02-architecture.md`, `05-data-and-storage.md`, `04-screens-and-flows.md`, `diagrams/app-flows.drawio` (architecture page: added `ThemeModeProvider`), this changelog.
- Tests added: `test/settings_and_reference_prefix_test.dart` (Appearance toggle, reference-abbreviation round-trip, payment-sheet pre-fill).

## 2026-08-19 — Initial documentation set

Created the `docs/` folder from a full read of the existing codebase (v1.0.0+1). No app code was changed — this is a documentation baseline.

- Added: `01-overview.md`, `02-architecture.md`, `03-features.md`, `04-screens-and-flows.md`, `05-data-and-storage.md`, `06-business-model.md`, `07-legal-and-compliance.md`, `README.md`, `CONTRIBUTING.md`, this changelog.
- Added: `diagrams/app-flows.drawio` — two-page draw.io diagram (Screen Flow; Architecture and Data Flow) covering onboarding, home, bank account setup, payment-sheet generation (form/generating/result/limit-reached), paywall, settings, and legal, plus the UI → provider → service → storage/external layering.
- Added: root `CLAUDE.md` pointing future work (human or AI-assisted) at the docs-sync rule.
