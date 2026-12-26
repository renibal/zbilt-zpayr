# Legal and compliance notes

This is engineering documentation about what the app currently says and stores — **not legal advice, and not a replacement for one.** Anything below that touches regulatory status should be confirmed with a lawyer before release, per the in-app disclaimer itself.

## What the in-app Legal & Fees screen says

`lib/screens/legal_screen.dart`, plain-language, shown from Settings and linked from the QR result screen:

1. **zpayr does not process payments.** It only formats an EPC069-12 QR payload; the payer's bank executes an ordinary SEPA transfer. zpayr never holds, forwards, or has access to the money, and is not a payment institution, e-money institution, or payment service provider.
2. **The user's own bank may still charge fees** (transfer fees, FX charges, minimum processing times) — zpayr has no visibility into or control over those. Incoming SEPA transfers are usually free on personal accounts; business accounts often charge per booking, also for incoming payments; many banks do not allow business use of a personal account. Onboarding page 1 carries the short version.
3. **The user is responsible for what they enter.** SEPA transfers are generally not instantly reversible.
4. **Currency**: codes are EUR-only, and not every banking app can read them.
5. **Data storage**: bank account details live only in the device Keychain/Keystore, never on zpayr's servers (there are none — see [`05-data-and-storage.md`](05-data-and-storage.md)). Generated codes are logged locally for the history (about 90 days). An iOS device backup may include them.
6. **Price**: currently free without a limit.

The screen opens with an explicit banner: *"This page is general guidance, not legal advice. Consult a lawyer... and review it against the laws that apply where you and your payers are located."*

## Bank fees for incoming transfers (checked 26 December 2026)

A zpayr code starts an ordinary SEPA transfer, so the recipient's normal price for incoming transfers applies. There is no extra price for the QR code itself.

| Bank | Personal account | Business account |
| --- | --- | --- |
| bunq (price sheet of 8 July 2025) | Free | 100 to 500 transactions a year included on paid plans, then EUR 0.13 each; EUR 0.13 from the first on the Free plan |
| Sparkasse Freiburg (November 2026) | Included, except the "contovario" model | EUR 0.35 each |

bunq's higher fees (EUR 0.27, or 2.5 % for cards) apply to bunq.me payment links paid by iDEAL, Bancontact or card. They do not apply to a transfer started from a zpayr code. Do not claim that receiving is free.

## Still needed before release

- **Live legal pages are outdated** (checked 26 December 2026): zpayr.com still serves the old privacy policy, terms and imprint with unfilled placeholders. Upload the current `website/` folder.
- **Contact address**: all legal pages use info@zbilt.com. zpayr.com has no MX record (checked 26 December 2026), so do not publish an @zpayr.com address before a mailbox exists.

- **Terms of Use / Privacy Policy / Imprint**: in `website/`, linked from the app, in German, English and Spanish. The app's imprint link opens zbilt.com/legal directly (`SettingsScreen.imprintUrl`). `website/imprint.html` repeats the same operator data and e-mail address for the website; change it in both places. `node tool/check_website.js` must pass before publishing. A lawyer still has to review all three versions.
- **Tax and receipts**: zpayr is not a cash register; the terms say that receipt and bookkeeping duties stay with the user.
- **Adapty/store compliance**: subscription terms (auto-renewal, cancellation, price) must be presented per Apple/Google guidelines wherever the paywall is shown — currently `PaywallScreen` shows benefit copy and price via Adapty's live product data, but final review of App Store/Play Store subscription-disclosure requirements is still needed.
- **Regulatory classification** (researched December 2026, not legal advice): zpayr never holds funds, accesses accounts or submits payment orders, so no licence appears necessary (§ 2(1) no. 9 ZAG exempts technical service providers, but not payment initiation). This changes if zpayr forwards money, triggers transfers or reads accounts. The EU successor rules (PSD3/PSR) were adopted by Parliament on 15 December 2026 and are expected to apply from about late 2028. Have a lawyer confirm.
- **Markets**: Germany and Austria first — select only these two countries in Play Console and App Store Connect for the first release. Austrian users: card-like payments on site can fall under the cash register rules (Registrierkassenpflicht); have a tax adviser confirm how QR transfers are treated. Spain and Ireland only after testing with local banks. UK, US and Latin America are unsuitable (no EUR/SEPA payers). Switzerland uses its own QR-bill.
- **Stores**: Google Play needs the financial features declaration and, for financial services, an organization account; Apple may expect a legal entity as publisher.
- **Trademarks**: check "zpayr" and "GiroCode" in the DPMA and EUIPO registers.
- **Android permissions**: `AndroidManifest.xml` removes the advertising-ID and install-referrer permissions that the Adapty SDK adds. Answer "no" to Google Play's advertising ID question.
- **Third-party requests**: none. Fonts and the QR library are self-hosted, in the app too. The PayPal support links load nothing until they are clicked.
- **Support payments** (checked 25 December 2026): the app contains no donation or tip option, and must not get a PayPal link. Apple's guideline 3.1.1 provides in-app purchase for tips to the developer; the exception for gifts (3.2.1 (vii)) needs 100 % of the money to reach another individual. Google exempts tips from Play Billing only if 100 % reaches the creator, and PayPal deducts a fee. The website therefore carries the PayPal links (same account as zbilt.com). The app links only to the legal pages, never to the support section.
- **Website languages**: `?lang=` selector for eight languages. Page text and legal pages exist in German, English and Spanish; the others fall back to English. The German legal text prevails, but consumers keep the mandatory protection of their country.
- **EULA future-changes clause**: `website/eula.html` §6 now flags, in advance, that the currently free feature scope may later require a zpayr Pro subscription and that structural changes such as introducing a user account (registration/login) may be made — so users aren't caught unannounced if either happens. Still a lawyer-review draft like the rest of the page.

## Related

- Business/pricing constraints: [`06-business-model.md`](06-business-model.md)
- Data storage detail: [`05-data-and-storage.md`](05-data-and-storage.md)
