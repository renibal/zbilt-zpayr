// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'zpayr';

  @override
  String get zpayrPro => 'zpayr Pro';

  @override
  String get freePlan => 'Piano gratuito';

  @override
  String get unlimitedGenerations => 'Generazioni illimitate';

  @override
  String get save => 'Salva';

  @override
  String get close => 'Chiudi';

  @override
  String get back => 'Indietro';

  @override
  String get next => 'Avanti';

  @override
  String get skip => 'Salta';

  @override
  String get getStarted => 'Inizia';

  @override
  String get newCode => 'Nuovo';

  @override
  String get navOverview => 'Panoramica';

  @override
  String get navCustomers => 'Clienti';

  @override
  String get navMore => 'Altro';

  @override
  String get onboardingPage1Title =>
      'Ricevi pagamenti senza\ncommissioni sulla carta';

  @override
  String get onboardingPage1Subtitle =>
      'zpayr trasforma il tuo IBAN in un codice QR per bonifici SEPA e non trattiene nulla. La tua banca può addebitare gli accrediti, soprattutto sui conti aziendali.';

  @override
  String get onboardingPage1Trust => 'Bonifico bancario SEPA';

  @override
  String get onboardingPage2Title => 'Configura il tuo conto\nuna sola volta';

  @override
  String get onboardingPage2Subtitle =>
      'Aggiungi i tuoi dati bancari in Impostazioni. Rimangono fissi: nulla nella schermata principale può modificarli.';

  @override
  String get onboardingPage2Trust =>
      'Salvato in modo sicuro sul tuo dispositivo';

  @override
  String get onboardingPage3Title => 'Genera un codice\nin pochi secondi';

  @override
  String get onboardingPage3Subtitle =>
      'Inserisci importo e causale, e ottieni all\'istante un codice QR per le app bancarie in grado di scansionare i codici di pagamento SEPA.';

  @override
  String get onboardingPage3Trust => 'Per app bancarie con scansione QR';

  @override
  String get onboardingPage4Title => 'Il tuo conto,\nil tuo controllo';

  @override
  String get onboardingPage4Subtitle =>
      'Nessun conto zpayr, nessun intermediario — il denaro arriva sempre direttamente sul conto che imposti tu.';

  @override
  String get onboardingPage4Trust => 'Nessun conto zpayr richiesto';

  @override
  String get homeAppBarTitle => 'zpayr';

  @override
  String get homeSetupTitle => 'Configura il tuo conto bancario';

  @override
  String get homeSetupSubtitle =>
      'Aggiungi il tuo IBAN una sola volta: rimane fisso e viene usato per ogni codice generato.';

  @override
  String get homeReceivingAccount => 'Conto di ricezione';

  @override
  String get homeNoBankAccountSetup => 'Nessun conto bancario configurato';

  @override
  String get homeNewPaymentCode => 'Nuovo codice di pagamento';

  @override
  String get homeUnlimitedGenerationsPro => 'Generazioni illimitate · Pro';

  @override
  String homeFreeCodesLeftToday(Object remaining, Object limit) {
    return '$remaining di $limit codici gratuiti oggi';
  }

  @override
  String get homeLastCodeTitle => 'Ultimo generato';

  @override
  String get homeRecentActivityTitle => 'Attività recente';

  @override
  String get homeRecentActivityFallbackLabel => 'Codice di pagamento';

  @override
  String get paymentSheetTitle => 'Nuovo codice di pagamento';

  @override
  String get paymentSheetAmountLabel => 'Importo';

  @override
  String get paymentSheetAmountHint => '0,00';

  @override
  String get paymentSheetAmountRequired => 'Inserisci un importo';

  @override
  String get paymentSheetAmountInvalid =>
      'Inserisci l\'importo senza separatore delle migliaia, ad es. 1234,56';

  @override
  String get paymentSheetAmountTooLarge => 'L\'importo è troppo alto';

  @override
  String get paymentSheetReferenceLabel => 'Causale (opzionale)';

  @override
  String get paymentSheetReferenceHint => 'es. Fattura n. 1042';

  @override
  String get paymentSheetGenerateQrCode => 'Genera codice QR';

  @override
  String get paymentSheetAddBankAccountFirst =>
      'Aggiungi prima il tuo conto bancario in Impostazioni.';

  @override
  String get paymentSheetPreparingCode =>
      'Preparazione del tuo codice di bonifico SEPA…';

  @override
  String get paymentSheetScanToPay => 'Scansiona per pagare';

  @override
  String get paymentSheetToLabel => 'A';

  @override
  String get paymentSheetAmountSummaryLabel => 'Importo';

  @override
  String get paymentSheetReferenceSummaryLabel => 'Causale';

  @override
  String get paymentSheetBankFeeDisclaimer =>
      'La tua banca potrebbe addebitare una propria commissione di bonifico. zpayr non elabora né garantisce questo pagamento: precompila solo un bonifico SEPA standard.';

  @override
  String get paymentSheetDailyLimitTitle =>
      'Limite giornaliero gratuito raggiunto';

  @override
  String get paymentSheetDailyLimitBody =>
      'Hai usato i codici gratuiti di oggi. Passa a zpayr Pro per generazioni illimitate, oppure torna domani.';

  @override
  String get paymentSheetSeePro => 'Vedi zpayr Pro';

  @override
  String paymentSheetRecipientChip(Object name, Object iban) {
    return 'A $name · $iban';
  }

  @override
  String get paymentSheetNoBankAccountChip =>
      'Nessun conto bancario configurato';

  @override
  String get paymentSheetReadyBadge => 'Pronto per la scansione';

  @override
  String get paymentSheetReadyBadgeSubtitle =>
      'Il cliente può scansionare il codice ora.';

  @override
  String get paymentSheetScanInstruction => 'Scansiona con un\'app bancaria';

  @override
  String get paymentSheetDetailsToggle => 'Dettagli del pagamento';

  @override
  String get paymentSheetGeneratedAtLabel => 'Creato';

  @override
  String get paymentSheetReferenceIdLabel => 'ID di riferimento';

  @override
  String get bankAccountTitle => 'Conto bancario';

  @override
  String get bankAccountFixedValuesHint =>
      'Questi sono valori fissi: impostali qui una sola volta. La schermata principale consente solo di modificare importo e causale per ogni codice.';

  @override
  String get bankAccountHolderNameLabel => 'Nome dell\'intestatario del conto';

  @override
  String get bankAccountHolderNameHint => 'es. Jordan Rivera';

  @override
  String get bankAccountHolderNameRequired =>
      'Inserisci il nome dell\'intestatario';

  @override
  String get bankAccountHolderNameHelper =>
      'Esattamente come registrato presso la tua banca. La banca del pagante confronta nome e IBAN e avvisa se non corrispondono.';

  @override
  String get bankAccountIbanLabel => 'IBAN';

  @override
  String get bankAccountIbanHint => 'DE89 3704 0044 0532 0130 00';

  @override
  String get bankAccountIbanRequired => 'Inserisci il tuo IBAN';

  @override
  String get bankAccountIbanInvalid => 'Non è un IBAN valido di un paese SEPA';

  @override
  String get bankAccountBicLabel => 'BIC / SWIFT (opzionale)';

  @override
  String get bankAccountBicHint => 'es. COBADEFFXXX';

  @override
  String get bankAccountNicknameLabel =>
      'Soprannome (opzionale, visibile solo nell\'app)';

  @override
  String get bankAccountNicknameHint => 'es. Fatture freelance';

  @override
  String get bankAccountReferencePrefixLabel =>
      'Abbreviazione causale (opzionale)';

  @override
  String get bankAccountReferencePrefixHint => 'es. FAT-';

  @override
  String get bankAccountReferencePrefixHelper =>
      'Precompilata all\'inizio del campo Causale ogni volta che generi un nuovo codice: utile per un prefisso ricorrente del numero di fattura. Puoi comunque modificarla o cancellarla per ogni codice.';

  @override
  String get bankAccountSaveAccount => 'Salva conto';

  @override
  String get bankAccountSaving => 'Salvataggio…';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get settingsBankAccountSection => 'Conto bancario';

  @override
  String get settingsAppearanceSection => 'Aspetto';

  @override
  String get settingsSubscriptionSection => 'Abbonamento e utilizzo';

  @override
  String get settingsLegalSection => 'Legale';

  @override
  String get settingsLanguageSection => 'Lingua';

  @override
  String get settingsFreePlanSubtitle =>
      '3 codici gratuiti al giorno · per uso privato/personale';

  @override
  String get settingsNotSetupYet => 'Non ancora configurato';

  @override
  String get settingsAddIbanToStart =>
      'Aggiungi il tuo IBAN per iniziare a generare codici';

  @override
  String get settingsSystemTheme => 'Sistema';

  @override
  String get settingsLightTheme => 'Chiaro';

  @override
  String get settingsDarkTheme => 'Scuro';

  @override
  String get settingsRestorePurchases => 'Ripristina acquisti';

  @override
  String get settingsProRestored => 'zpayr Pro ripristinato.';

  @override
  String get settingsNoSubscriptionFound =>
      'Nessun abbonamento attivo trovato.';

  @override
  String get settingsLegalFeesHints => 'Note legali e commissioni';

  @override
  String get settingsLegalFeesHintsSubtitle =>
      'Commissioni bancarie, responsabilità, cosa fa e non fa zpayr';

  @override
  String get settingsTermsOfUse => 'Termini di utilizzo';

  @override
  String get settingsTermsOfUseSubtitle => 'Licenza e uso consentito';

  @override
  String get settingsPrivacyPolicy => 'Informativa sulla privacy';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Come vengono gestiti i tuoi dati';

  @override
  String get settingsImprint => 'Informazioni legali';

  @override
  String get settingsImprintSubtitle => 'Informazioni legali e contatti';

  @override
  String get settingsReplayOnboarding => 'Ripeti l\'introduzione';

  @override
  String get settingsReplayOnboardingSubtitle =>
      'Mostra di nuovo il tour di benvenuto';

  @override
  String settingsCouldNotOpenUrl(Object url) {
    return 'Impossibile aprire $url';
  }

  @override
  String get settingsAppVersionFallback => 'zpayr · by zbilt';

  @override
  String settingsAppVersion(Object version, Object buildNumber) {
    return 'zpayr · v$version (build $buildNumber) · by zbilt';
  }

  @override
  String get settingsDebugUnlockPro => 'Debug: sblocca Pro';

  @override
  String get settingsDebugUnlockProSubtitle =>
      'Solo per test — nessun effetto nelle build di rilascio.';

  @override
  String get paywallTitle => 'zpayr Pro';

  @override
  String get paywallUnlimitedTitle => 'Codici di pagamento illimitati';

  @override
  String get paywallOnProTitle => 'Sei su zpayr Pro';

  @override
  String get paywallOnProBody =>
      'Grazie per sostenere zpayr. Genera tutti i codici di cui hai bisogno.';

  @override
  String get paywallFreePlanBody =>
      'Il piano gratuito include 3 codici al giorno, sufficienti per un uso occasionale. Pro rimuove completamente quel limite.';

  @override
  String get paywallBenefitUnlimited => 'Codici QR illimitati, ogni giorno';

  @override
  String get paywallBenefitNoWaiting =>
      'Nessuna attesa per la quota gratuita di domani';

  @override
  String get paywallBenefitSupport =>
      'Assistenza prioritaria per i problemi del conto';

  @override
  String get paywallPricingNotConfigured =>
      'I prezzi non sono ancora configurati. Una volta configurati i prodotti nella dashboard Adapty, appariranno qui con il prezzo mostrato da App Store o Play Store al momento del pagamento.';

  @override
  String get paywallRestorePurchases => 'Ripristina acquisti';

  @override
  String get paywallSubscriptionExplanation =>
      'zpayr Pro è un abbonamento a tariffa fissa per generazioni illimitate. Non è una fatturazione basata sull\'uso — vedi Impostazioni → Note legali e commissioni per i dettagli.';

  @override
  String get paywallPurchaseDidNotComplete =>
      'L\'acquisto non è stato completato.';

  @override
  String get legalTitle => 'Legale e commissioni';

  @override
  String get legalNotice =>
      'Questa pagina è un\'indicazione generale, non una consulenza legale. Consulta un avvocato prima di farvi affidamento per la tua attività, e verificala in base alle leggi applicabili nella tua località e in quella dei tuoi paganti.';

  @override
  String get legalNotProcessorTitle => 'zpayr non elabora il tuo pagamento';

  @override
  String get legalNotProcessorBody =>
      'zpayr formatta solo un codice QR di bonifico bancario SEPA standard (EPC069-12, lo stesso formato utilizzato da \"GiroCode\" e codici QR di bonifico simili). La scansione precompila l\'app bancaria del pagante con il tuo IBAN, l\'importo e la causale: la banca del pagante esegue quindi un bonifico ordinario. zpayr non detiene, inoltra né ha accesso al denaro in alcun momento, e non è un\'istituzione di pagamento, un\'istituzione di moneta elettronica o un fornitore di servizi di pagamento.';

  @override
  String get legalBankFeesTitle =>
      'La tua banca può comunque addebitare commissioni';

  @override
  String get legalBankFeesBody =>
      'A differenza delle reti di carte o dei fornitori di pagamento (Stripe, PayPal, SumUp...), zpayr non trattiene mai una percentuale del pagamento. Tuttavia, la banca mittente e/o destinataria può applicare le proprie commissioni di bonifico, commissioni di cambio valuta o tempi minimi di elaborazione, specialmente per bonifici transfrontalieri o extra-SEPA. Verifica il listino della tua banca; zpayr non ha visibilità né controllo su tali addebiti. Ricevere bonifici SEPA è di solito gratuito sui conti personali. I conti aziendali prevedono spesso un costo per operazione, anche per gli accrediti. Molte banche non consentono l\'uso professionale di un conto personale. Verifica tariffe e condizioni della tua banca.';

  @override
  String get legalUserResponsibilityTitle =>
      'Sei responsabile di ciò che inserisci';

  @override
  String get legalUserResponsibilityBody =>
      'Controlla IBAN, importo e causale prima di condividere un codice. I bonifici bancari avviati in questo modo seguono le regole SEPA standard: generalmente non sono immediatamente reversibili, e i tempi/garanzie di consegna sono stabiliti dalle banche coinvolte, non da zpayr.';

  @override
  String get legalCurrencyTitle => 'Compatibilità delle valute';

  @override
  String get legalCurrencyBody =>
      'zpayr crea codici solo in EUR, perché lo standard dei codici QR di pagamento non supporta altre valute. Non tutte le app bancarie possono leggere questi codici; dipende dal paese e dalla banca.';

  @override
  String get legalDataStorageTitle => 'Dove sono archiviati i tuoi dati';

  @override
  String get legalDataStorageBody =>
      'I tuoi dati bancari sono archiviati solo su questo dispositivo, nell\'archivio sicuro del sistema operativo (Keychain / Keystore). I codici generati vengono registrati su questo dispositivo per la tua cronologia per circa 90 giorni. zpayr non gestisce server a questo scopo e non riceve questi dati. Su iOS, il tuo backup del dispositivo può includerli.';

  @override
  String get legalFreePlanTitle => 'Prezzo';

  @override
  String get legalFreePlanBody =>
      'zpayr è attualmente gratuito, per uso privato e professionale, senza limiti al numero di codici. Se in futuro verranno introdotte funzioni a pagamento, sarai informato prima e nulla verrà addebitato senza il tuo consenso.';

  @override
  String get transactionsEmptyTitle => 'Ancora nessun codice';

  @override
  String get transactionsEmptySubtitle =>
      'I codici di pagamento generati appariranno qui.';

  @override
  String get customersComingSoonTitle =>
      'La gestione dei clienti arriverà presto';

  @override
  String get customersComingSoonSubtitle =>
      'zpayr non salva ancora profili cliente: ogni codice di pagamento viene generato al momento, senza bisogno di un account da nessuna delle due parti.';

  @override
  String get paymentSheetExampleHolderName =>
      'Conto di esempio (dati di prova)';

  @override
  String get paymentSheetUsingExampleAccountHint =>
      'Nessun conto bancario configurato — questo codice userà un conto di esempio, non valido per pagamenti reali.';

  @override
  String get paymentSheetExampleWarningTitle =>
      'Dati di esempio — non è un conto reale';

  @override
  String get paymentSheetExampleWarningBody =>
      'Questo codice usa un conto di esempio e non funzionerà per pagamenti reali. Configura il tuo vero conto bancario nelle Impostazioni prima di condividere un codice.';

  @override
  String get accountSwitch => 'Cambia';

  @override
  String get accountUseForNewCodes => 'Usa per i nuovi codici';

  @override
  String get settingsAddSecondAccount => 'Aggiungi un secondo conto';

  @override
  String get settingsAddSecondAccountSubtitle =>
      'Passa dall\'uno all\'altro quando crei un codice';

  @override
  String get bankAccountRemove => 'Rimuovi conto';

  @override
  String get bankAccountRemoveConfirm =>
      'I dati bancari verranno eliminati da questo dispositivo. I codici già creati restano nella cronologia.';

  @override
  String get paymentSheetInstantHint =>
      'Suggerimento: per ricevere il denaro in pochi secondi, chi paga può scegliere «bonifico istantaneo» nella propria app bancaria. Il codice QR non può preimpostarlo.';
}
