// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'zpayr';

  @override
  String get zpayrPro => 'zpayr Pro';

  @override
  String get freePlan => 'Plan gratuit';

  @override
  String get unlimitedGenerations => 'Générations illimitées';

  @override
  String get save => 'Enregistrer';

  @override
  String get close => 'Fermer';

  @override
  String get back => 'Retour';

  @override
  String get next => 'Suivant';

  @override
  String get skip => 'Passer';

  @override
  String get getStarted => 'Commencer';

  @override
  String get newCode => 'Nouveau';

  @override
  String get navOverview => 'Aperçu';

  @override
  String get navCustomers => 'Clients';

  @override
  String get navMore => 'Plus';

  @override
  String get onboardingPage1Title => 'Soyez payé sans\nfrais de carte';

  @override
  String get onboardingPage1Subtitle =>
      'zpayr transforme votre IBAN en code QR pour virement SEPA, sans commission zpayr. Votre banque peut facturer les virements reçus, surtout sur un compte pro.';

  @override
  String get onboardingPage1Trust => 'Virement bancaire SEPA';

  @override
  String get onboardingPage2Title => 'Configurez votre compte\nune fois';

  @override
  String get onboardingPage2Subtitle =>
      'Ajoutez vos coordonnées bancaires dans Paramètres. Elles restent fixes : rien sur l\'écran principal ne peut les modifier.';

  @override
  String get onboardingPage2Trust => 'Stocké en sécurité sur votre appareil';

  @override
  String get onboardingPage3Title => 'Générez un code\nen quelques secondes';

  @override
  String get onboardingPage3Subtitle =>
      'Saisissez un montant et une référence, et obtenez instantanément un code QR pour les applis bancaires capables de scanner les codes de paiement SEPA.';

  @override
  String get onboardingPage3Trust => 'Pour applis bancaires avec scan QR';

  @override
  String get onboardingPage4Title => 'Votre compte,\nvotre contrôle';

  @override
  String get onboardingPage4Subtitle =>
      'Pas de compte zpayr, pas d\'intermédiaire — l\'argent va toujours directement sur le compte que vous configurez vous-même.';

  @override
  String get onboardingPage4Trust => 'Aucun compte zpayr requis';

  @override
  String get homeAppBarTitle => 'zpayr';

  @override
  String get homeSetupTitle => 'Configurez votre compte bancaire';

  @override
  String get homeSetupSubtitle =>
      'Ajoutez votre IBAN une fois : il reste fixe et est utilisé pour chaque code généré.';

  @override
  String get homeReceivingAccount => 'Compte destinataire';

  @override
  String get homeNoBankAccountSetup => 'Aucun compte bancaire configuré';

  @override
  String get homeNewPaymentCode => 'Nouveau code de paiement';

  @override
  String get homeUnlimitedGenerationsPro => 'Générations illimitées · Pro';

  @override
  String homeFreeCodesLeftToday(Object remaining, Object limit) {
    return '$remaining sur $limit codes gratuits aujourd\'hui';
  }

  @override
  String get homeLastCodeTitle => 'Dernier généré';

  @override
  String get homeRecentActivityTitle => 'Activité récente';

  @override
  String get homeRecentActivityFallbackLabel => 'Code de paiement';

  @override
  String get paymentSheetTitle => 'Nouveau code de paiement';

  @override
  String get paymentSheetAmountLabel => 'Montant';

  @override
  String get paymentSheetAmountHint => '0,00';

  @override
  String get paymentSheetAmountRequired => 'Saisissez un montant';

  @override
  String get paymentSheetAmountInvalid =>
      'Saisissez le montant sans séparateur de milliers, p. ex. 1234,56';

  @override
  String get paymentSheetAmountTooLarge => 'Le montant est trop élevé';

  @override
  String get paymentSheetReferenceLabel => 'Référence (facultatif)';

  @override
  String get paymentSheetReferenceHint => 'ex. Facture n° 1042';

  @override
  String get paymentSheetGenerateQrCode => 'Générer le code QR';

  @override
  String get paymentSheetAddBankAccountFirst =>
      'Ajoutez d\'abord votre compte bancaire dans Paramètres.';

  @override
  String get paymentSheetPreparingCode =>
      'Préparation de votre code de virement SEPA…';

  @override
  String get paymentSheetScanToPay => 'Scannez pour payer';

  @override
  String get paymentSheetToLabel => 'À';

  @override
  String get paymentSheetAmountSummaryLabel => 'Montant';

  @override
  String get paymentSheetReferenceSummaryLabel => 'Référence';

  @override
  String get paymentSheetBankFeeDisclaimer =>
      'Votre banque peut facturer ses propres frais de virement. zpayr ne traite ni ne garantit ce paiement : il pré-remplit simplement un virement SEPA standard.';

  @override
  String get paymentSheetDailyLimitTitle =>
      'Limite quotidienne gratuite atteinte';

  @override
  String get paymentSheetDailyLimitBody =>
      'Vous avez utilisé vos codes gratuits d\'aujourd\'hui. Passez à zpayr Pro pour des générations illimitées, ou revenez demain.';

  @override
  String get paymentSheetSeePro => 'Voir zpayr Pro';

  @override
  String paymentSheetRecipientChip(Object name, Object iban) {
    return 'À $name · $iban';
  }

  @override
  String get paymentSheetNoBankAccountChip => 'Aucun compte bancaire configuré';

  @override
  String get paymentSheetReadyBadge => 'Prêt à scanner';

  @override
  String get paymentSheetReadyBadgeSubtitle =>
      'Le client peut scanner ce code dès maintenant.';

  @override
  String get paymentSheetScanInstruction =>
      'Scanner avec une application bancaire';

  @override
  String get paymentSheetDetailsToggle => 'Détails du paiement';

  @override
  String get paymentSheetGeneratedAtLabel => 'Créé';

  @override
  String get paymentSheetReferenceIdLabel => 'ID de référence';

  @override
  String get bankAccountTitle => 'Compte bancaire';

  @override
  String get bankAccountFixedValuesHint =>
      'Ces valeurs sont fixes : définissez-les une fois ici. L\'écran principal ne permet de modifier que le montant et la référence par code.';

  @override
  String get bankAccountHolderNameLabel => 'Nom du titulaire du compte';

  @override
  String get bankAccountHolderNameHint => 'ex. Jordan Rivera';

  @override
  String get bankAccountHolderNameRequired => 'Saisissez le nom du titulaire';

  @override
  String get bankAccountHolderNameHelper =>
      'Exactement comme enregistré auprès de votre banque. La banque du payeur compare le nom et l\'IBAN et affiche un avertissement en cas d\'écart.';

  @override
  String get bankAccountIbanLabel => 'IBAN';

  @override
  String get bankAccountIbanHint => 'DE89 3704 0044 0532 0130 00';

  @override
  String get bankAccountIbanRequired => 'Saisissez votre IBAN';

  @override
  String get bankAccountIbanInvalid =>
      'Ce n\'est pas un IBAN valide d\'un pays SEPA';

  @override
  String get bankAccountBicLabel => 'BIC / SWIFT (facultatif)';

  @override
  String get bankAccountBicHint => 'ex. COBADEFFXXX';

  @override
  String get bankAccountNicknameLabel =>
      'Surnom (facultatif, visible uniquement dans l\'appli)';

  @override
  String get bankAccountNicknameHint => 'ex. Factures freelance';

  @override
  String get bankAccountReferencePrefixLabel =>
      'Abréviation de référence (facultatif)';

  @override
  String get bankAccountReferencePrefixHint => 'ex. FAC-';

  @override
  String get bankAccountReferencePrefixHelper =>
      'Pré-remplie au début du champ Référence à chaque génération de code — pratique pour un préfixe récurrent de numéro de facture. Vous pouvez toujours le modifier ou l\'effacer par code.';

  @override
  String get bankAccountSaveAccount => 'Enregistrer le compte';

  @override
  String get bankAccountSaving => 'Enregistrement…';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settingsBankAccountSection => 'Compte bancaire';

  @override
  String get settingsAppearanceSection => 'Apparence';

  @override
  String get settingsSubscriptionSection => 'Abonnement et utilisation';

  @override
  String get settingsLegalSection => 'Mentions légales';

  @override
  String get settingsLanguageSection => 'Langue';

  @override
  String get settingsFreePlanSubtitle =>
      '3 codes gratuits par jour · pour usage privé/personnel';

  @override
  String get settingsNotSetupYet => 'Pas encore configuré';

  @override
  String get settingsAddIbanToStart =>
      'Ajoutez votre IBAN pour commencer à générer des codes';

  @override
  String get settingsSystemTheme => 'Système';

  @override
  String get settingsLightTheme => 'Clair';

  @override
  String get settingsDarkTheme => 'Sombre';

  @override
  String get settingsRestorePurchases => 'Restaurer les achats';

  @override
  String get settingsProRestored => 'zpayr Pro restauré.';

  @override
  String get settingsNoSubscriptionFound => 'Aucun abonnement actif trouvé.';

  @override
  String get settingsLegalFeesHints => 'Mentions légales et frais';

  @override
  String get settingsLegalFeesHintsSubtitle =>
      'Frais bancaires, responsabilité, ce que zpayr fait et ne fait pas';

  @override
  String get settingsTermsOfUse => 'Conditions d\'utilisation';

  @override
  String get settingsTermsOfUseSubtitle => 'Licence et usage acceptable';

  @override
  String get settingsPrivacyPolicy => 'Politique de confidentialité';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Comment vos données sont traitées';

  @override
  String get settingsImprint => 'Mentions légales';

  @override
  String get settingsImprintSubtitle => 'Informations légales et contact';

  @override
  String get settingsReplayOnboarding => 'Revoir l\'introduction';

  @override
  String get settingsReplayOnboardingSubtitle =>
      'Afficher à nouveau la visite de bienvenue';

  @override
  String settingsCouldNotOpenUrl(Object url) {
    return 'Impossible d\'ouvrir $url';
  }

  @override
  String get settingsAppVersionFallback => 'zpayr · by zbilt';

  @override
  String settingsAppVersion(Object version, Object buildNumber) {
    return 'zpayr · v$version (build $buildNumber) · by zbilt';
  }

  @override
  String get settingsDebugUnlockPro => 'Débogage : déverrouiller Pro';

  @override
  String get settingsDebugUnlockProSubtitle =>
      'Tests uniquement — sans effet en production.';

  @override
  String get paywallTitle => 'zpayr Pro';

  @override
  String get paywallUnlimitedTitle => 'Codes de paiement illimités';

  @override
  String get paywallOnProTitle => 'Vous êtes sur zpayr Pro';

  @override
  String get paywallOnProBody =>
      'Merci de soutenir zpayr. Générez autant de codes que vous voulez.';

  @override
  String get paywallFreePlanBody =>
      'Le plan gratuit comprend 3 codes par jour, suffisant pour un usage occasionnel. Pro supprime complètement cette limite.';

  @override
  String get paywallBenefitUnlimited => 'Codes QR illimités, chaque jour';

  @override
  String get paywallBenefitNoWaiting =>
      'Plus d\'attente pour le quota gratuit de demain';

  @override
  String get paywallBenefitSupport =>
      'Assistance prioritaire pour les problèmes de compte';

  @override
  String get paywallPricingNotConfigured =>
      'Les tarifs ne sont pas encore configurés. Une fois les produits créés dans le tableau de bord Adapty, ils apparaîtront ici avec le prix affiché par l\'App Store ou le Play Store au moment du paiement.';

  @override
  String get paywallRestorePurchases => 'Restaurer les achats';

  @override
  String get paywallSubscriptionExplanation =>
      'zpayr Pro est un abonnement forfaitaire pour des générations illimitées. Ce n\'est pas une facturation à l\'usage — voir Paramètres → Mentions légales et frais pour plus de détails.';

  @override
  String get paywallPurchaseDidNotComplete => 'L\'achat n\'a pas été finalisé.';

  @override
  String get legalTitle => 'Mentions légales et frais';

  @override
  String get legalNotice =>
      'Cette page est une information générale, pas un conseil juridique. Consultez un avocat avant de vous y fier pour votre activité, et vérifiez-la selon les lois applicables là où vous et vos payeurs êtes situés.';

  @override
  String get legalNotProcessorTitle => 'zpayr ne traite pas votre paiement';

  @override
  String get legalNotProcessorBody =>
      'zpayr formate uniquement un code QR de virement de crédit SEPA standard (EPC069-12, le même format utilisé par \"GiroCode\" et les codes QR de virement bancaire similaires). Le scanner pré-remplit l\'appli bancaire du payeur avec votre IBAN, le montant et la référence ; la banque du payeur exécute ensuite un virement ordinaire. zpayr ne détient, ne transfère ni n\'a accès à l\'argent à aucun moment, et n\'est pas un établissement de paiement, un établissement de monnaie électronique ou un prestataire de services de paiement.';

  @override
  String get legalBankFeesTitle =>
      'Votre banque peut toujours facturer des frais';

  @override
  String get legalBankFeesBody =>
      'Contrairement aux réseaux de cartes ou aux fournisseurs de paiement (Stripe, PayPal, SumUp...), zpayr ne prélève jamais de pourcentage sur le paiement. Cependant, la banque émettrice et/ou destinataire peut appliquer ses propres frais de virement, charges de change ou délais minimaux de traitement, en particulier pour les virements transfrontaliers ou hors SEPA. Consultez le tarif de votre banque ; zpayr n\'a aucune visibilité ni contrôle sur ces frais. La réception de virements SEPA est généralement gratuite sur un compte personnel. Les comptes professionnels facturent souvent des frais par opération, y compris pour les paiements reçus. De nombreuses banques interdisent l\'usage professionnel d\'un compte personnel. Vérifiez les tarifs et conditions de votre banque.';

  @override
  String get legalUserResponsibilityTitle =>
      'Vous êtes responsable de ce que vous saisissez';

  @override
  String get legalUserResponsibilityBody =>
      'Vérifiez l\'IBAN, le montant et la référence avant de partager un code. Les virements bancaires initiés de cette manière suivent les règles SEPA standard : ils ne sont généralement pas immédiatement réversibles, et les délais/garanties de livraison sont fixés par les banques concernées, pas par zpayr.';

  @override
  String get legalCurrencyTitle => 'Compatibilité des devises';

  @override
  String get legalCurrencyBody =>
      'zpayr crée des codes uniquement en EUR, car la norme du code QR de paiement ne prend en charge aucune autre devise. Toutes les applis bancaires ne peuvent pas lire ces codes ; cela dépend du pays et de la banque.';

  @override
  String get legalDataStorageTitle => 'Où vos données sont stockées';

  @override
  String get legalDataStorageBody =>
      'Vos coordonnées bancaires sont stockées uniquement sur cet appareil, dans l\'espace sécurisé du système d\'exploitation (Keychain / Keystore). Les codes générés sont enregistrés sur cet appareil pour votre historique pendant environ 90 jours. zpayr n\'exploite aucun serveur pour cela et ne reçoit pas ces données. Sur iOS, votre propre sauvegarde de l\'appareil peut les contenir.';

  @override
  String get legalFreePlanTitle => 'Prix';

  @override
  String get legalFreePlanBody =>
      'zpayr est actuellement gratuit, pour un usage privé et professionnel, sans limite de codes. Si des fonctions payantes sont ajoutées plus tard, vous en serez informé au préalable et rien ne sera facturé sans votre accord.';

  @override
  String get transactionsEmptyTitle => 'Aucun code pour l\'instant';

  @override
  String get transactionsEmptySubtitle =>
      'Les codes de paiement que vous générez apparaîtront ici.';

  @override
  String get customersComingSoonTitle =>
      'La gestion des clients arrive bientôt';

  @override
  String get customersComingSoonSubtitle =>
      'zpayr ne conserve pas encore de profils clients : chaque code de paiement est généré sur place, sans compte nécessaire d\'aucun côté.';

  @override
  String get paymentSheetExampleHolderName =>
      'Compte d\'exemple (données de test)';

  @override
  String get paymentSheetUsingExampleAccountHint =>
      'Aucun compte bancaire configuré pour l\'instant — ce code utilisera un compte d\'exemple, pas pour de vrais paiements.';

  @override
  String get paymentSheetExampleWarningTitle =>
      'Données d\'exemple — pas un vrai compte';

  @override
  String get paymentSheetExampleWarningBody =>
      'Ce code utilise un compte d\'exemple et ne fonctionnera pas pour de vrais paiements. Configurez votre vrai compte bancaire dans les paramètres avant de partager un code.';

  @override
  String get accountSwitch => 'Changer';

  @override
  String get accountUseForNewCodes => 'Utiliser pour les nouveaux codes';

  @override
  String get settingsAddSecondAccount => 'Ajouter un deuxième compte';

  @override
  String get settingsAddSecondAccountSubtitle =>
      'Passez de l\'un à l\'autre en créant un code';

  @override
  String get bankAccountRemove => 'Supprimer le compte';

  @override
  String get bankAccountRemoveConfirm =>
      'Les coordonnées bancaires seront supprimées de cet appareil. Les codes déjà créés restent dans l\'historique.';

  @override
  String get paymentSheetInstantHint =>
      'Astuce : pour recevoir l\'argent en quelques secondes, le payeur peut choisir « virement instantané » dans son appli bancaire. Le code QR ne peut pas le prérégler.';
}
