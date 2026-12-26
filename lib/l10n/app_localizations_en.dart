// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'zpayr';

  @override
  String get zpayrPro => 'zpayr Pro';

  @override
  String get freePlan => 'Free plan';

  @override
  String get unlimitedGenerations => 'Unlimited generations';

  @override
  String get save => 'Save';

  @override
  String get close => 'Close';

  @override
  String get back => 'Back';

  @override
  String get next => 'Next';

  @override
  String get skip => 'Skip';

  @override
  String get getStarted => 'Get started';

  @override
  String get newCode => 'New';

  @override
  String get navOverview => 'Overview';

  @override
  String get navCustomers => 'Customers';

  @override
  String get navMore => 'More';

  @override
  String get onboardingPage1Title => 'Get paid without\ncard fees';

  @override
  String get onboardingPage1Subtitle =>
      'zpayr turns your IBAN into a QR code for a SEPA transfer and takes no cut. Your bank may charge for incoming transfers, especially on business accounts.';

  @override
  String get onboardingPage1Trust => 'SEPA bank transfer';

  @override
  String get onboardingPage2Title => 'Set your account\nonce';

  @override
  String get onboardingPage2Subtitle =>
      'Add your bank details in Settings. They stay fixed — nothing on the main screen can change them.';

  @override
  String get onboardingPage2Trust => 'Stored securely on your device';

  @override
  String get onboardingPage3Title => 'Generate a code\nin seconds';

  @override
  String get onboardingPage3Subtitle =>
      'Enter an amount and reference, and get an instant QR code for banking apps that can scan SEPA payment codes.';

  @override
  String get onboardingPage3Trust => 'For banking apps with QR scan';

  @override
  String get onboardingPage4Title => 'Your account,\nyour control';

  @override
  String get onboardingPage4Subtitle =>
      'No zpayr account, no middleman — the money always goes straight to the account you set up yourself.';

  @override
  String get onboardingPage4Trust => 'No zpayr account needed';

  @override
  String get homeAppBarTitle => 'zpayr';

  @override
  String get homeSetupTitle => 'Set up your bank account';

  @override
  String get homeSetupSubtitle =>
      'Add your IBAN once — it stays fixed and is used for every code you generate.';

  @override
  String get homeReceivingAccount => 'Receiving account';

  @override
  String get homeNoBankAccountSetup => 'No bank account set up';

  @override
  String get homeNewPaymentCode => 'New payment code';

  @override
  String get homeUnlimitedGenerationsPro => 'Unlimited generations · Pro';

  @override
  String homeFreeCodesLeftToday(Object remaining, Object limit) {
    return '$remaining of $limit free codes left today';
  }

  @override
  String get homeLastCodeTitle => 'Last generated';

  @override
  String get homeRecentActivityTitle => 'Recent activity';

  @override
  String get homeRecentActivityFallbackLabel => 'Payment code';

  @override
  String get paymentSheetTitle => 'New payment code';

  @override
  String get paymentSheetAmountLabel => 'Amount';

  @override
  String get paymentSheetAmountHint => '0.00';

  @override
  String get paymentSheetAmountRequired => 'Enter an amount';

  @override
  String get paymentSheetAmountInvalid =>
      'Enter the amount without a thousands separator, e.g. 1234.56';

  @override
  String get paymentSheetAmountTooLarge => 'Amount is too large';

  @override
  String get paymentSheetReferenceLabel => 'Reference (optional)';

  @override
  String get paymentSheetReferenceHint => 'e.g. Invoice #1042';

  @override
  String get paymentSheetGenerateQrCode => 'Generate QR code';

  @override
  String get paymentSheetAddBankAccountFirst =>
      'Add your bank account in Settings first.';

  @override
  String get paymentSheetPreparingCode => 'Preparing your SEPA transfer code…';

  @override
  String get paymentSheetScanToPay => 'Scan to pay';

  @override
  String get paymentSheetToLabel => 'To';

  @override
  String get paymentSheetAmountSummaryLabel => 'Amount';

  @override
  String get paymentSheetReferenceSummaryLabel => 'Reference';

  @override
  String get paymentSheetBankFeeDisclaimer =>
      'Your bank may charge its own transfer fee. zpayr doesn\'t process or guarantee this payment — it only pre-fills a standard SEPA transfer.';

  @override
  String get paymentSheetDailyLimitTitle => 'Daily free limit reached';

  @override
  String get paymentSheetDailyLimitBody =>
      'You\'ve used today\'s free codes. Upgrade to zpayr Pro for unlimited generations, or come back tomorrow.';

  @override
  String get paymentSheetSeePro => 'See zpayr Pro';

  @override
  String paymentSheetRecipientChip(Object name, Object iban) {
    return 'To $name · $iban';
  }

  @override
  String get paymentSheetNoBankAccountChip => 'No bank account set up';

  @override
  String get paymentSheetReadyBadge => 'Ready to scan';

  @override
  String get paymentSheetReadyBadgeSubtitle =>
      'Your customer can scan this now.';

  @override
  String get paymentSheetScanInstruction => 'Scan with a banking app';

  @override
  String get paymentSheetDetailsToggle => 'Payment details';

  @override
  String get paymentSheetGeneratedAtLabel => 'Created';

  @override
  String get paymentSheetReferenceIdLabel => 'Reference ID';

  @override
  String get bankAccountTitle => 'Bank account';

  @override
  String get bankAccountFixedValuesHint =>
      'These are fixed values — set them once here. The main screen only lets you change amount and reference per code.';

  @override
  String get bankAccountHolderNameLabel => 'Account holder name';

  @override
  String get bankAccountHolderNameHint => 'e.g. Jordan Rivera';

  @override
  String get bankAccountHolderNameRequired => 'Enter the account holder name';

  @override
  String get bankAccountHolderNameHelper =>
      'Exactly as registered with your bank. The payer\'s bank compares name and IBAN and shows a warning if they don\'t match.';

  @override
  String get bankAccountIbanLabel => 'IBAN';

  @override
  String get bankAccountIbanHint => 'DE89 3704 0044 0532 0130 00';

  @override
  String get bankAccountIbanRequired => 'Enter your IBAN';

  @override
  String get bankAccountIbanInvalid =>
      'This is not a valid IBAN from a SEPA country';

  @override
  String get bankAccountBicLabel => 'BIC / SWIFT (optional)';

  @override
  String get bankAccountBicHint => 'e.g. COBADEFFXXX';

  @override
  String get bankAccountNicknameLabel =>
      'Nickname (optional, shown only in the app)';

  @override
  String get bankAccountNicknameHint => 'e.g. Freelance invoices';

  @override
  String get bankAccountReferencePrefixLabel =>
      'Reference abbreviation (optional)';

  @override
  String get bankAccountReferencePrefixHint => 'e.g. INV-';

  @override
  String get bankAccountReferencePrefixHelper =>
      'Pre-filled at the start of the reference field every time you generate a new code — handy for a recurring invoice-number prefix. You can still edit or clear it per code.';

  @override
  String get bankAccountSaveAccount => 'Save account';

  @override
  String get bankAccountSaving => 'Saving…';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsBankAccountSection => 'Bank account';

  @override
  String get settingsAppearanceSection => 'Appearance';

  @override
  String get settingsSubscriptionSection => 'Subscription & usage';

  @override
  String get settingsLegalSection => 'Legal';

  @override
  String get settingsLanguageSection => 'Language';

  @override
  String get settingsFreePlanSubtitle =>
      '3 free codes per day · for private/personal use';

  @override
  String get settingsNotSetupYet => 'Not set up yet';

  @override
  String get settingsAddIbanToStart =>
      'Add your IBAN to start generating codes';

  @override
  String get settingsSystemTheme => 'System';

  @override
  String get settingsLightTheme => 'Light';

  @override
  String get settingsDarkTheme => 'Dark';

  @override
  String get settingsRestorePurchases => 'Restore purchases';

  @override
  String get settingsProRestored => 'zpayr Pro restored.';

  @override
  String get settingsNoSubscriptionFound => 'No active subscription found.';

  @override
  String get settingsLegalFeesHints => 'Legal & fees hints';

  @override
  String get settingsLegalFeesHintsSubtitle =>
      'Bank fees, liability, what zpayr does and doesn\'t do';

  @override
  String get settingsTermsOfUse => 'Terms of use';

  @override
  String get settingsTermsOfUseSubtitle => 'License terms & acceptable use';

  @override
  String get settingsPrivacyPolicy => 'Privacy Policy';

  @override
  String get settingsPrivacyPolicySubtitle => 'How your data is handled';

  @override
  String get settingsImprint => 'Imprint';

  @override
  String get settingsImprintSubtitle => 'Legal information & contact';

  @override
  String get settingsReplayOnboarding => 'Replay onboarding';

  @override
  String get settingsReplayOnboardingSubtitle => 'Show the welcome tour again';

  @override
  String settingsCouldNotOpenUrl(Object url) {
    return 'Could not open $url';
  }

  @override
  String get settingsAppVersionFallback => 'zpayr · by zbilt';

  @override
  String settingsAppVersion(Object version, Object buildNumber) {
    return 'zpayr · v$version (build $buildNumber) · by zbilt';
  }

  @override
  String get settingsDebugUnlockPro => 'Debug: unlock Pro';

  @override
  String get settingsDebugUnlockProSubtitle =>
      'Testing only — no effect in release builds.';

  @override
  String get paywallTitle => 'zpayr Pro';

  @override
  String get paywallUnlimitedTitle => 'Unlimited payment codes';

  @override
  String get paywallOnProTitle => 'You\'re on zpayr Pro';

  @override
  String get paywallOnProBody =>
      'Thanks for supporting zpayr. Generate as many codes as you need.';

  @override
  String get paywallFreePlanBody =>
      'The free plan includes 3 codes a day — enough for occasional use. Pro removes that limit entirely.';

  @override
  String get paywallBenefitUnlimited => 'Unlimited QR codes, every day';

  @override
  String get paywallBenefitNoWaiting => 'No waiting for tomorrow\'s free quota';

  @override
  String get paywallBenefitSupport => 'Priority support for account issues';

  @override
  String get paywallPricingNotConfigured =>
      'Pricing isn\'t configured yet. Once products are set up in the Adapty dashboard, they\'ll appear here with the price shown by the App Store or Play Store at checkout.';

  @override
  String get paywallRestorePurchases => 'Restore purchases';

  @override
  String get paywallSubscriptionExplanation =>
      'zpayr Pro is a flat-rate subscription for unlimited generations. It is not usage-metered billing — see Settings → Legal & fees for details.';

  @override
  String get paywallPurchaseDidNotComplete => 'Purchase did not complete.';

  @override
  String get legalTitle => 'Legal & fees';

  @override
  String get legalNotice =>
      'This page is general guidance, not legal advice. Consult a lawyer before relying on it for your own business, and review it against the laws that apply where you and your payers are located.';

  @override
  String get legalNotProcessorTitle => 'zpayr does not process your payment';

  @override
  String get legalNotProcessorBody =>
      'zpayr only formats a standard SEPA credit transfer QR code (EPC069-12, the same format used by \"GiroCode\" and similar bank-transfer QR codes). Scanning it pre-fills the payer\'s own banking app with your IBAN, the amount and the reference — the payer\'s bank then executes an ordinary bank transfer. zpayr never holds, forwards or has access to the money at any point, and is not a payment institution, e-money institution or payment service provider.';

  @override
  String get legalBankFeesTitle => 'Your bank may still charge fees';

  @override
  String get legalBankFeesBody =>
      'Unlike card-network or checkout providers (Stripe, PayPal, SumUp, ...), zpayr itself never takes a percentage of the payment. However, the sending and/or receiving bank may apply their own transfer fees, foreign exchange charges or minimum processing times — especially for cross-border or non-SEPA transfers. Check your bank\'s fee schedule; zpayr has no visibility into and no control over those charges. Incoming SEPA transfers are usually free on personal accounts. Business accounts often charge a fee per booking, also for incoming payments. Many banks do not allow business use of a personal account. Check your bank\'s price list and terms.';

  @override
  String get legalUserResponsibilityTitle =>
      'You are responsible for what you enter';

  @override
  String get legalUserResponsibilityBody =>
      'Double-check the IBAN, amount and reference before sharing a code. Bank transfers initiated this way follow standard SEPA rules: they are generally not instantly reversible, and delivery times/guarantees are set by the banks involved, not by zpayr.';

  @override
  String get legalCurrencyTitle => 'Currency support';

  @override
  String get legalCurrencyBody =>
      'zpayr creates codes in EUR only, because the scan-to-pay QR standard does not support any other currency. Not every banking app can read these codes, and support differs by country and bank.';

  @override
  String get legalDataStorageTitle => 'Where your data is stored';

  @override
  String get legalDataStorageBody =>
      'Your bank account details are stored only on this device, in the operating system\'s secure credential store (Keychain / Keystore). Generated codes are logged on this device for your history, for about 90 days. zpayr runs no servers for this and does not receive the data. On iOS, your own device backup may include it.';

  @override
  String get legalFreePlanTitle => 'Price';

  @override
  String get legalFreePlanBody =>
      'zpayr is currently free, for private and business use, with no limit on the number of codes. If paid features are introduced later, you will be told beforehand and nothing is charged without your consent.';

  @override
  String get transactionsEmptyTitle => 'No codes yet';

  @override
  String get transactionsEmptySubtitle =>
      'Payment codes you generate will show up here.';

  @override
  String get customersComingSoonTitle => 'Customer management is coming soon';

  @override
  String get customersComingSoonSubtitle =>
      'zpayr doesn\'t track customer profiles yet — each payment code is generated on the spot, with no account needed on either side.';

  @override
  String get paymentSheetExampleHolderName => 'Example account (test data)';

  @override
  String get paymentSheetUsingExampleAccountHint =>
      'No bank account yet — this code will use an example account, not for real payments.';

  @override
  String get paymentSheetExampleWarningTitle =>
      'Example data — not a real account';

  @override
  String get paymentSheetExampleWarningBody =>
      'This code uses a placeholder account and won\'t work for real payments. Set up your real bank account in Settings before sharing a code.';

  @override
  String get accountSwitch => 'Switch';

  @override
  String get accountUseForNewCodes => 'Use for new codes';

  @override
  String get settingsAddSecondAccount => 'Add a second account';

  @override
  String get settingsAddSecondAccountSubtitle =>
      'Switch between them when you create a code';

  @override
  String get bankAccountRemove => 'Remove account';

  @override
  String get bankAccountRemoveConfirm =>
      'The bank details will be deleted from this device. Codes already created stay in your history.';

  @override
  String get paymentSheetInstantHint =>
      'Tip: for money within seconds, the payer can choose “instant transfer” in their banking app. The QR code cannot preset this.';
}
