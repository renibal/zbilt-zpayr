import '../models/bank_account.dart';
import 'iban_validator.dart';

/// Builds the EPC069-12 payload — the European Payments Council's standard
/// for "scan-to-pay" SEPA credit transfer QR codes (branded "GiroCode" in
/// Germany, used the same way in Austria, Belgium, the Netherlands, ...).
///
/// Any banking app that supports scan-to-pay reads this exact plain-text
/// format and pre-fills a normal SEPA transfer with it — zpayr never touches
/// the money, it only formats the text that goes into the QR code. That's
/// also why this class has zero UI/Flutter dependencies: it's a pure
/// string builder, so the identical logic can be ported as-is into a
/// headless context later (e.g. an n8n Function node or a small backend
/// service) if code generation needs to be scheduled/automated outside the
/// app — see the note in [UsageLimiterService] on why the *quota/paywall*
/// side of that is a separate problem.
class EpcQrBuilder {
  EpcQrBuilder._();

  static const int maxReferenceLength = 140;
  static const int maxNameLength = 70;

  /// The EPC standard fixes the amount currency to EUR — it's not a free
  /// text field, it's baked into the spec's amount format ("EURxx.xx").
  /// The app therefore only offers EUR: any other choice would still be
  /// paid out as the same number of euros.
  static const String mandatedCurrency = 'EUR';

  /// Throws [ArgumentError] if [account] or [amount] can't produce a valid
  /// payload — callers should validate the form first and only reach this
  /// once inputs are already known-good.
  static String build({
    required BankAccount account,
    required double amount,
    required String reference,
  }) {
    if (!account.isComplete) {
      throw ArgumentError('Bank account is missing a holder name or IBAN.');
    }
    final iban = IbanValidator.normalize(account.iban);
    if (!IbanValidator.isValid(iban)) {
      throw ArgumentError('IBAN is not a valid SEPA IBAN.');
    }
    // Compared in whole cents: 0.001 must not become "EUR0.00".
    final cents = amount.isFinite ? (amount * 100).round() : 0;
    if (cents < 1 || cents > 99999999999) {
      throw ArgumentError('Amount must be between 0.01 and 999,999,999.99.');
    }

    final name = _truncate(_singleLine(account.holderName), maxNameLength);
    final ref = _truncate(_singleLine(reference), maxReferenceLength);
    final amountField = '$mandatedCurrency${amount.toStringAsFixed(2)}';

    final lines = <String>[
      'BCD', // Service tag
      '002', // Version 2
      '1', // Character set: UTF-8
      'SCT', // Identification: SEPA Credit Transfer
      _singleLine(account.bic), // Beneficiary BIC (optional since SEPA v2)
      name, // Beneficiary name
      iban, // Beneficiary IBAN
      amountField, // Amount, EUR-denominated
      '', // Purpose code (unused)
      '', // Structured creditor reference (unused — using free-text instead)
      ref, // Unstructured remittance information (payment reference)
    ];

    // Trailing optional fields may simply be omitted per spec.
    while (lines.isNotEmpty && lines.last.isEmpty) {
      lines.removeLast();
    }
    return lines.join('\n');
  }

  /// The payload is line-based, so a line break inside a value would spill
  /// into the next field.
  static String _singleLine(String value) =>
      value.replaceAll(RegExp(r'[\s\x00-\x1F\x7F]+'), ' ').trim();

  /// Truncates by code point so a surrogate pair (emoji) is never split.
  static String _truncate(String value, int max) => value.runes.length <= max
      ? value
      : String.fromCharCodes(value.runes.take(max));
}
