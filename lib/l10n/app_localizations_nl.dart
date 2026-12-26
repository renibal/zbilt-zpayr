// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'zpayr';

  @override
  String get zpayrPro => 'zpayr Pro';

  @override
  String get freePlan => 'Gratis plan';

  @override
  String get unlimitedGenerations => 'Onbeperkt genereren';

  @override
  String get save => 'Opslaan';

  @override
  String get close => 'Sluiten';

  @override
  String get back => 'Terug';

  @override
  String get next => 'Volgende';

  @override
  String get skip => 'Overslaan';

  @override
  String get getStarted => 'Aan de slag';

  @override
  String get newCode => 'Nieuw';

  @override
  String get navOverview => 'Overzicht';

  @override
  String get navCustomers => 'Klanten';

  @override
  String get navMore => 'Meer';

  @override
  String get onboardingPage1Title => 'Ontvang betalingen zonder\nkaartkosten';

  @override
  String get onboardingPage1Subtitle =>
      'zpayr maakt van je IBAN een QR-code voor SEPA-overboekingen en houdt niets in. Je bank kan kosten rekenen voor ontvangen betalingen, vooral zakelijk.';

  @override
  String get onboardingPage1Trust => 'SEPA-bankoverschrijving';

  @override
  String get onboardingPage2Title => 'Stel je rekening\néén keer in';

  @override
  String get onboardingPage2Subtitle =>
      'Voeg je bankgegevens toe in Instellingen. Deze blijven vast: niets op het hoofdscherm kan ze wijzigen.';

  @override
  String get onboardingPage2Trust => 'Veilig opgeslagen op je apparaat';

  @override
  String get onboardingPage3Title => 'Genereer een code\nin enkele seconden';

  @override
  String get onboardingPage3Subtitle =>
      'Voer bedrag en omschrijving in en ontvang direct een QR-code voor bankapps die SEPA-betaalcodes kunnen scannen.';

  @override
  String get onboardingPage3Trust => 'Voor bankapps met QR-scan';

  @override
  String get onboardingPage4Title => 'Jouw rekening,\njouw controle';

  @override
  String get onboardingPage4Subtitle =>
      'Geen zpayr-rekening, geen tussenpersoon — het geld gaat altijd rechtstreeks naar de rekening die je zelf instelt.';

  @override
  String get onboardingPage4Trust => 'Geen zpayr-rekening nodig';

  @override
  String get homeAppBarTitle => 'zpayr';

  @override
  String get homeSetupTitle => 'Stel je bankrekening in';

  @override
  String get homeSetupSubtitle =>
      'Voeg je IBAN één keer toe: deze blijft vast en wordt gebruikt voor elke gegenereerde code.';

  @override
  String get homeReceivingAccount => 'Ontvangende rekening';

  @override
  String get homeNoBankAccountSetup => 'Geen bankrekening ingesteld';

  @override
  String get homeNewPaymentCode => 'Nieuwe betaalcode';

  @override
  String get homeUnlimitedGenerationsPro => 'Onbeperkt genereren · Pro';

  @override
  String homeFreeCodesLeftToday(Object remaining, Object limit) {
    return '$remaining van de $limit gratis codes vandaag';
  }

  @override
  String get homeLastCodeTitle => 'Laatst gegenereerd';

  @override
  String get homeRecentActivityTitle => 'Recente activiteit';

  @override
  String get homeRecentActivityFallbackLabel => 'Betaalcode';

  @override
  String get paymentSheetTitle => 'Nieuwe betaalcode';

  @override
  String get paymentSheetAmountLabel => 'Bedrag';

  @override
  String get paymentSheetAmountHint => '0,00';

  @override
  String get paymentSheetAmountRequired => 'Voer een bedrag in';

  @override
  String get paymentSheetAmountInvalid =>
      'Voer het bedrag in zonder scheidingsteken voor duizendtallen, bijv. 1234,56';

  @override
  String get paymentSheetAmountTooLarge => 'Bedrag is te groot';

  @override
  String get paymentSheetReferenceLabel => 'Omschrijving (optioneel)';

  @override
  String get paymentSheetReferenceHint => 'bijv. Factuur #1042';

  @override
  String get paymentSheetGenerateQrCode => 'QR-code genereren';

  @override
  String get paymentSheetAddBankAccountFirst =>
      'Voeg eerst je bankrekening toe in Instellingen.';

  @override
  String get paymentSheetPreparingCode =>
      'Je SEPA-overschrijvingscode wordt voorbereid…';

  @override
  String get paymentSheetScanToPay => 'Scan om te betalen';

  @override
  String get paymentSheetToLabel => 'Naar';

  @override
  String get paymentSheetAmountSummaryLabel => 'Bedrag';

  @override
  String get paymentSheetReferenceSummaryLabel => 'Omschrijving';

  @override
  String get paymentSheetBankFeeDisclaimer =>
      'Je bank kan eigen overschrijvingskosten rekenen. zpayr verwerkt of garandeert deze betaling niet: het vult alleen een standaard SEPA-overschrijving voor.';

  @override
  String get paymentSheetDailyLimitTitle => 'Dagelijkse gratis limiet bereikt';

  @override
  String get paymentSheetDailyLimitBody =>
      'Je hebt de gratis codes van vandaag gebruikt. Upgrade naar zpayr Pro voor onbeperkt genereren, of kom morgen terug.';

  @override
  String get paymentSheetSeePro => 'Bekijk zpayr Pro';

  @override
  String paymentSheetRecipientChip(Object name, Object iban) {
    return 'Naar $name · $iban';
  }

  @override
  String get paymentSheetNoBankAccountChip => 'Geen bankrekening ingesteld';

  @override
  String get paymentSheetReadyBadge => 'Klaar om te scannen';

  @override
  String get paymentSheetReadyBadgeSubtitle =>
      'De klant kan deze code nu scannen.';

  @override
  String get paymentSheetScanInstruction => 'Scan met een bank-app';

  @override
  String get paymentSheetDetailsToggle => 'Betaalgegevens';

  @override
  String get paymentSheetGeneratedAtLabel => 'Aangemaakt';

  @override
  String get paymentSheetReferenceIdLabel => 'Referentie-ID';

  @override
  String get bankAccountTitle => 'Bankrekening';

  @override
  String get bankAccountFixedValuesHint =>
      'Dit zijn vaste waarden: stel ze hier één keer in. Op het hoofdscherm kun je alleen bedrag en omschrijving per code wijzigen.';

  @override
  String get bankAccountHolderNameLabel => 'Naam rekeninghouder';

  @override
  String get bankAccountHolderNameHint => 'bijv. Jordan Rivera';

  @override
  String get bankAccountHolderNameRequired =>
      'Voer de naam van de rekeninghouder in';

  @override
  String get bankAccountHolderNameHelper =>
      'Precies zoals bij je bank geregistreerd. De bank van de betaler vergelijkt naam en IBAN en waarschuwt als ze niet overeenkomen.';

  @override
  String get bankAccountIbanLabel => 'IBAN';

  @override
  String get bankAccountIbanHint => 'DE89 3704 0044 0532 0130 00';

  @override
  String get bankAccountIbanRequired => 'Voer je IBAN in';

  @override
  String get bankAccountIbanInvalid =>
      'Dit is geen geldige IBAN uit een SEPA-land';

  @override
  String get bankAccountBicLabel => 'BIC / SWIFT (optioneel)';

  @override
  String get bankAccountBicHint => 'bijv. COBADEFFXXX';

  @override
  String get bankAccountNicknameLabel =>
      'Bijnaam (optioneel, alleen zichtbaar in de app)';

  @override
  String get bankAccountNicknameHint => 'bijv. Freelance-facturen';

  @override
  String get bankAccountReferencePrefixLabel =>
      'Omschrijvingsafkorting (optioneel)';

  @override
  String get bankAccountReferencePrefixHint => 'bijv. FAC-';

  @override
  String get bankAccountReferencePrefixHelper =>
      'Wordt vooraf ingevuld aan het begin van het omschrijvingsveld elke keer dat je een nieuwe code genereert: handig voor een terugkerend factuurnummer-voorvoegsel. Je kunt het per code nog steeds bewerken of wissen.';

  @override
  String get bankAccountSaveAccount => 'Rekening opslaan';

  @override
  String get bankAccountSaving => 'Bezig met opslaan…';

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String get settingsBankAccountSection => 'Bankrekening';

  @override
  String get settingsAppearanceSection => 'Weergave';

  @override
  String get settingsSubscriptionSection => 'Abonnement & gebruik';

  @override
  String get settingsLegalSection => 'Juridisch';

  @override
  String get settingsLanguageSection => 'Taal';

  @override
  String get settingsFreePlanSubtitle =>
      '3 gratis codes per dag · voor privé/persoonlijk gebruik';

  @override
  String get settingsNotSetupYet => 'Nog niet ingesteld';

  @override
  String get settingsAddIbanToStart => 'Voeg je IBAN toe om codes te genereren';

  @override
  String get settingsSystemTheme => 'Systeem';

  @override
  String get settingsLightTheme => 'Licht';

  @override
  String get settingsDarkTheme => 'Donker';

  @override
  String get settingsRestorePurchases => 'Aankopen herstellen';

  @override
  String get settingsProRestored => 'zpayr Pro hersteld.';

  @override
  String get settingsNoSubscriptionFound => 'Geen actief abonnement gevonden.';

  @override
  String get settingsLegalFeesHints => 'Juridisch & kostenoverzicht';

  @override
  String get settingsLegalFeesHintsSubtitle =>
      'Bankkosten, aansprakelijkheid, wat zpayr wel en niet doet';

  @override
  String get settingsTermsOfUse => 'Gebruiksvoorwaarden';

  @override
  String get settingsTermsOfUseSubtitle =>
      'Licentievoorwaarden & acceptabel gebruik';

  @override
  String get settingsPrivacyPolicy => 'Privacybeleid';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Hoe je gegevens worden behandeld';

  @override
  String get settingsImprint => 'Juridische informatie';

  @override
  String get settingsImprintSubtitle => 'Juridische informatie & contact';

  @override
  String get settingsReplayOnboarding => 'Rondleiding herhalen';

  @override
  String get settingsReplayOnboardingSubtitle =>
      'Toon de welkomstrondleiding opnieuw';

  @override
  String settingsCouldNotOpenUrl(Object url) {
    return 'Kon $url niet openen';
  }

  @override
  String get settingsAppVersionFallback => 'zpayr · by zbilt';

  @override
  String settingsAppVersion(Object version, Object buildNumber) {
    return 'zpayr · v$version (build $buildNumber) · by zbilt';
  }

  @override
  String get settingsDebugUnlockPro => 'Debug: Pro ontgrendelen';

  @override
  String get settingsDebugUnlockProSubtitle =>
      'Alleen voor testen — geen effect in release-builds.';

  @override
  String get paywallTitle => 'zpayr Pro';

  @override
  String get paywallUnlimitedTitle => 'Onbeperkte betaalcodes';

  @override
  String get paywallOnProTitle => 'Je gebruikt zpayr Pro';

  @override
  String get paywallOnProBody =>
      'Bedankt voor je steun aan zpayr. Genereer zoveel codes als je nodig hebt.';

  @override
  String get paywallFreePlanBody =>
      'Het gratis plan bevat 3 codes per dag, genoeg voor incidenteel gebruik. Pro verwijdert die limiet volledig.';

  @override
  String get paywallBenefitUnlimited => 'Onbeperkte QR-codes, elke dag';

  @override
  String get paywallBenefitNoWaiting =>
      'Geen wachten op het gratis quotum van morgen';

  @override
  String get paywallBenefitSupport =>
      'Prioriteitsondersteuning voor accountproblemen';

  @override
  String get paywallPricingNotConfigured =>
      'Prijzen zijn nog niet geconfigureerd. Zodra producten zijn ingesteld in het Adapty-dashboard, verschijnen ze hier met de prijs die de App Store of Play Store toont bij de checkout.';

  @override
  String get paywallRestorePurchases => 'Aankopen herstellen';

  @override
  String get paywallSubscriptionExplanation =>
      'zpayr Pro is een flatrate-abonnement voor onbeperkt genereren. Het is geen gebruiksgebaseerde facturering — zie Instellingen → Juridisch & kostenoverzicht voor details.';

  @override
  String get paywallPurchaseDidNotComplete => 'De aankoop is niet voltooid.';

  @override
  String get legalTitle => 'Juridisch & kosten';

  @override
  String get legalNotice =>
      'Deze pagina is algemene richtlijn, geen juridisch advies. Raadpleeg een advocaat voordat je hierop vertrouwt voor je eigen bedrijf, en controleer deze tegen de wetten die gelden waar jij en je betalers zich bevinden.';

  @override
  String get legalNotProcessorTitle => 'zpayr verwerkt je betaling niet';

  @override
  String get legalNotProcessorBody =>
      'zpayr formatteert alleen een standaard SEPA-creditoverdracht-QR-code (EPC069-12, hetzelfde formaat als \"GiroCode\" en vergelijkbare bankoverschrijvings-QR-codes). Scannen vult de bankapp van de betaler vooraf in met je IBAN, het bedrag en de omschrijving: de bank van de betaler voert vervolgens een gewone bankoverschrijving uit. zpayr houdt, doorstuurt of heeft nooit toegang tot het geld, en is geen betaalinstelling, instelling voor elektronisch geld of betaaldienstverlener.';

  @override
  String get legalBankFeesTitle =>
      'Je bank kan nog steeds kosten in rekening brengen';

  @override
  String get legalBankFeesBody =>
      'In tegenstelling tot kaartnetwerken of checkout-aanbieders (Stripe, PayPal, SumUp...) houdt zpayr zelf nooit een percentage van de betaling in. De verzendende en/of ontvangende bank kan echter eigen overschrijvingskosten, wisselkoerskosten of minimale verwerkingstijden toepassen, vooral voor grensoverschrijdende of niet-SEPA-overschrijvingen. Raadpleeg het tarievenoverzicht van je bank; zpayr heeft geen zicht op en geen controle over deze kosten. Inkomende SEPA-overboekingen zijn op privérekeningen meestal gratis. Zakelijke rekeningen kosten vaak een bedrag per boeking, ook voor ontvangen betalingen. Veel banken staan zakelijk gebruik van een privérekening niet toe. Controleer de tarieven en voorwaarden van je bank.';

  @override
  String get legalUserResponsibilityTitle =>
      'Je bent verantwoordelijk voor wat je invoert';

  @override
  String get legalUserResponsibilityBody =>
      'Controleer IBAN, bedrag en omschrijving voordat je een code deelt. Bankoverschrijvingen die op deze manier worden gestart, volgen de standaard SEPA-regels: ze zijn over het algemeen niet direct terugdraaibaar, en leveringstijden/garanties worden bepaald door de betrokken banken, niet door zpayr.';

  @override
  String get legalCurrencyTitle => 'Valuta-ondersteuning';

  @override
  String get legalCurrencyBody =>
      'zpayr maakt alleen codes in EUR, omdat de scan-to-pay-QR-standaard geen andere valuta ondersteunt. Niet elke bankapp kan deze codes lezen; dat verschilt per land en bank.';

  @override
  String get legalDataStorageTitle => 'Waar je gegevens worden opgeslagen';

  @override
  String get legalDataStorageBody =>
      'Je bankgegevens worden alleen op dit apparaat opgeslagen, in de beveiligde opslag van het besturingssysteem (Keychain / Keystore). Gegenereerde codes worden ongeveer 90 dagen op dit apparaat bijgehouden voor je geschiedenis. zpayr gebruikt hiervoor geen servers en ontvangt deze gegevens niet. Op iOS kan je eigen apparaatback-up ze bevatten.';

  @override
  String get legalFreePlanTitle => 'Prijs';

  @override
  String get legalFreePlanBody =>
      'zpayr is momenteel gratis, voor privé- en zakelijk gebruik, zonder limiet op het aantal codes. Als er later betaalde functies komen, word je vooraf geïnformeerd en wordt er niets in rekening gebracht zonder je toestemming.';

  @override
  String get transactionsEmptyTitle => 'Nog geen codes';

  @override
  String get transactionsEmptySubtitle =>
      'Betaalcodes die je genereert, verschijnen hier.';

  @override
  String get customersComingSoonTitle => 'Klantenbeheer komt binnenkort';

  @override
  String get customersComingSoonSubtitle =>
      'zpayr bewaart nog geen klantprofielen — elke betaalcode wordt ter plekke gegenereerd, zonder dat een van beide partijen een account nodig heeft.';

  @override
  String get paymentSheetExampleHolderName =>
      'Voorbeeldrekening (testgegevens)';

  @override
  String get paymentSheetUsingExampleAccountHint =>
      'Nog geen bankrekening ingesteld — deze code gebruikt een voorbeeldrekening, niet voor echte betalingen.';

  @override
  String get paymentSheetExampleWarningTitle =>
      'Voorbeeldgegevens — geen echte rekening';

  @override
  String get paymentSheetExampleWarningBody =>
      'Deze code gebruikt een voorbeeldrekening en werkt niet voor echte betalingen. Stel je echte bankrekening in bij Instellingen voordat je een code deelt.';

  @override
  String get accountSwitch => 'Wisselen';

  @override
  String get accountUseForNewCodes => 'Gebruiken voor nieuwe codes';

  @override
  String get settingsAddSecondAccount => 'Tweede rekening toevoegen';

  @override
  String get settingsAddSecondAccountSubtitle =>
      'Wissel tussen beide als je een code maakt';

  @override
  String get bankAccountRemove => 'Rekening verwijderen';

  @override
  String get bankAccountRemoveConfirm =>
      'De bankgegevens worden van dit apparaat verwijderd. Eerder gemaakte codes blijven in je geschiedenis.';

  @override
  String get paymentSheetInstantHint =>
      'Tip: voor geld binnen enkele seconden kan de betaler in de bankapp kiezen voor een directe overboeking. De QR-code kan dit niet vooraf instellen.';
}
