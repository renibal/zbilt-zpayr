// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'zpayr';

  @override
  String get zpayrPro => 'zpayr Pro';

  @override
  String get freePlan => 'Darmowy plan';

  @override
  String get unlimitedGenerations => 'Nieograniczone generowanie';

  @override
  String get save => 'Zapisz';

  @override
  String get close => 'Zamknij';

  @override
  String get back => 'Wstecz';

  @override
  String get next => 'Dalej';

  @override
  String get skip => 'Pomiń';

  @override
  String get getStarted => 'Rozpocznij';

  @override
  String get newCode => 'Nowy';

  @override
  String get navOverview => 'Przegląd';

  @override
  String get navCustomers => 'Klienci';

  @override
  String get navMore => 'Więcej';

  @override
  String get onboardingPage1Title => 'Otrzymuj płatności bez\nopłat kartowych';

  @override
  String get onboardingPage1Subtitle =>
      'zpayr zamienia Twój IBAN w kod QR do przelewu SEPA i niczego nie potrąca. Bank może pobierać opłaty za wpływy, zwłaszcza na kontach firmowych.';

  @override
  String get onboardingPage1Trust => 'Przelew bankowy SEPA';

  @override
  String get onboardingPage2Title => 'Skonfiguruj swoje konto\nraz';

  @override
  String get onboardingPage2Subtitle =>
      'Dodaj dane bankowe w Ustawieniach. Pozostają stałe — nic na ekranie głównym nie może ich zmienić.';

  @override
  String get onboardingPage2Trust => 'Bezpiecznie zapisane na Twoim urządzeniu';

  @override
  String get onboardingPage3Title => 'Wygeneruj kod\nw kilka sekund';

  @override
  String get onboardingPage3Subtitle =>
      'Wprowadź kwotę i tytuł, a od razu otrzymasz kod QR dla aplikacji bankowych, które potrafią skanować kody płatności SEPA.';

  @override
  String get onboardingPage3Trust => 'Dla aplikacji bankowych ze skanerem QR';

  @override
  String get onboardingPage4Title => 'Twoje konto,\nTwoja kontrola';

  @override
  String get onboardingPage4Subtitle =>
      'Bez konta zpayr, bez pośredników — pieniądze trafiają zawsze bezpośrednio na konto, które sam ustawisz.';

  @override
  String get onboardingPage4Trust => 'Konto zpayr niepotrzebne';

  @override
  String get homeAppBarTitle => 'zpayr';

  @override
  String get homeSetupTitle => 'Skonfiguruj swoje konto bankowe';

  @override
  String get homeSetupSubtitle =>
      'Dodaj swój IBAN raz — pozostaje stały i jest używany dla każdego generowanego kodu.';

  @override
  String get homeReceivingAccount => 'Konto odbiorcy';

  @override
  String get homeNoBankAccountSetup => 'Brak skonfigurowanego konta bankowego';

  @override
  String get homeNewPaymentCode => 'Nowy kod płatności';

  @override
  String get homeUnlimitedGenerationsPro => 'Nieograniczone generowanie · Pro';

  @override
  String homeFreeCodesLeftToday(Object remaining, Object limit) {
    return '$remaining z $limit darmowych kodów na dziś';
  }

  @override
  String get homeLastCodeTitle => 'Ostatnio wygenerowany';

  @override
  String get homeRecentActivityTitle => 'Ostatnia aktywność';

  @override
  String get homeRecentActivityFallbackLabel => 'Kod płatności';

  @override
  String get paymentSheetTitle => 'Nowy kod płatności';

  @override
  String get paymentSheetAmountLabel => 'Kwota';

  @override
  String get paymentSheetAmountHint => '0,00';

  @override
  String get paymentSheetAmountRequired => 'Wprowadź kwotę';

  @override
  String get paymentSheetAmountInvalid =>
      'Wprowadź kwotę bez separatora tysięcy, np. 1234,56';

  @override
  String get paymentSheetAmountTooLarge => 'Kwota jest za duża';

  @override
  String get paymentSheetReferenceLabel => 'Tytuł (opcjonalnie)';

  @override
  String get paymentSheetReferenceHint => 'np. Faktura nr 1042';

  @override
  String get paymentSheetGenerateQrCode => 'Generuj kod QR';

  @override
  String get paymentSheetAddBankAccountFirst =>
      'Najpierw dodaj konto bankowe w Ustawieniach.';

  @override
  String get paymentSheetPreparingCode => 'Przygotowywanie kodu przelewu SEPA…';

  @override
  String get paymentSheetScanToPay => 'Zeskanuj, aby zapłacić';

  @override
  String get paymentSheetToLabel => 'Do';

  @override
  String get paymentSheetAmountSummaryLabel => 'Kwota';

  @override
  String get paymentSheetReferenceSummaryLabel => 'Tytuł';

  @override
  String get paymentSheetBankFeeDisclaimer =>
      'Twój bank może naliczyć własną opłatę za przelew. zpayr nie przetwarza ani nie gwarantuje tej płatności — wypełnia tylko standardowy przelew SEPA.';

  @override
  String get paymentSheetDailyLimitTitle =>
      'Dzienny limit darmowych kodów osiągnięty';

  @override
  String get paymentSheetDailyLimitBody =>
      'Wykorzystałeś dziś darmowe kody. Przejdź na zpayr Pro, aby generować bez ograniczeń, lub wróć jutro.';

  @override
  String get paymentSheetSeePro => 'Zobacz zpayr Pro';

  @override
  String paymentSheetRecipientChip(Object name, Object iban) {
    return 'Do $name · $iban';
  }

  @override
  String get paymentSheetNoBankAccountChip =>
      'Brak skonfigurowanego konta bankowego';

  @override
  String get paymentSheetReadyBadge => 'Gotowe do zeskanowania';

  @override
  String get paymentSheetReadyBadgeSubtitle =>
      'Klient może teraz zeskanować kod.';

  @override
  String get paymentSheetScanInstruction => 'Zeskanuj aplikacją bankową';

  @override
  String get paymentSheetDetailsToggle => 'Szczegóły płatności';

  @override
  String get paymentSheetGeneratedAtLabel => 'Utworzono';

  @override
  String get paymentSheetReferenceIdLabel => 'ID referencyjne';

  @override
  String get bankAccountTitle => 'Konto bankowe';

  @override
  String get bankAccountFixedValuesHint =>
      'To są wartości stałe — ustaw je tutaj raz. Ekran główny pozwala zmieniać tylko kwotę i tytuł dla każdego kodu.';

  @override
  String get bankAccountHolderNameLabel => 'Nazwa właściciela konta';

  @override
  String get bankAccountHolderNameHint => 'np. Jordan Rivera';

  @override
  String get bankAccountHolderNameRequired =>
      'Wprowadź nazwę właściciela konta';

  @override
  String get bankAccountHolderNameHelper =>
      'Dokładnie tak, jak w Twoim banku. Bank płatnika porównuje nazwę i IBAN i ostrzega, jeśli się nie zgadzają.';

  @override
  String get bankAccountIbanLabel => 'IBAN';

  @override
  String get bankAccountIbanHint => 'DE89 3704 0044 0532 0130 00';

  @override
  String get bankAccountIbanRequired => 'Wprowadź swój IBAN';

  @override
  String get bankAccountIbanInvalid =>
      'To nie jest prawidłowy IBAN z kraju SEPA';

  @override
  String get bankAccountBicLabel => 'BIC / SWIFT (opcjonalnie)';

  @override
  String get bankAccountBicHint => 'np. COBADEFFXXX';

  @override
  String get bankAccountNicknameLabel =>
      'Nazwa wyświetlana (opcjonalnie, widoczna tylko w aplikacji)';

  @override
  String get bankAccountNicknameHint => 'np. Faktury freelance';

  @override
  String get bankAccountReferencePrefixLabel => 'Skrót tytułu (opcjonalnie)';

  @override
  String get bankAccountReferencePrefixHint => 'np. FV-';

  @override
  String get bankAccountReferencePrefixHelper =>
      'Wstępnie wypełniany na początku pola Tytuł przy każdym generowaniu kodu — przydatne jako powtarzający się prefiks numeru faktury. Wciąż możesz go edytować lub wyczyścić dla danego kodu.';

  @override
  String get bankAccountSaveAccount => 'Zapisz konto';

  @override
  String get bankAccountSaving => 'Zapisywanie…';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get settingsBankAccountSection => 'Konto bankowe';

  @override
  String get settingsAppearanceSection => 'Wygląd';

  @override
  String get settingsSubscriptionSection => 'Subskrypcja i użycie';

  @override
  String get settingsLegalSection => 'Prawne';

  @override
  String get settingsLanguageSection => 'Język';

  @override
  String get settingsFreePlanSubtitle =>
      '3 darmowe kody dziennie · do użytku prywatnego/osobistego';

  @override
  String get settingsNotSetupYet => 'Jeszcze nie skonfigurowane';

  @override
  String get settingsAddIbanToStart =>
      'Dodaj swój IBAN, aby zacząć generować kody';

  @override
  String get settingsSystemTheme => 'Systemowy';

  @override
  String get settingsLightTheme => 'Jasny';

  @override
  String get settingsDarkTheme => 'Ciemny';

  @override
  String get settingsRestorePurchases => 'Przywróć zakupy';

  @override
  String get settingsProRestored => 'zpayr Pro przywrócony.';

  @override
  String get settingsNoSubscriptionFound =>
      'Nie znaleziono aktywnej subskrypcji.';

  @override
  String get settingsLegalFeesHints => 'Informacje prawne i opłaty';

  @override
  String get settingsLegalFeesHintsSubtitle =>
      'Opłaty bankowe, odpowiedzialność, co zpayr robi, a czego nie';

  @override
  String get settingsTermsOfUse => 'Warunki użytkowania';

  @override
  String get settingsTermsOfUseSubtitle => 'Licencja i dopuszczalne użycie';

  @override
  String get settingsPrivacyPolicy => 'Polityka prywatności';

  @override
  String get settingsPrivacyPolicySubtitle => 'Jak obsługiwane są Twoje dane';

  @override
  String get settingsImprint => 'Informacje prawne';

  @override
  String get settingsImprintSubtitle => 'Informacje prawne i kontakt';

  @override
  String get settingsReplayOnboarding => 'Powtórz wprowadzenie';

  @override
  String get settingsReplayOnboardingSubtitle =>
      'Pokaż ponownie powitalny przewodnik';

  @override
  String settingsCouldNotOpenUrl(Object url) {
    return 'Nie można otworzyć $url';
  }

  @override
  String get settingsAppVersionFallback => 'zpayr · by zbilt';

  @override
  String settingsAppVersion(Object version, Object buildNumber) {
    return 'zpayr · v$version (build $buildNumber) · by zbilt';
  }

  @override
  String get settingsDebugUnlockPro => 'Debugowanie: odblokuj Pro';

  @override
  String get settingsDebugUnlockProSubtitle =>
      'Tylko do testów — brak efektu w buildach produkcyjnych.';

  @override
  String get paywallTitle => 'zpayr Pro';

  @override
  String get paywallUnlimitedTitle => 'Nieograniczone kody płatności';

  @override
  String get paywallOnProTitle => 'Masz aktywny zpayr Pro';

  @override
  String get paywallOnProBody =>
      'Dziękujemy za wsparcie zpayr. Generuj tyle kodów, ile potrzebujesz.';

  @override
  String get paywallFreePlanBody =>
      'Darmowy plan obejmuje 3 kody dziennie — wystarczająco dla okazjonalnego użytku. Pro całkowicie usuwa ten limit.';

  @override
  String get paywallBenefitUnlimited => 'Nieograniczone kody QR, codziennie';

  @override
  String get paywallBenefitNoWaiting =>
      'Bez czekania na jutrzejszy darmowy limit';

  @override
  String get paywallBenefitSupport => 'Priorytetowe wsparcie w sprawach konta';

  @override
  String get paywallPricingNotConfigured =>
      'Ceny nie są jeszcze skonfigurowane. Gdy produkty zostaną ustawione w panelu Adapty, pojawią się tutaj wraz z ceną pokazywaną przez App Store lub Play Store przy realizacji zakupu.';

  @override
  String get paywallRestorePurchases => 'Przywróć zakupy';

  @override
  String get paywallSubscriptionExplanation =>
      'zpayr Pro to subskrypcja ryczałtowa za nieograniczone generowanie. Nie jest to rozliczanie według użycia — zobacz Ustawienia → Informacje prawne i opłaty, aby uzyskać szczegóły.';

  @override
  String get paywallPurchaseDidNotComplete => 'Zakup nie został ukończony.';

  @override
  String get legalTitle => 'Informacje prawne i opłaty';

  @override
  String get legalNotice =>
      'Ta strona ma charakter ogólnych wskazówek, nie jest poradą prawną. Skonsultuj się z prawnikiem, zanim podejmiesz decyzje biznesowe na jej podstawie, i sprawdź ją zgodnie z prawem obowiązującym w Twojej lokalizacji oraz lokalizacji płatników.';

  @override
  String get legalNotProcessorTitle => 'zpayr nie przetwarza Twojej płatności';

  @override
  String get legalNotProcessorBody =>
      'zpayr formatuje tylko standardowy kod QR przelewu kredytowego SEPA (EPC069-12, ten sam format co \"GiroCode\" i podobne kody QR przelewów bankowych). Zeskanowanie go wstępnie wypełnia aplikację bankową płatnika Twoim IBAN-em, kwotą i tytułem — bank płatnika wykonuje następnie zwykły przelew bankowy. zpayr nigdy nie przechowuje, nie przekazuje ani nie ma dostępu do pieniędzy w żadnym momencie i nie jest instytucją płatniczą, instytucją pieniądza elektronicznego ani dostawcą usług płatniczych.';

  @override
  String get legalBankFeesTitle => 'Twój bank nadal może pobierać opłaty';

  @override
  String get legalBankFeesBody =>
      'W przeciwieństwie do sieci kart lub dostawców płatności (Stripe, PayPal, SumUp...) zpayr nigdy nie pobiera procentu od płatności. Jednak bank nadawcy i/lub odbiorcy może naliczyć własne opłaty za przelew, opłaty za wymianę walut lub minimalne czasy przetwarzania — zwłaszcza w przypadku przelewów transgranicznych lub spoza SEPA. Sprawdź cennik swojego banku; zpayr nie ma wglądu ani kontroli nad tymi opłatami. Przychodzące przelewy SEPA są na kontach osobistych zwykle bezpłatne. Na kontach firmowych często obowiązuje opłata za każdą operację, także za wpływy. Wiele banków nie zezwala na używanie konta osobistego do celów firmowych. Sprawdź cennik i regulamin swojego banku.';

  @override
  String get legalUserResponsibilityTitle =>
      'Jesteś odpowiedzialny za to, co wprowadzasz';

  @override
  String get legalUserResponsibilityBody =>
      'Sprawdź IBAN, kwotę i tytuł przed udostępnieniem kodu. Przelewy bankowe zainicjowane w ten sposób podlegają standardowym zasadom SEPA: zazwyczaj nie są natychmiast odwracalne, a czas dostarczenia/gwarancje określają banki biorące udział w transakcji, a nie zpayr.';

  @override
  String get legalCurrencyTitle => 'Obsługiwane waluty';

  @override
  String get legalCurrencyBody =>
      'zpayr tworzy kody tylko w EUR, ponieważ standard kodów QR do płatności nie obsługuje innych walut. Nie każda aplikacja bankowa odczytuje te kody; zależy to od kraju i banku.';

  @override
  String get legalDataStorageTitle => 'Gdzie przechowywane są Twoje dane';

  @override
  String get legalDataStorageBody =>
      'Twoje dane bankowe są przechowywane tylko na tym urządzeniu, w bezpiecznym magazynie systemu operacyjnego (Keychain / Keystore). Wygenerowane kody są zapisywane na tym urządzeniu w Twojej historii przez około 90 dni. zpayr nie używa do tego serwerów i nie otrzymuje tych danych. W systemie iOS mogą one znaleźć się w Twojej własnej kopii zapasowej urządzenia.';

  @override
  String get legalFreePlanTitle => 'Cena';

  @override
  String get legalFreePlanBody =>
      'zpayr jest obecnie bezpłatny, do użytku prywatnego i firmowego, bez limitu liczby kodów. Jeśli później pojawią się płatne funkcje, poinformujemy o tym wcześniej i nic nie zostanie naliczone bez Twojej zgody.';

  @override
  String get transactionsEmptyTitle => 'Brak kodów';

  @override
  String get transactionsEmptySubtitle =>
      'Wygenerowane kody płatności pojawią się tutaj.';

  @override
  String get customersComingSoonTitle => 'Zarządzanie klientami wkrótce';

  @override
  String get customersComingSoonSubtitle =>
      'zpayr nie przechowuje jeszcze profili klientów — każdy kod płatności jest generowany na miejscu, bez konieczności posiadania konta przez którąkolwiek ze stron.';

  @override
  String get paymentSheetExampleHolderName =>
      'Przykładowe konto (dane testowe)';

  @override
  String get paymentSheetUsingExampleAccountHint =>
      'Nie skonfigurowano jeszcze konta bankowego — ten kod użyje przykładowego konta, nie do prawdziwych płatności.';

  @override
  String get paymentSheetExampleWarningTitle =>
      'Dane przykładowe — to nie jest prawdziwe konto';

  @override
  String get paymentSheetExampleWarningBody =>
      'Ten kod używa przykładowego konta i nie zadziała w przypadku prawdziwych płatności. Skonfiguruj prawdziwe konto bankowe w Ustawieniach, zanim udostępnisz kod.';

  @override
  String get accountSwitch => 'Zmień';

  @override
  String get accountUseForNewCodes => 'Używaj do nowych kodów';

  @override
  String get settingsAddSecondAccount => 'Dodaj drugie konto';

  @override
  String get settingsAddSecondAccountSubtitle =>
      'Przełączaj się między nimi podczas tworzenia kodu';

  @override
  String get bankAccountRemove => 'Usuń konto';

  @override
  String get bankAccountRemoveConfirm =>
      'Dane bankowe zostaną usunięte z tego urządzenia. Utworzone kody pozostaną w historii.';

  @override
  String get paymentSheetInstantHint =>
      'Wskazówka: aby pieniądze dotarły w kilka sekund, płatnik może wybrać „przelew natychmiastowy” w swojej aplikacji bankowej. Kod QR nie może tego ustawić.';
}
