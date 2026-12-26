// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'zpayr';

  @override
  String get zpayrPro => 'zpayr Pro';

  @override
  String get freePlan => 'Kostenloser Plan';

  @override
  String get unlimitedGenerations => 'Unbegrenzte Generierungen';

  @override
  String get save => 'Speichern';

  @override
  String get close => 'Schließen';

  @override
  String get back => 'Zurück';

  @override
  String get next => 'Weiter';

  @override
  String get skip => 'Überspringen';

  @override
  String get getStarted => 'Loslegen';

  @override
  String get newCode => 'Neu';

  @override
  String get navOverview => 'Übersicht';

  @override
  String get navCustomers => 'Kunden';

  @override
  String get navMore => 'Mehr';

  @override
  String get onboardingPage1Title => 'Werde bezahlt ohne\nKartengebühren';

  @override
  String get onboardingPage1Subtitle =>
      'zpayr macht aus deiner IBAN einen QR-Code für SEPA-Überweisungen und behält nichts ein. Deine Bank kann Zahlungseingänge berechnen, vor allem bei Geschäftskonten.';

  @override
  String get onboardingPage1Trust => 'SEPA-Banküberweisung';

  @override
  String get onboardingPage2Title => 'Richte dein Konto\neinmal ein';

  @override
  String get onboardingPage2Subtitle =>
      'Gib deine Bankdaten in den Einstellungen ein. Sie bleiben fest hinterlegt – nichts auf dem Hauptbildschirm kann sie ändern.';

  @override
  String get onboardingPage2Trust => 'Sicher auf deinem Gerät gespeichert';

  @override
  String get onboardingPage3Title => 'Generiere einen Code\nin Sekunden';

  @override
  String get onboardingPage3Subtitle =>
      'Gib Betrag und Verwendungszweck ein und erhalte sofort einen QR-Code für Banking-Apps, die SEPA-Zahlungscodes scannen können.';

  @override
  String get onboardingPage3Trust => 'Für Banking-Apps mit QR-Scan';

  @override
  String get onboardingPage4Title => 'Dein Konto,\ndeine Kontrolle';

  @override
  String get onboardingPage4Subtitle =>
      'Kein zpayr-Konto, keine Zwischenstation – das Geld geht immer direkt auf das Konto, das du selbst festlegst.';

  @override
  String get onboardingPage4Trust => 'Ohne Konto bei zpayr';

  @override
  String get homeAppBarTitle => 'zpayr';

  @override
  String get homeSetupTitle => 'Richte dein Bankkonto ein';

  @override
  String get homeSetupSubtitle =>
      'Gib deine IBAN einmal ein – sie bleibt fest hinterlegt und wird für jeden generierten Code verwendet.';

  @override
  String get homeReceivingAccount => 'Empfangskonto';

  @override
  String get homeNoBankAccountSetup => 'Noch kein Bankkonto eingerichtet';

  @override
  String get homeNewPaymentCode => 'Neuer Zahlungscode';

  @override
  String get homeUnlimitedGenerationsPro => 'Unbegrenzte Generierungen · Pro';

  @override
  String homeFreeCodesLeftToday(Object remaining, Object limit) {
    return '$remaining von $limit kostenlosen Codes heute';
  }

  @override
  String get homeLastCodeTitle => 'Zuletzt erzeugt';

  @override
  String get homeRecentActivityTitle => 'Letzte Aktivität';

  @override
  String get homeRecentActivityFallbackLabel => 'Zahlungscode';

  @override
  String get paymentSheetTitle => 'Neuer Zahlungscode';

  @override
  String get paymentSheetAmountLabel => 'Betrag';

  @override
  String get paymentSheetAmountHint => '0,00';

  @override
  String get paymentSheetAmountRequired => 'Gib einen Betrag ein';

  @override
  String get paymentSheetAmountInvalid =>
      'Gib den Betrag ohne Tausenderpunkt ein, z. B. 1234,56';

  @override
  String get paymentSheetAmountTooLarge => 'Betrag ist zu hoch';

  @override
  String get paymentSheetReferenceLabel => 'Verwendungszweck (optional)';

  @override
  String get paymentSheetReferenceHint => 'z. B. Rechnung Nr. 1042';

  @override
  String get paymentSheetGenerateQrCode => 'QR-Code generieren';

  @override
  String get paymentSheetAddBankAccountFirst =>
      'Füge zuerst dein Bankkonto in den Einstellungen hinzu.';

  @override
  String get paymentSheetPreparingCode =>
      'Dein SEPA-Überweisungscode wird vorbereitet…';

  @override
  String get paymentSheetScanToPay => 'Zum Bezahlen scannen';

  @override
  String get paymentSheetToLabel => 'An';

  @override
  String get paymentSheetAmountSummaryLabel => 'Betrag';

  @override
  String get paymentSheetReferenceSummaryLabel => 'Verwendungszweck';

  @override
  String get paymentSheetBankFeeDisclaimer =>
      'Deine Bank kann eigene Überweisungsgebühren verlangen. zpayr verarbeitet oder garantiert diese Zahlung nicht – es füllt nur eine standardmäßige SEPA-Überweisung vor.';

  @override
  String get paymentSheetDailyLimitTitle =>
      'Tägliches kostenloses Limit erreicht';

  @override
  String get paymentSheetDailyLimitBody =>
      'Du hast die kostenlosen Codes für heute aufgebraucht. Upgrade auf zpayr Pro für unbegrenzte Generierungen oder komm morgen wieder.';

  @override
  String get paymentSheetSeePro => 'zpayr Pro ansehen';

  @override
  String paymentSheetRecipientChip(Object name, Object iban) {
    return 'An $name · $iban';
  }

  @override
  String get paymentSheetNoBankAccountChip => 'Kein Bankkonto eingerichtet';

  @override
  String get paymentSheetReadyBadge => 'Zahlung bereit';

  @override
  String get paymentSheetReadyBadgeSubtitle =>
      'Der Kunde kann den Code jetzt scannen.';

  @override
  String get paymentSheetScanInstruction => 'Mit Banking-App scannen';

  @override
  String get paymentSheetDetailsToggle => 'Zahlungsdetails';

  @override
  String get paymentSheetGeneratedAtLabel => 'Erstellt';

  @override
  String get paymentSheetReferenceIdLabel => 'Referenz-ID';

  @override
  String get bankAccountTitle => 'Bankkonto';

  @override
  String get bankAccountFixedValuesHint =>
      'Dies sind feste Werte – gib sie hier einmal ein. Auf dem Hauptbildschirm kannst du pro Code nur Betrag und Verwendungszweck ändern.';

  @override
  String get bankAccountHolderNameLabel => 'Kontoinhaber';

  @override
  String get bankAccountHolderNameHint => 'z. B. Jordan Rivera';

  @override
  String get bankAccountHolderNameRequired =>
      'Gib den Namen des Kontoinhabers ein';

  @override
  String get bankAccountHolderNameHelper =>
      'Genau so, wie er bei deiner Bank hinterlegt ist. Die Bank des Zahlers gleicht Name und IBAN ab und warnt bei Abweichungen.';

  @override
  String get bankAccountIbanLabel => 'IBAN';

  @override
  String get bankAccountIbanHint => 'DE89 3704 0044 0532 0130 00';

  @override
  String get bankAccountIbanRequired => 'Gib deine IBAN ein';

  @override
  String get bankAccountIbanInvalid =>
      'Das ist keine gültige IBAN aus einem SEPA-Land';

  @override
  String get bankAccountBicLabel => 'BIC / SWIFT (optional)';

  @override
  String get bankAccountBicHint => 'z. B. COBADEFFXXX';

  @override
  String get bankAccountNicknameLabel =>
      'Spitzname (optional, nur in der App sichtbar)';

  @override
  String get bankAccountNicknameHint => 'z. B. Freelance-Rechnungen';

  @override
  String get bankAccountReferencePrefixLabel =>
      'Verwendungszweck-Abkürzung (optional)';

  @override
  String get bankAccountReferencePrefixHint => 'z. B. RECH-';

  @override
  String get bankAccountReferencePrefixHelper =>
      'Wird am Anfang des Verwendungszweck-Felds vorausgefüllt, sobald du einen neuen Code generierst – praktisch für ein wiederkehrendes Rechnungsnummern-Präfix. Du kannst es pro Code trotzdem bearbeiten oder löschen.';

  @override
  String get bankAccountSaveAccount => 'Konto speichern';

  @override
  String get bankAccountSaving => 'Speichern…';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsBankAccountSection => 'Bankkonto';

  @override
  String get settingsAppearanceSection => 'Erscheinungsbild';

  @override
  String get settingsSubscriptionSection => 'Abo & Nutzung';

  @override
  String get settingsLegalSection => 'Rechtliches';

  @override
  String get settingsLanguageSection => 'Sprache';

  @override
  String get settingsFreePlanSubtitle =>
      '3 kostenlose Codes pro Tag · für private/persönliche Nutzung';

  @override
  String get settingsNotSetupYet => 'Noch nicht eingerichtet';

  @override
  String get settingsAddIbanToStart =>
      'Gib deine IBAN ein, um Codes zu generieren';

  @override
  String get settingsSystemTheme => 'System';

  @override
  String get settingsLightTheme => 'Hell';

  @override
  String get settingsDarkTheme => 'Dunkel';

  @override
  String get settingsRestorePurchases => 'Käufe wiederherstellen';

  @override
  String get settingsProRestored => 'zpayr Pro wiederhergestellt.';

  @override
  String get settingsNoSubscriptionFound => 'Kein aktives Abonnement gefunden.';

  @override
  String get settingsLegalFeesHints => 'Rechtliches & Gebührenhinweise';

  @override
  String get settingsLegalFeesHintsSubtitle =>
      'Bankgebühren, Haftung, was zpayr tut und nicht tut';

  @override
  String get settingsTermsOfUse => 'Nutzungsbedingungen';

  @override
  String get settingsTermsOfUseSubtitle =>
      'Lizenzbedingungen & akzeptable Nutzung';

  @override
  String get settingsPrivacyPolicy => 'Datenschutzerklärung';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Wie deine Daten verarbeitet werden';

  @override
  String get settingsImprint => 'Impressum';

  @override
  String get settingsImprintSubtitle => 'Rechtliche Informationen & Kontakt';

  @override
  String get settingsReplayOnboarding => 'Einführung wiederholen';

  @override
  String get settingsReplayOnboardingSubtitle =>
      'Zeige die Willkommens-Tour erneut';

  @override
  String settingsCouldNotOpenUrl(Object url) {
    return '$url konnte nicht geöffnet werden';
  }

  @override
  String get settingsAppVersionFallback => 'zpayr · by zbilt';

  @override
  String settingsAppVersion(Object version, Object buildNumber) {
    return 'zpayr · v$version (Build $buildNumber) · by zbilt';
  }

  @override
  String get settingsDebugUnlockPro => 'Debug: Pro freischalten';

  @override
  String get settingsDebugUnlockProSubtitle =>
      'Nur zum Testen – keine Auswirkung in Release-Builds.';

  @override
  String get paywallTitle => 'zpayr Pro';

  @override
  String get paywallUnlimitedTitle => 'Unbegrenzte Zahlungscodes';

  @override
  String get paywallOnProTitle => 'Du nutzt zpayr Pro';

  @override
  String get paywallOnProBody =>
      'Danke, dass du zpayr unterstützt. Generiere so viele Codes wie du brauchst.';

  @override
  String get paywallFreePlanBody =>
      'Der kostenlose Plan umfasst 3 Codes pro Tag – genug für gelegentliche Nutzung. Pro entfernt dieses Limit vollständig.';

  @override
  String get paywallBenefitUnlimited => 'Unbegrenzte QR-Codes, jeden Tag';

  @override
  String get paywallBenefitNoWaiting =>
      'Kein Warten auf das kostenlose Kontingent von morgen';

  @override
  String get paywallBenefitSupport => 'Prioritätsupport bei Kontoproblemen';

  @override
  String get paywallPricingNotConfigured =>
      'Die Preise sind noch nicht konfiguriert. Sobald Produkte im Adapty-Dashboard eingerichtet sind, erscheinen sie hier mit dem Preis, den der App Store oder Play Store an der Kasse anzeigt.';

  @override
  String get paywallRestorePurchases => 'Käufe wiederherstellen';

  @override
  String get paywallSubscriptionExplanation =>
      'zpayr Pro ist ein Flatrate-Abonnement für unbegrenzte Generierungen. Es ist keine nutzungsbasierte Abrechnung – siehe Einstellungen → Rechtliches & Gebührenhinweise.';

  @override
  String get paywallPurchaseDidNotComplete =>
      'Der Kauf wurde nicht abgeschlossen.';

  @override
  String get legalTitle => 'Rechtliches & Gebühren';

  @override
  String get legalNotice =>
      'Diese Seite ist eine allgemeine Orientierung, keine Rechtsberatung. Konsultiere einen Anwalt, bevor du dich für dein Unternehmen darauf verlässt, und prüfe sie nach den Gesetzen, die an deinem Standort und dem deiner Zahler gelten.';

  @override
  String get legalNotProcessorTitle => 'zpayr verarbeitet deine Zahlung nicht';

  @override
  String get legalNotProcessorBody =>
      'zpayr formatiert nur einen standardmäßigen SEPA-Überweisungs-QR-Code (EPC069-12, dasselbe Format wie \"GiroCode\" und ähnliche Banküberweisungs-QR-Codes). Beim Scannen werden die Banking-App des Zahlers mit deiner IBAN, dem Betrag und dem Verwendungszweck vorausgefüllt – die Bank des Zahlers führt dann eine normale Überweisung aus. zpayr hält, leitet nie Geld weiter und hat zu keinem Zeitpunkt Zugriff darauf; es ist keine Zahlungsinstitution, E-Geld-Institution oder Zahlungsdienstleister.';

  @override
  String get legalBankFeesTitle => 'Deine Bank kann weiterhin Gebühren erheben';

  @override
  String get legalBankFeesBody =>
      'Im Gegensatz zu Kartennetzwerken oder Checkout-Anbietern (Stripe, PayPal, SumUp ...) nimmt zpayr selbst nie einen Prozentsatz der Zahlung. Die sendende und/oder empfangende Bank kann jedoch eigene Überweisungsgebühren, Wechselkursgebühren oder Mindestbearbeitungszeiten anwenden – insbesondere bei grenzüberschreitenden oder Nicht-SEPA-Überweisungen. Prüfe das Gebührenverzeichnis deiner Bank; zpayr hat keine Einsicht in diese Gebühren und keine Kontrolle darüber. Bei Privatkonten sind eingehende SEPA-Überweisungen meist kostenlos. Geschäftskonten kosten oft eine Gebühr pro Buchung, auch bei Zahlungseingängen. Viele Banken erlauben keine geschäftliche Nutzung eines Privatkontos. Prüfe Preisverzeichnis und Bedingungen deiner Bank.';

  @override
  String get legalUserResponsibilityTitle =>
      'Du bist für deine Eingaben verantwortlich';

  @override
  String get legalUserResponsibilityBody =>
      'Überprüfe IBAN, Betrag und Verwendungszweck, bevor du einen Code teilst. So initiierte Banküberweisungen unterliegen den standardmäßigen SEPA-Regeln: Sie sind in der Regel nicht sofort rückgängig zu machen, und Lieferzeiten/Garantien werden von den beteiligten Banken festgelegt, nicht von zpayr.';

  @override
  String get legalCurrencyTitle => 'Währungsunterstützung';

  @override
  String get legalCurrencyBody =>
      'zpayr erzeugt Codes nur in EUR, weil der Scan-to-pay-QR-Standard keine andere Währung unterstützt. Nicht jede Banking-App kann diese Codes lesen; das unterscheidet sich je nach Land und Bank.';

  @override
  String get legalDataStorageTitle => 'Wo deine Daten gespeichert werden';

  @override
  String get legalDataStorageBody =>
      'Deine Bankdaten werden nur auf diesem Gerät im sicheren Speicher des Betriebssystems (Keychain / Keystore) gespeichert. Erzeugte Codes werden für deinen Verlauf etwa 90 Tage auf diesem Gerät protokolliert. zpayr betreibt dafür keine Server und erhält diese Daten nicht. Unter iOS können sie in deinem eigenen Geräte-Backup enthalten sein.';

  @override
  String get legalFreePlanTitle => 'Preis';

  @override
  String get legalFreePlanBody =>
      'zpayr ist derzeit kostenlos, privat wie geschäftlich und ohne Begrenzung der Anzahl der Codes. Falls später kostenpflichtige Funktionen hinzukommen, wirst du vorher informiert; ohne deine Zustimmung wird nichts berechnet.';

  @override
  String get transactionsEmptyTitle => 'Noch keine Codes';

  @override
  String get transactionsEmptySubtitle =>
      'Hier erscheinen die Zahlungscodes, die du generierst.';

  @override
  String get customersComingSoonTitle => 'Kundenverwaltung folgt bald';

  @override
  String get customersComingSoonSubtitle =>
      'zpayr verwaltet noch keine Kundenprofile – jeder Zahlungscode wird direkt vor Ort erstellt, ohne dass eine der beiden Seiten ein Konto braucht.';

  @override
  String get paymentSheetExampleHolderName => 'Beispielkonto (Testdaten)';

  @override
  String get paymentSheetUsingExampleAccountHint =>
      'Noch kein Bankkonto hinterlegt – dieser Code nutzt ein Beispielkonto, nicht für echte Zahlungen.';

  @override
  String get paymentSheetExampleWarningTitle =>
      'Beispieldaten – kein echtes Konto';

  @override
  String get paymentSheetExampleWarningBody =>
      'Dieser Code nutzt ein Beispielkonto und funktioniert nicht für echte Zahlungen. Richte dein echtes Bankkonto in den Einstellungen ein, bevor du einen Code weitergibst.';

  @override
  String get accountSwitch => 'Wechseln';

  @override
  String get accountUseForNewCodes => 'Für neue Codes verwenden';

  @override
  String get settingsAddSecondAccount => 'Zweites Konto hinzufügen';

  @override
  String get settingsAddSecondAccountSubtitle =>
      'Beim Erstellen eines Codes zwischen beiden wechseln';

  @override
  String get bankAccountRemove => 'Konto entfernen';

  @override
  String get bankAccountRemoveConfirm =>
      'Die Bankdaten werden von diesem Gerät gelöscht. Bereits erzeugte Codes bleiben im Verlauf.';

  @override
  String get paymentSheetInstantHint =>
      'Tipp: Für Geld in Sekunden kann der Zahler in seiner Banking-App „Echtzeitüberweisung“ wählen. Der QR-Code kann das nicht vorgeben.';
}
