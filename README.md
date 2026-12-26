# zpayr

Turn your IBAN into a scan-to-pay QR code for a standard SEPA bank transfer —
no cut for card networks or checkout providers (Stripe, PayPal, SumUp, ...).

Built with Flutter, sharing the "Zbilt-Zatalog" design system (Baloo 2 type,
navy/teal palette) used across the other Zbilt apps
(Pixplique, TickTag).

## How it works

- **Settings → Bank account** holds the *fixed values*: account holder name,
  IBAN, optional BIC. Nothing else in the app can change them.
- **Home** is otherwise read-only: the receiving account, today's free-tier
  usage, and one button — *New payment code*.
- Tapping that button opens the **only editable surface** in the app: a
  sheet that visually "flies out" of the button
  (`lib/widgets/fly_from_rect_route.dart`) with two fields — amount
  (EUR) and reference — and a *Generate* action.
- Generation builds an [EPC069-12](https://en.wikipedia.org/wiki/EPC_QR_code)
  payload (`lib/services/epc_qr_builder.dart`) — the same open standard
  behind Germany's "GiroCode" and similar SEPA credit-transfer QR codes used
  across the EU/EEA — and renders it with `qr_flutter`. Banking apps that
  support this standard read it and pre-fill a normal bank transfer.
  zpayr never touches the money.

## Business model, and where it's genuinely constrained

- **Free**: currently unlimited, for private and business use. A limit of
  3 codes per day exists in `lib/services/usage_limiter_service.dart` but is
  switched off.
- **Pro**: intended as "unlimited generations, billed ~$0.05/code/day" per
  the brief. That's *usage-based* pricing — Apple/Google in-app purchases
  only support fixed-price consumables or subscriptions, not arbitrary
  metering. What's actually implemented is a flat-rate "unlimited" Pro
  subscription via [Adapty](https://adapty.io) (`lib/services/adapty_config.dart`
  has a placeholder API key — replace it and configure products in the
  Adapty dashboard before shipping). If you want the literal metered price,
  you need a companion backend/web billing flow (e.g. Stripe metered
  billing) outside the app stores; `UsageLimiterService.exportLog()` already
  gives you the per-generation timestamp/amount data such a backend would
  need to invoice against.
- **Automation / n8n**: `EpcQrBuilder` and `IbanValidator` are pure Dart with
  no Flutter/UI dependency, specifically so the exact same payload logic can
  be ported into a headless context later (an n8n Function node, a small
  backend service) if bulk/scheduled code generation is wanted outside the
  app. The free-tier quota and paywall gating are on-device concerns and
  would need a server-side equivalent for that use case — they don't carry
  over automatically.

## Legal

`lib/screens/legal_screen.dart` (Settings → Legal & fees hints) covers, in
plain language: zpayr isn't a payment institution and never touches the
money; the user's *own bank* may still charge transfer/FX fees zpayr has no
visibility into; the EPC standard is EUR-only; bank data is stored only in
the device Keychain/Keystore. That screen is explicitly framed as guidance,
not a substitute for a lawyer-drafted Terms of Service / Privacy Policy —
`lib/screens/settings_screen.dart` links to the pages in `website/`, hosted at
zpayr.com. Run `node tool/check_website.js` before publishing them; it lists
every field that still has to be filled in.

## Android release signing

zpayr uses the same upload key as Zatalog and Pixplique. On a new machine, copy
`android/keystore.jks` from there and create `android/key.properties` (both are
git-ignored; never commit them, and keep a backup):

```
storeFile=keystore.jks
storePassword=...
keyAlias=upload
keyPassword=...
```

Without this file, release builds are signed with the debug key, which Google
Play rejects. Requires Android 10 (API 29) or newer.

## Assets

- **App icon**: generated programmatically at `assets/icon/icon.png` by
  `tool/generate_icon.dart` (pure-Dart, via `package:image` — no design
  tool involved). Regenerate after tweaking it with:
  ```
  dart run tool/generate_icon.dart
  dart run flutter_launcher_icons
  ```
- **Store onboarding screenshots**: `store_assets/ios_6.7in/` and
  `store_assets/android_phone/` are captured directly from the real
  onboarding screen (not mocked up separately) by
  `test/screenshot/onboarding_screenshots_test.dart`, so they always match
  what ships. Regenerate with:
  ```
  flutter test test/screenshot/onboarding_screenshots_test.dart
  ```

## Tests

```
flutter test                 # unit tests (EPC/IBAN logic) + a boot smoke test
flutter analyze               # static analysis
```

## Linux desktop

Linux desktop support is included. On Fedora, install the required host build
tools once, then run the app with Flutter:

```
sudo dnf install cmake ninja-build gtk3-devel
flutter run -d linux
```
