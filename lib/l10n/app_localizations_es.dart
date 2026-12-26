// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'zpayr';

  @override
  String get zpayrPro => 'zpayr Pro';

  @override
  String get freePlan => 'Plan gratuito';

  @override
  String get unlimitedGenerations => 'Generaciones ilimitadas';

  @override
  String get save => 'Guardar';

  @override
  String get close => 'Cerrar';

  @override
  String get back => 'Atrás';

  @override
  String get next => 'Siguiente';

  @override
  String get skip => 'Saltar';

  @override
  String get getStarted => 'Empezar';

  @override
  String get newCode => 'Nuevo';

  @override
  String get navOverview => 'Resumen';

  @override
  String get navCustomers => 'Clientes';

  @override
  String get navMore => 'Más';

  @override
  String get onboardingPage1Title => 'Recibe pagos sin\ncomisiones de tarjeta';

  @override
  String get onboardingPage1Subtitle =>
      'zpayr convierte tu IBAN en un código QR para transferencias SEPA, sin comisión propia. Tu banco puede cobrar por los ingresos, sobre todo en cuentas de empresa.';

  @override
  String get onboardingPage1Trust => 'Transferencia bancaria SEPA';

  @override
  String get onboardingPage2Title => 'Configura tu cuenta\nuna vez';

  @override
  String get onboardingPage2Subtitle =>
      'Añade tus datos bancarios en Ajustes. Permanecen fijos: nada en la pantalla principal puede modificarlos.';

  @override
  String get onboardingPage2Trust =>
      'Guardado de forma segura en tu dispositivo';

  @override
  String get onboardingPage3Title => 'Genera un código\nen segundos';

  @override
  String get onboardingPage3Subtitle =>
      'Introduce importe y concepto, y obtén al instante un código QR para las apps bancarias que pueden escanear códigos de pago SEPA.';

  @override
  String get onboardingPage3Trust => 'Para apps bancarias con escáner QR';

  @override
  String get onboardingPage4Title => 'Tu cuenta,\ntu control';

  @override
  String get onboardingPage4Subtitle =>
      'Sin cuenta de zpayr, sin intermediarios — el dinero va siempre directamente a la cuenta que tú configures.';

  @override
  String get onboardingPage4Trust => 'Sin cuenta de zpayr';

  @override
  String get homeAppBarTitle => 'zpayr';

  @override
  String get homeSetupTitle => 'Configura tu cuenta bancaria';

  @override
  String get homeSetupSubtitle =>
      'Añade tu IBAN una vez: permanece fijo y se usa para cada código que generes.';

  @override
  String get homeReceivingAccount => 'Cuenta receptora';

  @override
  String get homeNoBankAccountSetup => 'Aún no hay cuenta bancaria';

  @override
  String get homeNewPaymentCode => 'Nuevo código de pago';

  @override
  String get homeUnlimitedGenerationsPro => 'Generaciones ilimitadas · Pro';

  @override
  String homeFreeCodesLeftToday(Object remaining, Object limit) {
    return '$remaining de $limit códigos gratis hoy';
  }

  @override
  String get homeLastCodeTitle => 'Generado por última vez';

  @override
  String get homeRecentActivityTitle => 'Actividad reciente';

  @override
  String get homeRecentActivityFallbackLabel => 'Código de pago';

  @override
  String get paymentSheetTitle => 'Nuevo código de pago';

  @override
  String get paymentSheetAmountLabel => 'Importe';

  @override
  String get paymentSheetAmountHint => '0,00';

  @override
  String get paymentSheetAmountRequired => 'Introduce un importe';

  @override
  String get paymentSheetAmountInvalid =>
      'Introduce el importe sin separador de miles, p. ej. 1234,56';

  @override
  String get paymentSheetAmountTooLarge => 'El importe es demasiado alto';

  @override
  String get paymentSheetReferenceLabel => 'Concepto (opcional)';

  @override
  String get paymentSheetReferenceHint => 'p. ej. Factura nº 1042';

  @override
  String get paymentSheetGenerateQrCode => 'Generar código QR';

  @override
  String get paymentSheetAddBankAccountFirst =>
      'Primero añade tu cuenta bancaria en Ajustes.';

  @override
  String get paymentSheetPreparingCode =>
      'Preparando tu código de transferencia SEPA…';

  @override
  String get paymentSheetScanToPay => 'Escanea para pagar';

  @override
  String get paymentSheetToLabel => 'Para';

  @override
  String get paymentSheetAmountSummaryLabel => 'Importe';

  @override
  String get paymentSheetReferenceSummaryLabel => 'Concepto';

  @override
  String get paymentSheetBankFeeDisclaimer =>
      'Tu banco puede cobrar su propia comisión por transferencia. zpayr no procesa ni garantiza este pago: solo precumplimenta una transferencia SEPA estándar.';

  @override
  String get paymentSheetDailyLimitTitle => 'Límite diario gratuito alcanzado';

  @override
  String get paymentSheetDailyLimitBody =>
      'Has usado los códigos gratis de hoy. Mejora a zpayr Pro para generaciones ilimitadas, o vuelve mañana.';

  @override
  String get paymentSheetSeePro => 'Ver zpayr Pro';

  @override
  String paymentSheetRecipientChip(Object name, Object iban) {
    return 'Para $name · $iban';
  }

  @override
  String get paymentSheetNoBankAccountChip =>
      'No hay cuenta bancaria configurada';

  @override
  String get paymentSheetReadyBadge => 'Listo para escanear';

  @override
  String get paymentSheetReadyBadgeSubtitle =>
      'El cliente ya puede escanear este código.';

  @override
  String get paymentSheetScanInstruction => 'Escanear con una app bancaria';

  @override
  String get paymentSheetDetailsToggle => 'Detalles del pago';

  @override
  String get paymentSheetGeneratedAtLabel => 'Creado';

  @override
  String get paymentSheetReferenceIdLabel => 'ID de referencia';

  @override
  String get bankAccountTitle => 'Cuenta bancaria';

  @override
  String get bankAccountFixedValuesHint =>
      'Estos valores son fijos: configúralos una vez aquí. La pantalla principal solo permite cambiar importe y concepto por código.';

  @override
  String get bankAccountHolderNameLabel => 'Nombre del titular de la cuenta';

  @override
  String get bankAccountHolderNameHint => 'p. ej. Jordan Rivera';

  @override
  String get bankAccountHolderNameRequired => 'Introduce el nombre del titular';

  @override
  String get bankAccountHolderNameHelper =>
      'Exactamente como consta en tu banco. El banco del pagador compara nombre e IBAN y avisa si no coinciden.';

  @override
  String get bankAccountIbanLabel => 'IBAN';

  @override
  String get bankAccountIbanHint => 'DE89 3704 0044 0532 0130 00';

  @override
  String get bankAccountIbanRequired => 'Introduce tu IBAN';

  @override
  String get bankAccountIbanInvalid => 'No es un IBAN válido de un país SEPA';

  @override
  String get bankAccountBicLabel => 'BIC / SWIFT (opcional)';

  @override
  String get bankAccountBicHint => 'p. ej. COBADEFFXXX';

  @override
  String get bankAccountNicknameLabel =>
      'Alias (opcional, solo se muestra en la app)';

  @override
  String get bankAccountNicknameHint => 'p. ej. Facturas freelance';

  @override
  String get bankAccountReferencePrefixLabel =>
      'Abreviatura de concepto (opcional)';

  @override
  String get bankAccountReferencePrefixHint => 'p. ej. FAC-';

  @override
  String get bankAccountReferencePrefixHelper =>
      'Se precumplimenta al inicio del campo de concepto cada vez que generas un código: útil para un prefijo recurrente de número de factura. Aún puedes editarlo o borrarlo por código.';

  @override
  String get bankAccountSaveAccount => 'Guardar cuenta';

  @override
  String get bankAccountSaving => 'Guardando…';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsBankAccountSection => 'Cuenta bancaria';

  @override
  String get settingsAppearanceSection => 'Apariencia';

  @override
  String get settingsSubscriptionSection => 'Suscripción y uso';

  @override
  String get settingsLegalSection => 'Legal';

  @override
  String get settingsLanguageSection => 'Idioma';

  @override
  String get settingsFreePlanSubtitle =>
      '3 códigos gratis al día · para uso privado/personal';

  @override
  String get settingsNotSetupYet => 'Aún no configurada';

  @override
  String get settingsAddIbanToStart =>
      'Añade tu IBAN para empezar a generar códigos';

  @override
  String get settingsSystemTheme => 'Sistema';

  @override
  String get settingsLightTheme => 'Claro';

  @override
  String get settingsDarkTheme => 'Oscuro';

  @override
  String get settingsRestorePurchases => 'Restaurar compras';

  @override
  String get settingsProRestored => 'zpayr Pro restaurado.';

  @override
  String get settingsNoSubscriptionFound =>
      'No se encontró una suscripción activa.';

  @override
  String get settingsLegalFeesHints => 'Avisos legales y de comisiones';

  @override
  String get settingsLegalFeesHintsSubtitle =>
      'Comisiones bancarias, responsabilidad, qué hace y qué no hace zpayr';

  @override
  String get settingsTermsOfUse => 'Términos de uso';

  @override
  String get settingsTermsOfUseSubtitle => 'Licencia y uso aceptable';

  @override
  String get settingsPrivacyPolicy => 'Política de privacidad';

  @override
  String get settingsPrivacyPolicySubtitle => 'Cómo se gestionan tus datos';

  @override
  String get settingsImprint => 'Aviso legal';

  @override
  String get settingsImprintSubtitle => 'Información legal y contacto';

  @override
  String get settingsReplayOnboarding => 'Repetir la introducción';

  @override
  String get settingsReplayOnboardingSubtitle =>
      'Muestra el recorrido de bienvenida de nuevo';

  @override
  String settingsCouldNotOpenUrl(Object url) {
    return 'No se pudo abrir $url';
  }

  @override
  String get settingsAppVersionFallback => 'zpayr · by zbilt';

  @override
  String settingsAppVersion(Object version, Object buildNumber) {
    return 'zpayr · v$version (compilación $buildNumber) · by zbilt';
  }

  @override
  String get settingsDebugUnlockPro => 'Depuración: desbloquear Pro';

  @override
  String get settingsDebugUnlockProSubtitle =>
      'Solo para pruebas — sin efecto en compilaciones de lanzamiento.';

  @override
  String get paywallTitle => 'zpayr Pro';

  @override
  String get paywallUnlimitedTitle => 'Códigos de pago ilimitados';

  @override
  String get paywallOnProTitle => 'Tienes zpayr Pro';

  @override
  String get paywallOnProBody =>
      'Gracias por apoyar a zpayr. Genera todos los códigos que necesites.';

  @override
  String get paywallFreePlanBody =>
      'El plan gratuito incluye 3 códigos al día, suficiente para uso ocasional. Pro elimina ese límite por completo.';

  @override
  String get paywallBenefitUnlimited => 'Códigos QR ilimitados, cada día';

  @override
  String get paywallBenefitNoWaiting =>
      'Sin esperar a la cuota gratis de mañana';

  @override
  String get paywallBenefitSupport =>
      'Soporte prioritario para problemas de cuenta';

  @override
  String get paywallPricingNotConfigured =>
      'Los precios aún no están configurados. Cuando configures los productos en el panel de Adapty, aparecerán aquí con el precio mostrado por App Store o Play Store al pagar.';

  @override
  String get paywallRestorePurchases => 'Restaurar compras';

  @override
  String get paywallSubscriptionExplanation =>
      'zpayr Pro es una suscripción de tarifa plana para generaciones ilimitadas. No es facturación por uso: consulta Ajustes → Avisos legales y de comisiones para más detalles.';

  @override
  String get paywallPurchaseDidNotComplete => 'La compra no se completó.';

  @override
  String get legalTitle => 'Legal y comisiones';

  @override
  String get legalNotice =>
      'Esta página es orientación general, no asesoramiento legal. Consulta a un abogado antes de confiar en ella para tu negocio, y revísala según las leyes aplicables donde tú y tus pagadores estéis.';

  @override
  String get legalNotProcessorTitle => 'zpayr no procesa tu pago';

  @override
  String get legalNotProcessorBody =>
      'zpayr solo formatea un código QR de transferencia de crédito SEPA estándar (EPC069-12, el mismo formato usado por \"GiroCode\" y códigos QR de transferencia bancaria similares). Al escanearlo, se precumplimenta la app bancaria del pagador con tu IBAN, el importe y el concepto; el banco del pagador ejecuta entonces una transferencia ordinaria. zpayr nunca retiene, reenvía ni tiene acceso al dinero en ningún momento, y no es una institución de pago, institución de dinero electrónico ni proveedor de servicios de pago.';

  @override
  String get legalBankFeesTitle => 'Tu banco aún puede cobrar comisiones';

  @override
  String get legalBankFeesBody =>
      'A diferencia de las redes de tarjetas o proveedores de pago (Stripe, PayPal, SumUp...), zpayr nunca cobra un porcentaje del pago. Sin embargo, el banco emisor y/o receptor pueden aplicar sus propias comisiones de transferencia, cargos por cambio de divisas o tiempos mínimos de procesamiento, especialmente para transferencias transfronterizas o fuera de SEPA. Consulta la tarifa de tu banco; zpayr no tiene visibilidad ni control sobre esos cargos. Recibir transferencias SEPA suele ser gratis en las cuentas personales. Las cuentas de empresa cobran a menudo una comisión por movimiento, también por los cobros. Muchos bancos no permiten el uso comercial de una cuenta personal. Consulta las tarifas y condiciones de tu banco.';

  @override
  String get legalUserResponsibilityTitle =>
      'Eres responsable de lo que introduces';

  @override
  String get legalUserResponsibilityBody =>
      'Revisa el IBAN, el importe y el concepto antes de compartir un código. Las transferencias bancarias iniciadas de este modo siguen las reglas SEPA estándar: generalmente no son reversibles al instante, y los tiempos/garantías de entrega los fijan los bancos implicados, no zpayr.';

  @override
  String get legalCurrencyTitle => 'Compatibilidad de monedas';

  @override
  String get legalCurrencyBody =>
      'zpayr solo crea códigos en EUR, porque el estándar de código QR de pago no admite otra moneda. No todas las apps bancarias pueden leer estos códigos; depende del país y del banco.';

  @override
  String get legalDataStorageTitle => 'Dónde se almacenan tus datos';

  @override
  String get legalDataStorageBody =>
      'Los datos de tu cuenta bancaria se guardan solo en este dispositivo, en el almacén seguro del sistema operativo (Keychain / Keystore). Los códigos generados se registran en este dispositivo para tu historial durante unos 90 días. zpayr no utiliza servidores para ello ni recibe esos datos. En iOS, tu propia copia de seguridad del dispositivo puede incluirlos.';

  @override
  String get legalFreePlanTitle => 'Precio';

  @override
  String get legalFreePlanBody =>
      'zpayr es actualmente gratuito, para uso privado y profesional, sin límite de códigos. Si más adelante se añaden funciones de pago, se te informará antes y no se cobrará nada sin tu consentimiento.';

  @override
  String get transactionsEmptyTitle => 'Aún no hay códigos';

  @override
  String get transactionsEmptySubtitle =>
      'Los códigos de pago que generes aparecerán aquí.';

  @override
  String get customersComingSoonTitle =>
      'La gestión de clientes llegará pronto';

  @override
  String get customersComingSoonSubtitle =>
      'zpayr todavía no guarda perfiles de clientes: cada código de pago se genera al momento, sin necesidad de cuenta en ningún lado.';

  @override
  String get paymentSheetExampleHolderName =>
      'Cuenta de ejemplo (datos de prueba)';

  @override
  String get paymentSheetUsingExampleAccountHint =>
      'Aún no hay una cuenta bancaria configurada: este código usará una cuenta de ejemplo, no válida para pagos reales.';

  @override
  String get paymentSheetExampleWarningTitle =>
      'Datos de ejemplo — no es una cuenta real';

  @override
  String get paymentSheetExampleWarningBody =>
      'Este código usa una cuenta de ejemplo y no funcionará para pagos reales. Configura tu cuenta bancaria real en Ajustes antes de compartir un código.';

  @override
  String get accountSwitch => 'Cambiar';

  @override
  String get accountUseForNewCodes => 'Usar para códigos nuevos';

  @override
  String get settingsAddSecondAccount => 'Añadir una segunda cuenta';

  @override
  String get settingsAddSecondAccountSubtitle =>
      'Cambia entre ambas al crear un código';

  @override
  String get bankAccountRemove => 'Eliminar cuenta';

  @override
  String get bankAccountRemoveConfirm =>
      'Los datos bancarios se borrarán de este dispositivo. Los códigos ya creados permanecen en el historial.';

  @override
  String get paymentSheetInstantHint =>
      'Consejo: para recibir el dinero en segundos, quien paga puede elegir «transferencia inmediata» en su app bancaria. El código QR no puede fijarlo.';
}
