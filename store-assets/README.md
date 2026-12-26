# zpayr — Store-Release-Assets

Alles, was für die App-Store-Listings (Apple App Store + Google Play Store) gebraucht wird, liegt hier. Echte Screenshots ersetzen die Platzhalter vor dem Release.

## Struktur

```
store-assets/
├── icons/
│   └── icon-1024.png            # 1024x1024 Master-Icon (generiert via `dart run tool/generate_icon.dart`)
├── ios/
│   ├── PLACEHOLDER_6.7in.svg    # Master-Platzhalter 6.7"
│   └── screenshots/             # App Store: 6.7" (1290x2796) Pflichtgröße
│       ├── 01-home.svg          # Home mit Empfängerkonto + "New payment code"-FAB
│       ├── 02-payment-form.svg  # Zahlungsformular (Betrag/Währung/Verwendungszweck)
│       ├── 03-qr-result.svg     # QR-Result mit Betrag & "Ready to scan"
│       └── 04-usage-limit-pro.svg # Kontingent-Karte / Pro-Upsell
├── android/
│   ├── PLACEHOLDER_phone.svg    # Master-Platzhalter Phone
│   ├── screenshots/             # Play Store: Phone 1080x2400 (min. 2, max. 8)
│   │   └── 01…04 (wie iOS)
│   └── feature-graphic/
│       └── feature-graphic.svg  # 1024x500 Banner (Pflicht-Asset im Play-Listing)
└── release-notes/
    ├── ios.md                   # App-Store "What's new" (aktuelle Version)
    └── android.md               # Play-Store "Neu" (aktuelle Version)
```

## Screenshot-Spezifikationen (Stand: August 2026)

### Apple App Store
- Pflicht: **6.7" (1290 x 2796)** bzw. neuere 6.9"-Sets — App Store Connect verlangt den größten zu unterstützenden Displaytyp.
- Optional weitere Sets (6.5", iPad 13"), sonst skaliert Apple automatisch.
- Format: PNG oder JPEG, ohne Alpha, ohne abgerundete Ecken (Renderer beschnitten selbst).

### Google Play Store
- Phone: 1080 x 2400 (oder jedes 16:9–20:9-Äquivalent ≥ 320 px, ≤ 3840 px), Mindestens **2**, maximal 8 Screenshots.
- 7"-Tablet und 10"-Tablet-Sets: je 1 Screenshot minimum, wenn die App Tablets unterstützt (Flutter-Target tut das).
- **Feature Graphic**: 1024 x 500, PNG/JPEG — Pflicht, erscheint oben im Listing und in Anzeigen. Mitte frei halten (Play legt ggf. Play-Button/Video drauf).
- App-Icon: Play generiert es aus dem hochgeladenen 512x512-Icon — Master `icons/icon-1024.png` entsprechend auf 512 downsizen.

## Workflow vor einem Release

1. `dart run tool/generate_icon.dart` — regeneriert das Icon (falls Markenfarben geändert wurden), dann nach `icons/` kopieren.
2. Echte Screenshots aufzeichnen:
   - Simulator: `xcrun simctl io booted screenshot <name>.png` (6.7"-Device wählen)
   - Emulator: Android Studio → Device Manager → Screen Record / `adb exec-out screencast -p > <name>.png`
3. Screenshots in `ios/screenshots/` bzw. `android/screenshots/` als PNG **mit denselben Basisnamen** wie die Platzhalter ablegen (die `.svg`-Platzhalter dann löschen).
4. `release-notes/ios.md` und `release-notes/android.md` pflegen und in die Store-Konsolen übertragen.
5. Listing-URLs prüfen: Datenschutz-URL `https://zpayr.com/privacy-policy.html`, Support-URL `https://zpayr.com/imprint.html` (siehe `website/`).

## Rechtliches vor dem ersten Submit

- Datenschutzerklärung (DSGVO) und AGB unter zpayr.com live schalten (`website/`-Ordner, Platzhalter befüllen).
- Abonnement-Bedingungen (Auto-Renewal, Kündigung, Preis) im Paywall-Text den Apple-/Google-Vorgaben entsprechend zeigen.
- Siehe auch `docs/07-legal-and-compliance.md`.
