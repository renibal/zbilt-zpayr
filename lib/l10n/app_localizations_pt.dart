// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'zpayr';

  @override
  String get zpayrPro => 'zpayr Pro';

  @override
  String get freePlan => 'Plano gratuito';

  @override
  String get unlimitedGenerations => 'Gerações ilimitadas';

  @override
  String get save => 'Guardar';

  @override
  String get close => 'Fechar';

  @override
  String get back => 'Voltar';

  @override
  String get next => 'Seguinte';

  @override
  String get skip => 'Saltar';

  @override
  String get getStarted => 'Começar';

  @override
  String get newCode => 'Novo';

  @override
  String get navOverview => 'Visão geral';

  @override
  String get navCustomers => 'Clientes';

  @override
  String get navMore => 'Mais';

  @override
  String get onboardingPage1Title => 'Receba pagamentos sem\ntaxas de cartão';

  @override
  String get onboardingPage1Subtitle =>
      'O zpayr transforma o seu IBAN num código QR para transferências SEPA e não retém nada. O seu banco pode cobrar pelos recebimentos, sobretudo em contas empresariais.';

  @override
  String get onboardingPage1Trust => 'Transferência bancária SEPA';

  @override
  String get onboardingPage2Title => 'Configure a sua conta\numa vez';

  @override
  String get onboardingPage2Subtitle =>
      'Adicione os seus dados bancários em Definições. Eles permanecem fixos: nada no ecrã principal pode alterá-los.';

  @override
  String get onboardingPage2Trust => 'Guardado em segurança no seu dispositivo';

  @override
  String get onboardingPage3Title => 'Gere um código\nem segundos';

  @override
  String get onboardingPage3Subtitle =>
      'Introduza valor e referência, e obtenha instantaneamente um código QR para as apps bancárias que conseguem ler códigos de pagamento SEPA.';

  @override
  String get onboardingPage3Trust => 'Para apps bancárias com leitor QR';

  @override
  String get onboardingPage4Title => 'A sua conta,\no seu controlo';

  @override
  String get onboardingPage4Subtitle =>
      'Sem conta zpayr, sem intermediários — o dinheiro vai sempre diretamente para a conta que você configura.';

  @override
  String get onboardingPage4Trust => 'Sem conta zpayr necessária';

  @override
  String get homeAppBarTitle => 'zpayr';

  @override
  String get homeSetupTitle => 'Configure a sua conta bancária';

  @override
  String get homeSetupSubtitle =>
      'Adicione o seu IBAN uma vez: permanece fixo e é utilizado para cada código gerado.';

  @override
  String get homeReceivingAccount => 'Conta receptora';

  @override
  String get homeNoBankAccountSetup => 'Nenhuma conta bancária configurada';

  @override
  String get homeNewPaymentCode => 'Novo código de pagamento';

  @override
  String get homeUnlimitedGenerationsPro => 'Gerações ilimitadas · Pro';

  @override
  String homeFreeCodesLeftToday(Object remaining, Object limit) {
    return '$remaining de $limit códigos gratuitos hoje';
  }

  @override
  String get homeLastCodeTitle => 'Gerado por último';

  @override
  String get homeRecentActivityTitle => 'Atividade recente';

  @override
  String get homeRecentActivityFallbackLabel => 'Código de pagamento';

  @override
  String get paymentSheetTitle => 'Novo código de pagamento';

  @override
  String get paymentSheetAmountLabel => 'Valor';

  @override
  String get paymentSheetAmountHint => '0,00';

  @override
  String get paymentSheetAmountRequired => 'Introduza um valor';

  @override
  String get paymentSheetAmountInvalid =>
      'Introduza o valor sem separador de milhares, p. ex. 1234,56';

  @override
  String get paymentSheetAmountTooLarge => 'O valor é demasiado elevado';

  @override
  String get paymentSheetReferenceLabel => 'Referência (opcional)';

  @override
  String get paymentSheetReferenceHint => 'ex. Fatura n.º 1042';

  @override
  String get paymentSheetGenerateQrCode => 'Gerar código QR';

  @override
  String get paymentSheetAddBankAccountFirst =>
      'Adicione primeiro a sua conta bancária em Definições.';

  @override
  String get paymentSheetPreparingCode =>
      'A preparar o seu código de transferência SEPA…';

  @override
  String get paymentSheetScanToPay => 'Digitalizar para pagar';

  @override
  String get paymentSheetToLabel => 'Para';

  @override
  String get paymentSheetAmountSummaryLabel => 'Valor';

  @override
  String get paymentSheetReferenceSummaryLabel => 'Referência';

  @override
  String get paymentSheetBankFeeDisclaimer =>
      'O seu banco pode cobrar a sua própria taxa de transferência. O zpayr não processa nem garante este pagamento: apenas pré-preenche uma transferência SEPA padrão.';

  @override
  String get paymentSheetDailyLimitTitle => 'Limite diário gratuito atingido';

  @override
  String get paymentSheetDailyLimitBody =>
      'Já utilizou os códigos gratuitos de hoje. Faça upgrade para o zpayr Pro para gerações ilimitadas, ou volte amanhã.';

  @override
  String get paymentSheetSeePro => 'Ver zpayr Pro';

  @override
  String paymentSheetRecipientChip(Object name, Object iban) {
    return 'Para $name · $iban';
  }

  @override
  String get paymentSheetNoBankAccountChip =>
      'Nenhuma conta bancária configurada';

  @override
  String get paymentSheetReadyBadge => 'Pronto para escanear';

  @override
  String get paymentSheetReadyBadgeSubtitle =>
      'O cliente já pode escanear este código.';

  @override
  String get paymentSheetScanInstruction =>
      'Escanear com uma aplicação bancária';

  @override
  String get paymentSheetDetailsToggle => 'Detalhes do pagamento';

  @override
  String get paymentSheetGeneratedAtLabel => 'Criado';

  @override
  String get paymentSheetReferenceIdLabel => 'ID de referência';

  @override
  String get bankAccountTitle => 'Conta bancária';

  @override
  String get bankAccountFixedValuesHint =>
      'Estes são valores fixos: configure-os uma vez aqui. O ecrã principal apenas permite alterar valor e referência por código.';

  @override
  String get bankAccountHolderNameLabel => 'Nome do titular da conta';

  @override
  String get bankAccountHolderNameHint => 'ex. Jordan Rivera';

  @override
  String get bankAccountHolderNameRequired => 'Introduza o nome do titular';

  @override
  String get bankAccountHolderNameHelper =>
      'Exatamente como registado no seu banco. O banco do pagador compara o nome e o IBAN e avisa se não coincidirem.';

  @override
  String get bankAccountIbanLabel => 'IBAN';

  @override
  String get bankAccountIbanHint => 'DE89 3704 0044 0532 0130 00';

  @override
  String get bankAccountIbanRequired => 'Introduza o seu IBAN';

  @override
  String get bankAccountIbanInvalid => 'Não é um IBAN válido de um país SEPA';

  @override
  String get bankAccountBicLabel => 'BIC / SWIFT (opcional)';

  @override
  String get bankAccountBicHint => 'ex. COBADEFFXXX';

  @override
  String get bankAccountNicknameLabel =>
      'Alcunha (opcional, visível apenas na app)';

  @override
  String get bankAccountNicknameHint => 'ex. Faturas freelance';

  @override
  String get bankAccountReferencePrefixLabel =>
      'Abreviatura de referência (opcional)';

  @override
  String get bankAccountReferencePrefixHint => 'ex. FAT-';

  @override
  String get bankAccountReferencePrefixHelper =>
      'Pré-preenchida no início do campo Referência sempre que gera um novo código: útil para um prefixo recorrente de número de fatura. Ainda pode editá-la ou apagá-la por código.';

  @override
  String get bankAccountSaveAccount => 'Guardar conta';

  @override
  String get bankAccountSaving => 'A guardar…';

  @override
  String get settingsTitle => 'Definições';

  @override
  String get settingsBankAccountSection => 'Conta bancária';

  @override
  String get settingsAppearanceSection => 'Aspeto';

  @override
  String get settingsSubscriptionSection => 'Subscrição e utilização';

  @override
  String get settingsLegalSection => 'Legal';

  @override
  String get settingsLanguageSection => 'Idioma';

  @override
  String get settingsFreePlanSubtitle =>
      '3 códigos gratuitos por dia · para uso privado/pessoal';

  @override
  String get settingsNotSetupYet => 'Ainda não configurada';

  @override
  String get settingsAddIbanToStart =>
      'Adicione o seu IBAN para começar a gerar códigos';

  @override
  String get settingsSystemTheme => 'Sistema';

  @override
  String get settingsLightTheme => 'Claro';

  @override
  String get settingsDarkTheme => 'Escuro';

  @override
  String get settingsRestorePurchases => 'Restaurar compras';

  @override
  String get settingsProRestored => 'zpayr Pro restaurado.';

  @override
  String get settingsNoSubscriptionFound =>
      'Nenhuma subscrição ativa encontrada.';

  @override
  String get settingsLegalFeesHints => 'Informação legal e taxas';

  @override
  String get settingsLegalFeesHintsSubtitle =>
      'Taxas bancárias, responsabilidade, o que o zpayr faz e não faz';

  @override
  String get settingsTermsOfUse => 'Termos de utilização';

  @override
  String get settingsTermsOfUseSubtitle => 'Termos de licença e uso aceitável';

  @override
  String get settingsPrivacyPolicy => 'Política de privacidade';

  @override
  String get settingsPrivacyPolicySubtitle => 'Como os seus dados são tratados';

  @override
  String get settingsImprint => 'Informação legal';

  @override
  String get settingsImprintSubtitle => 'Informação legal e contacto';

  @override
  String get settingsReplayOnboarding => 'Repetir a introdução';

  @override
  String get settingsReplayOnboardingSubtitle =>
      'Mostrar novamente o tour de boas-vindas';

  @override
  String settingsCouldNotOpenUrl(Object url) {
    return 'Não foi possível abrir $url';
  }

  @override
  String get settingsAppVersionFallback => 'zpayr · by zbilt';

  @override
  String settingsAppVersion(Object version, Object buildNumber) {
    return 'zpayr · v$version (build $buildNumber) · by zbilt';
  }

  @override
  String get settingsDebugUnlockPro => 'Depuração: desbloquear Pro';

  @override
  String get settingsDebugUnlockProSubtitle =>
      'Apenas para testes — sem efeito em compilações de lançamento.';

  @override
  String get paywallTitle => 'zpayr Pro';

  @override
  String get paywallUnlimitedTitle => 'Códigos de pagamento ilimitados';

  @override
  String get paywallOnProTitle => 'Está no zpayr Pro';

  @override
  String get paywallOnProBody =>
      'Obrigado por apoiar o zpayr. Gere tantos códigos quantos precisar.';

  @override
  String get paywallFreePlanBody =>
      'O plano gratuito inclui 3 códigos por dia, suficiente para uso ocasional. O Pro remove esse limite completamente.';

  @override
  String get paywallBenefitUnlimited => 'Códigos QR ilimitados, todos os dias';

  @override
  String get paywallBenefitNoWaiting =>
      'Sem esperar pela quota gratuita de amanhã';

  @override
  String get paywallBenefitSupport =>
      'Suporte prioritário para problemas de conta';

  @override
  String get paywallPricingNotConfigured =>
      'Os preços ainda não estão configurados. Assim que os produtos estiverem configurados no painel Adapty, aparecerão aqui com o preço mostrado pela App Store ou Play Store no checkout.';

  @override
  String get paywallRestorePurchases => 'Restaurar compras';

  @override
  String get paywallSubscriptionExplanation =>
      'O zpayr Pro é uma subscrição de taxa fixa para gerações ilimitadas. Não é faturação baseada no uso — consulte Definições → Informação legal e taxas para mais detalhes.';

  @override
  String get paywallPurchaseDidNotComplete => 'A compra não foi concluída.';

  @override
  String get legalTitle => 'Legal e taxas';

  @override
  String get legalNotice =>
      'Esta página é uma orientação geral, não aconselhamento jurídico. Consulte um advogado antes de confiar nela para o seu negócio, e revise-a de acordo com as leis aplicáveis na sua localização e na dos seus pagadores.';

  @override
  String get legalNotProcessorTitle => 'O zpayr não processa o seu pagamento';

  @override
  String get legalNotProcessorBody =>
      'O zpayr apenas formata um código QR de transferência de crédito SEPA padrão (EPC069-12, o mesmo formato utilizado pelo \"GiroCode\" e códigos QR de transferência bancária semelhantes). Ao digitalizar, a app bancária do pagador é pré-preenchida com o seu IBAN, o valor e a referência: o banco do pagador executa então uma transferência bancária normal. O zpayr nunca detém, reencaminha ou tem acesso ao dinheiro em qualquer momento, e não é uma instituição de pagamento, instituição de moeda eletrónica ou prestador de serviços de pagamento.';

  @override
  String get legalBankFeesTitle => 'O seu banco ainda pode cobrar taxas';

  @override
  String get legalBankFeesBody =>
      'Ao contrário das redes de cartões ou fornecedores de pagamento (Stripe, PayPal, SumUp...), o zpayr nunca retém uma percentagem do pagamento. No entanto, o banco remetente e/ou destinatário pode aplicar as suas próprias taxas de transferência, taxas de câmbio ou tempos mínimos de processamento, especialmente para transferências transfronteiriças ou fora do SEPA. Consulte a tabela de taxas do seu banco; o zpayr não tem visibilidade nem controlo sobre essas cobranças. Receber transferências SEPA é geralmente gratuito em contas pessoais. As contas empresariais cobram muitas vezes uma taxa por movimento, também nos recebimentos. Muitos bancos não permitem o uso profissional de uma conta pessoal. Consulte o preçário e as condições do seu banco.';

  @override
  String get legalUserResponsibilityTitle => 'É responsável pelo que introduz';

  @override
  String get legalUserResponsibilityBody =>
      'Verifique o IBAN, o valor e a referência antes de partilhar um código. As transferências bancárias iniciadas desta forma seguem as regras SEPA padrão: geralmente não são imediatamente reversíveis, e os prazos/garantias de entrega são definidos pelos bancos envolvidos, não pelo zpayr.';

  @override
  String get legalCurrencyTitle => 'Compatibilidade de moedas';

  @override
  String get legalCurrencyBody =>
      'O zpayr cria códigos apenas em EUR, porque o padrão de código QR de pagamento não suporta outra moeda. Nem todas as apps bancárias conseguem ler estes códigos; depende do país e do banco.';

  @override
  String get legalDataStorageTitle => 'Onde os seus dados são armazenados';

  @override
  String get legalDataStorageBody =>
      'Os seus dados bancários são armazenados apenas neste dispositivo, no armazenamento seguro do sistema operativo (Keychain / Keystore). Os códigos gerados são registados neste dispositivo para o seu histórico durante cerca de 90 dias. O zpayr não utiliza servidores para isso nem recebe esses dados. No iOS, a sua própria cópia de segurança do dispositivo pode incluí-los.';

  @override
  String get legalFreePlanTitle => 'Preço';

  @override
  String get legalFreePlanBody =>
      'O zpayr é atualmente gratuito, para uso privado e profissional, sem limite de códigos. Se mais tarde forem introduzidas funções pagas, será informado antes e nada será cobrado sem o seu consentimento.';

  @override
  String get transactionsEmptyTitle => 'Ainda sem códigos';

  @override
  String get transactionsEmptySubtitle =>
      'Os códigos de pagamento que você gerar aparecerão aqui.';

  @override
  String get customersComingSoonTitle => 'A gestão de clientes chega em breve';

  @override
  String get customersComingSoonSubtitle =>
      'O zpayr ainda não guarda perfis de clientes — cada código de pagamento é gerado na hora, sem necessidade de conta de nenhum dos lados.';

  @override
  String get paymentSheetExampleHolderName =>
      'Conta de exemplo (dados de teste)';

  @override
  String get paymentSheetUsingExampleAccountHint =>
      'Ainda não há uma conta bancária configurada — este código usará uma conta de exemplo, não para pagamentos reais.';

  @override
  String get paymentSheetExampleWarningTitle =>
      'Dados de exemplo — não é uma conta real';

  @override
  String get paymentSheetExampleWarningBody =>
      'Este código usa uma conta de exemplo e não funcionará para pagamentos reais. Configure sua conta bancária real em Configurações antes de compartilhar um código.';

  @override
  String get accountSwitch => 'Mudar';

  @override
  String get accountUseForNewCodes => 'Usar para novos códigos';

  @override
  String get settingsAddSecondAccount => 'Adicionar uma segunda conta';

  @override
  String get settingsAddSecondAccountSubtitle =>
      'Alterne entre ambas ao criar um código';

  @override
  String get bankAccountRemove => 'Remover conta';

  @override
  String get bankAccountRemoveConfirm =>
      'Os dados bancários serão apagados deste dispositivo. Os códigos já criados permanecem no histórico.';

  @override
  String get paymentSheetInstantHint =>
      'Dica: para receber o dinheiro em segundos, quem paga pode escolher «transferência imediata» na sua app bancária. O código QR não pode predefinir isso.';
}
