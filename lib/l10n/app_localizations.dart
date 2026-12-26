import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'zpayr'**
  String get appTitle;

  /// No description provided for @zpayrPro.
  ///
  /// In en, this message translates to:
  /// **'zpayr Pro'**
  String get zpayrPro;

  /// No description provided for @freePlan.
  ///
  /// In en, this message translates to:
  /// **'Free plan'**
  String get freePlan;

  /// No description provided for @unlimitedGenerations.
  ///
  /// In en, this message translates to:
  /// **'Unlimited generations'**
  String get unlimitedGenerations;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @newCode.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newCode;

  /// No description provided for @navOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get navOverview;

  /// No description provided for @navCustomers.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get navCustomers;

  /// No description provided for @navMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// No description provided for @onboardingPage1Title.
  ///
  /// In en, this message translates to:
  /// **'Get paid without\ncard fees'**
  String get onboardingPage1Title;

  /// No description provided for @onboardingPage1Subtitle.
  ///
  /// In en, this message translates to:
  /// **'zpayr turns your IBAN into a QR code for a SEPA transfer and takes no cut. Your bank may charge for incoming transfers, especially on business accounts.'**
  String get onboardingPage1Subtitle;

  /// No description provided for @onboardingPage1Trust.
  ///
  /// In en, this message translates to:
  /// **'SEPA bank transfer'**
  String get onboardingPage1Trust;

  /// No description provided for @onboardingPage2Title.
  ///
  /// In en, this message translates to:
  /// **'Set your account\nonce'**
  String get onboardingPage2Title;

  /// No description provided for @onboardingPage2Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Add your bank details in Settings. They stay fixed — nothing on the main screen can change them.'**
  String get onboardingPage2Subtitle;

  /// No description provided for @onboardingPage2Trust.
  ///
  /// In en, this message translates to:
  /// **'Stored securely on your device'**
  String get onboardingPage2Trust;

  /// No description provided for @onboardingPage3Title.
  ///
  /// In en, this message translates to:
  /// **'Generate a code\nin seconds'**
  String get onboardingPage3Title;

  /// No description provided for @onboardingPage3Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount and reference, and get an instant QR code for banking apps that can scan SEPA payment codes.'**
  String get onboardingPage3Subtitle;

  /// No description provided for @onboardingPage3Trust.
  ///
  /// In en, this message translates to:
  /// **'For banking apps with QR scan'**
  String get onboardingPage3Trust;

  /// No description provided for @onboardingPage4Title.
  ///
  /// In en, this message translates to:
  /// **'Your account,\nyour control'**
  String get onboardingPage4Title;

  /// No description provided for @onboardingPage4Subtitle.
  ///
  /// In en, this message translates to:
  /// **'No zpayr account, no middleman — the money always goes straight to the account you set up yourself.'**
  String get onboardingPage4Subtitle;

  /// No description provided for @onboardingPage4Trust.
  ///
  /// In en, this message translates to:
  /// **'No zpayr account needed'**
  String get onboardingPage4Trust;

  /// No description provided for @homeAppBarTitle.
  ///
  /// In en, this message translates to:
  /// **'zpayr'**
  String get homeAppBarTitle;

  /// No description provided for @homeSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Set up your bank account'**
  String get homeSetupTitle;

  /// No description provided for @homeSetupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add your IBAN once — it stays fixed and is used for every code you generate.'**
  String get homeSetupSubtitle;

  /// No description provided for @homeReceivingAccount.
  ///
  /// In en, this message translates to:
  /// **'Receiving account'**
  String get homeReceivingAccount;

  /// No description provided for @homeNoBankAccountSetup.
  ///
  /// In en, this message translates to:
  /// **'No bank account set up'**
  String get homeNoBankAccountSetup;

  /// No description provided for @homeNewPaymentCode.
  ///
  /// In en, this message translates to:
  /// **'New payment code'**
  String get homeNewPaymentCode;

  /// No description provided for @homeUnlimitedGenerationsPro.
  ///
  /// In en, this message translates to:
  /// **'Unlimited generations · Pro'**
  String get homeUnlimitedGenerationsPro;

  /// No description provided for @homeFreeCodesLeftToday.
  ///
  /// In en, this message translates to:
  /// **'{remaining} of {limit} free codes left today'**
  String homeFreeCodesLeftToday(Object remaining, Object limit);

  /// No description provided for @homeLastCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Last generated'**
  String get homeLastCodeTitle;

  /// No description provided for @homeRecentActivityTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent activity'**
  String get homeRecentActivityTitle;

  /// No description provided for @homeRecentActivityFallbackLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment code'**
  String get homeRecentActivityFallbackLabel;

  /// No description provided for @paymentSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'New payment code'**
  String get paymentSheetTitle;

  /// No description provided for @paymentSheetAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get paymentSheetAmountLabel;

  /// No description provided for @paymentSheetAmountHint.
  ///
  /// In en, this message translates to:
  /// **'0.00'**
  String get paymentSheetAmountHint;

  /// No description provided for @paymentSheetAmountRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount'**
  String get paymentSheetAmountRequired;

  /// No description provided for @paymentSheetAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter the amount without a thousands separator, e.g. 1234.56'**
  String get paymentSheetAmountInvalid;

  /// No description provided for @paymentSheetAmountTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Amount is too large'**
  String get paymentSheetAmountTooLarge;

  /// No description provided for @paymentSheetReferenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Reference (optional)'**
  String get paymentSheetReferenceLabel;

  /// No description provided for @paymentSheetReferenceHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Invoice #1042'**
  String get paymentSheetReferenceHint;

  /// No description provided for @paymentSheetGenerateQrCode.
  ///
  /// In en, this message translates to:
  /// **'Generate QR code'**
  String get paymentSheetGenerateQrCode;

  /// No description provided for @paymentSheetAddBankAccountFirst.
  ///
  /// In en, this message translates to:
  /// **'Add your bank account in Settings first.'**
  String get paymentSheetAddBankAccountFirst;

  /// No description provided for @paymentSheetPreparingCode.
  ///
  /// In en, this message translates to:
  /// **'Preparing your SEPA transfer code…'**
  String get paymentSheetPreparingCode;

  /// No description provided for @paymentSheetScanToPay.
  ///
  /// In en, this message translates to:
  /// **'Scan to pay'**
  String get paymentSheetScanToPay;

  /// No description provided for @paymentSheetToLabel.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get paymentSheetToLabel;

  /// No description provided for @paymentSheetAmountSummaryLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get paymentSheetAmountSummaryLabel;

  /// No description provided for @paymentSheetReferenceSummaryLabel.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get paymentSheetReferenceSummaryLabel;

  /// No description provided for @paymentSheetBankFeeDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Your bank may charge its own transfer fee. zpayr doesn\'t process or guarantee this payment — it only pre-fills a standard SEPA transfer.'**
  String get paymentSheetBankFeeDisclaimer;

  /// No description provided for @paymentSheetDailyLimitTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily free limit reached'**
  String get paymentSheetDailyLimitTitle;

  /// No description provided for @paymentSheetDailyLimitBody.
  ///
  /// In en, this message translates to:
  /// **'You\'ve used today\'s free codes. Upgrade to zpayr Pro for unlimited generations, or come back tomorrow.'**
  String get paymentSheetDailyLimitBody;

  /// No description provided for @paymentSheetSeePro.
  ///
  /// In en, this message translates to:
  /// **'See zpayr Pro'**
  String get paymentSheetSeePro;

  /// No description provided for @paymentSheetRecipientChip.
  ///
  /// In en, this message translates to:
  /// **'To {name} · {iban}'**
  String paymentSheetRecipientChip(Object name, Object iban);

  /// No description provided for @paymentSheetNoBankAccountChip.
  ///
  /// In en, this message translates to:
  /// **'No bank account set up'**
  String get paymentSheetNoBankAccountChip;

  /// No description provided for @paymentSheetReadyBadge.
  ///
  /// In en, this message translates to:
  /// **'Ready to scan'**
  String get paymentSheetReadyBadge;

  /// No description provided for @paymentSheetReadyBadgeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your customer can scan this now.'**
  String get paymentSheetReadyBadgeSubtitle;

  /// No description provided for @paymentSheetScanInstruction.
  ///
  /// In en, this message translates to:
  /// **'Scan with a banking app'**
  String get paymentSheetScanInstruction;

  /// No description provided for @paymentSheetDetailsToggle.
  ///
  /// In en, this message translates to:
  /// **'Payment details'**
  String get paymentSheetDetailsToggle;

  /// No description provided for @paymentSheetGeneratedAtLabel.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get paymentSheetGeneratedAtLabel;

  /// No description provided for @paymentSheetReferenceIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Reference ID'**
  String get paymentSheetReferenceIdLabel;

  /// No description provided for @bankAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Bank account'**
  String get bankAccountTitle;

  /// No description provided for @bankAccountFixedValuesHint.
  ///
  /// In en, this message translates to:
  /// **'These are fixed values — set them once here. The main screen only lets you change amount and reference per code.'**
  String get bankAccountFixedValuesHint;

  /// No description provided for @bankAccountHolderNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Account holder name'**
  String get bankAccountHolderNameLabel;

  /// No description provided for @bankAccountHolderNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Jordan Rivera'**
  String get bankAccountHolderNameHint;

  /// No description provided for @bankAccountHolderNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the account holder name'**
  String get bankAccountHolderNameRequired;

  /// No description provided for @bankAccountHolderNameHelper.
  ///
  /// In en, this message translates to:
  /// **'Exactly as registered with your bank. The payer\'s bank compares name and IBAN and shows a warning if they don\'t match.'**
  String get bankAccountHolderNameHelper;

  /// No description provided for @bankAccountIbanLabel.
  ///
  /// In en, this message translates to:
  /// **'IBAN'**
  String get bankAccountIbanLabel;

  /// No description provided for @bankAccountIbanHint.
  ///
  /// In en, this message translates to:
  /// **'DE89 3704 0044 0532 0130 00'**
  String get bankAccountIbanHint;

  /// No description provided for @bankAccountIbanRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your IBAN'**
  String get bankAccountIbanRequired;

  /// No description provided for @bankAccountIbanInvalid.
  ///
  /// In en, this message translates to:
  /// **'This is not a valid IBAN from a SEPA country'**
  String get bankAccountIbanInvalid;

  /// No description provided for @bankAccountBicLabel.
  ///
  /// In en, this message translates to:
  /// **'BIC / SWIFT (optional)'**
  String get bankAccountBicLabel;

  /// No description provided for @bankAccountBicHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. COBADEFFXXX'**
  String get bankAccountBicHint;

  /// No description provided for @bankAccountNicknameLabel.
  ///
  /// In en, this message translates to:
  /// **'Nickname (optional, shown only in the app)'**
  String get bankAccountNicknameLabel;

  /// No description provided for @bankAccountNicknameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Freelance invoices'**
  String get bankAccountNicknameHint;

  /// No description provided for @bankAccountReferencePrefixLabel.
  ///
  /// In en, this message translates to:
  /// **'Reference abbreviation (optional)'**
  String get bankAccountReferencePrefixLabel;

  /// No description provided for @bankAccountReferencePrefixHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. INV-'**
  String get bankAccountReferencePrefixHint;

  /// No description provided for @bankAccountReferencePrefixHelper.
  ///
  /// In en, this message translates to:
  /// **'Pre-filled at the start of the reference field every time you generate a new code — handy for a recurring invoice-number prefix. You can still edit or clear it per code.'**
  String get bankAccountReferencePrefixHelper;

  /// No description provided for @bankAccountSaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Save account'**
  String get bankAccountSaveAccount;

  /// No description provided for @bankAccountSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get bankAccountSaving;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsBankAccountSection.
  ///
  /// In en, this message translates to:
  /// **'Bank account'**
  String get settingsBankAccountSection;

  /// No description provided for @settingsAppearanceSection.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearanceSection;

  /// No description provided for @settingsSubscriptionSection.
  ///
  /// In en, this message translates to:
  /// **'Subscription & usage'**
  String get settingsSubscriptionSection;

  /// No description provided for @settingsLegalSection.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get settingsLegalSection;

  /// No description provided for @settingsLanguageSection.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguageSection;

  /// No description provided for @settingsFreePlanSubtitle.
  ///
  /// In en, this message translates to:
  /// **'3 free codes per day · for private/personal use'**
  String get settingsFreePlanSubtitle;

  /// No description provided for @settingsNotSetupYet.
  ///
  /// In en, this message translates to:
  /// **'Not set up yet'**
  String get settingsNotSetupYet;

  /// No description provided for @settingsAddIbanToStart.
  ///
  /// In en, this message translates to:
  /// **'Add your IBAN to start generating codes'**
  String get settingsAddIbanToStart;

  /// No description provided for @settingsSystemTheme.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsSystemTheme;

  /// No description provided for @settingsLightTheme.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsLightTheme;

  /// No description provided for @settingsDarkTheme.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsDarkTheme;

  /// No description provided for @settingsRestorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get settingsRestorePurchases;

  /// No description provided for @settingsProRestored.
  ///
  /// In en, this message translates to:
  /// **'zpayr Pro restored.'**
  String get settingsProRestored;

  /// No description provided for @settingsNoSubscriptionFound.
  ///
  /// In en, this message translates to:
  /// **'No active subscription found.'**
  String get settingsNoSubscriptionFound;

  /// No description provided for @settingsLegalFeesHints.
  ///
  /// In en, this message translates to:
  /// **'Legal & fees hints'**
  String get settingsLegalFeesHints;

  /// No description provided for @settingsLegalFeesHintsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Bank fees, liability, what zpayr does and doesn\'t do'**
  String get settingsLegalFeesHintsSubtitle;

  /// No description provided for @settingsTermsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get settingsTermsOfUse;

  /// No description provided for @settingsTermsOfUseSubtitle.
  ///
  /// In en, this message translates to:
  /// **'License terms & acceptable use'**
  String get settingsTermsOfUseSubtitle;

  /// No description provided for @settingsPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get settingsPrivacyPolicy;

  /// No description provided for @settingsPrivacyPolicySubtitle.
  ///
  /// In en, this message translates to:
  /// **'How your data is handled'**
  String get settingsPrivacyPolicySubtitle;

  /// No description provided for @settingsImprint.
  ///
  /// In en, this message translates to:
  /// **'Imprint'**
  String get settingsImprint;

  /// No description provided for @settingsImprintSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Legal information & contact'**
  String get settingsImprintSubtitle;

  /// No description provided for @settingsReplayOnboarding.
  ///
  /// In en, this message translates to:
  /// **'Replay onboarding'**
  String get settingsReplayOnboarding;

  /// No description provided for @settingsReplayOnboardingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show the welcome tour again'**
  String get settingsReplayOnboardingSubtitle;

  /// No description provided for @settingsCouldNotOpenUrl.
  ///
  /// In en, this message translates to:
  /// **'Could not open {url}'**
  String settingsCouldNotOpenUrl(Object url);

  /// No description provided for @settingsAppVersionFallback.
  ///
  /// In en, this message translates to:
  /// **'zpayr · by zbilt'**
  String get settingsAppVersionFallback;

  /// No description provided for @settingsAppVersion.
  ///
  /// In en, this message translates to:
  /// **'zpayr · v{version} (build {buildNumber}) · by zbilt'**
  String settingsAppVersion(Object version, Object buildNumber);

  /// No description provided for @settingsDebugUnlockPro.
  ///
  /// In en, this message translates to:
  /// **'Debug: unlock Pro'**
  String get settingsDebugUnlockPro;

  /// No description provided for @settingsDebugUnlockProSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Testing only — no effect in release builds.'**
  String get settingsDebugUnlockProSubtitle;

  /// No description provided for @paywallTitle.
  ///
  /// In en, this message translates to:
  /// **'zpayr Pro'**
  String get paywallTitle;

  /// No description provided for @paywallUnlimitedTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlimited payment codes'**
  String get paywallUnlimitedTitle;

  /// No description provided for @paywallOnProTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re on zpayr Pro'**
  String get paywallOnProTitle;

  /// No description provided for @paywallOnProBody.
  ///
  /// In en, this message translates to:
  /// **'Thanks for supporting zpayr. Generate as many codes as you need.'**
  String get paywallOnProBody;

  /// No description provided for @paywallFreePlanBody.
  ///
  /// In en, this message translates to:
  /// **'The free plan includes 3 codes a day — enough for occasional use. Pro removes that limit entirely.'**
  String get paywallFreePlanBody;

  /// No description provided for @paywallBenefitUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited QR codes, every day'**
  String get paywallBenefitUnlimited;

  /// No description provided for @paywallBenefitNoWaiting.
  ///
  /// In en, this message translates to:
  /// **'No waiting for tomorrow\'s free quota'**
  String get paywallBenefitNoWaiting;

  /// No description provided for @paywallBenefitSupport.
  ///
  /// In en, this message translates to:
  /// **'Priority support for account issues'**
  String get paywallBenefitSupport;

  /// No description provided for @paywallPricingNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Pricing isn\'t configured yet. Once products are set up in the Adapty dashboard, they\'ll appear here with the price shown by the App Store or Play Store at checkout.'**
  String get paywallPricingNotConfigured;

  /// No description provided for @paywallRestorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get paywallRestorePurchases;

  /// No description provided for @paywallSubscriptionExplanation.
  ///
  /// In en, this message translates to:
  /// **'zpayr Pro is a flat-rate subscription for unlimited generations. It is not usage-metered billing — see Settings → Legal & fees for details.'**
  String get paywallSubscriptionExplanation;

  /// No description provided for @paywallPurchaseDidNotComplete.
  ///
  /// In en, this message translates to:
  /// **'Purchase did not complete.'**
  String get paywallPurchaseDidNotComplete;

  /// No description provided for @legalTitle.
  ///
  /// In en, this message translates to:
  /// **'Legal & fees'**
  String get legalTitle;

  /// No description provided for @legalNotice.
  ///
  /// In en, this message translates to:
  /// **'This page is general guidance, not legal advice. Consult a lawyer before relying on it for your own business, and review it against the laws that apply where you and your payers are located.'**
  String get legalNotice;

  /// No description provided for @legalNotProcessorTitle.
  ///
  /// In en, this message translates to:
  /// **'zpayr does not process your payment'**
  String get legalNotProcessorTitle;

  /// No description provided for @legalNotProcessorBody.
  ///
  /// In en, this message translates to:
  /// **'zpayr only formats a standard SEPA credit transfer QR code (EPC069-12, the same format used by \"GiroCode\" and similar bank-transfer QR codes). Scanning it pre-fills the payer\'s own banking app with your IBAN, the amount and the reference — the payer\'s bank then executes an ordinary bank transfer. zpayr never holds, forwards or has access to the money at any point, and is not a payment institution, e-money institution or payment service provider.'**
  String get legalNotProcessorBody;

  /// No description provided for @legalBankFeesTitle.
  ///
  /// In en, this message translates to:
  /// **'Your bank may still charge fees'**
  String get legalBankFeesTitle;

  /// No description provided for @legalBankFeesBody.
  ///
  /// In en, this message translates to:
  /// **'Unlike card-network or checkout providers (Stripe, PayPal, SumUp, ...), zpayr itself never takes a percentage of the payment. However, the sending and/or receiving bank may apply their own transfer fees, foreign exchange charges or minimum processing times — especially for cross-border or non-SEPA transfers. Check your bank\'s fee schedule; zpayr has no visibility into and no control over those charges. Incoming SEPA transfers are usually free on personal accounts. Business accounts often charge a fee per booking, also for incoming payments. Many banks do not allow business use of a personal account. Check your bank\'s price list and terms.'**
  String get legalBankFeesBody;

  /// No description provided for @legalUserResponsibilityTitle.
  ///
  /// In en, this message translates to:
  /// **'You are responsible for what you enter'**
  String get legalUserResponsibilityTitle;

  /// No description provided for @legalUserResponsibilityBody.
  ///
  /// In en, this message translates to:
  /// **'Double-check the IBAN, amount and reference before sharing a code. Bank transfers initiated this way follow standard SEPA rules: they are generally not instantly reversible, and delivery times/guarantees are set by the banks involved, not by zpayr.'**
  String get legalUserResponsibilityBody;

  /// No description provided for @legalCurrencyTitle.
  ///
  /// In en, this message translates to:
  /// **'Currency support'**
  String get legalCurrencyTitle;

  /// No description provided for @legalCurrencyBody.
  ///
  /// In en, this message translates to:
  /// **'zpayr creates codes in EUR only, because the scan-to-pay QR standard does not support any other currency. Not every banking app can read these codes, and support differs by country and bank.'**
  String get legalCurrencyBody;

  /// No description provided for @legalDataStorageTitle.
  ///
  /// In en, this message translates to:
  /// **'Where your data is stored'**
  String get legalDataStorageTitle;

  /// No description provided for @legalDataStorageBody.
  ///
  /// In en, this message translates to:
  /// **'Your bank account details are stored only on this device, in the operating system\'s secure credential store (Keychain / Keystore). Generated codes are logged on this device for your history, for about 90 days. zpayr runs no servers for this and does not receive the data. On iOS, your own device backup may include it.'**
  String get legalDataStorageBody;

  /// No description provided for @legalFreePlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get legalFreePlanTitle;

  /// No description provided for @legalFreePlanBody.
  ///
  /// In en, this message translates to:
  /// **'zpayr is currently free, for private and business use, with no limit on the number of codes. If paid features are introduced later, you will be told beforehand and nothing is charged without your consent.'**
  String get legalFreePlanBody;

  /// No description provided for @transactionsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No codes yet'**
  String get transactionsEmptyTitle;

  /// No description provided for @transactionsEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Payment codes you generate will show up here.'**
  String get transactionsEmptySubtitle;

  /// No description provided for @customersComingSoonTitle.
  ///
  /// In en, this message translates to:
  /// **'Customer management is coming soon'**
  String get customersComingSoonTitle;

  /// No description provided for @customersComingSoonSubtitle.
  ///
  /// In en, this message translates to:
  /// **'zpayr doesn\'t track customer profiles yet — each payment code is generated on the spot, with no account needed on either side.'**
  String get customersComingSoonSubtitle;

  /// No description provided for @paymentSheetExampleHolderName.
  ///
  /// In en, this message translates to:
  /// **'Example account (test data)'**
  String get paymentSheetExampleHolderName;

  /// No description provided for @paymentSheetUsingExampleAccountHint.
  ///
  /// In en, this message translates to:
  /// **'No bank account yet — this code will use an example account, not for real payments.'**
  String get paymentSheetUsingExampleAccountHint;

  /// No description provided for @paymentSheetExampleWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Example data — not a real account'**
  String get paymentSheetExampleWarningTitle;

  /// No description provided for @paymentSheetExampleWarningBody.
  ///
  /// In en, this message translates to:
  /// **'This code uses a placeholder account and won\'t work for real payments. Set up your real bank account in Settings before sharing a code.'**
  String get paymentSheetExampleWarningBody;

  /// No description provided for @accountSwitch.
  ///
  /// In en, this message translates to:
  /// **'Switch'**
  String get accountSwitch;

  /// No description provided for @accountUseForNewCodes.
  ///
  /// In en, this message translates to:
  /// **'Use for new codes'**
  String get accountUseForNewCodes;

  /// No description provided for @settingsAddSecondAccount.
  ///
  /// In en, this message translates to:
  /// **'Add a second account'**
  String get settingsAddSecondAccount;

  /// No description provided for @settingsAddSecondAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Switch between them when you create a code'**
  String get settingsAddSecondAccountSubtitle;

  /// No description provided for @bankAccountRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove account'**
  String get bankAccountRemove;

  /// No description provided for @bankAccountRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'The bank details will be deleted from this device. Codes already created stay in your history.'**
  String get bankAccountRemoveConfirm;

  /// No description provided for @paymentSheetInstantHint.
  ///
  /// In en, this message translates to:
  /// **'Tip: for money within seconds, the payer can choose “instant transfer” in their banking app. The QR code cannot preset this.'**
  String get paymentSheetInstantHint;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'it',
    'nl',
    'pl',
    'pt',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
