/// A receiving bank account — entered once in Settings and treated as a
/// fixed value everywhere else in the app. Other screens can switch between
/// the stored accounts but never change their holder name, IBAN or BIC.
class BankAccount {
  const BankAccount({
    required this.holderName,
    required this.iban,
    this.bic = '',
    this.label = '',
    this.referencePrefix = '',
  });

  /// Beneficiary name as it should appear to the payer's bank (max 70 chars
  /// per the EPC069-12 / SEPA credit transfer spec).
  final String holderName;

  /// IBAN, stored without spaces, upper-case.
  final String iban;

  /// Optional BIC/SWIFT of the beneficiary bank. SEPA no longer requires it
  /// for transfers within the EU/EEA, but some banking apps still show it.
  final String bic;

  /// Optional free-text nickname shown in the app ("Freelance invoices"),
  /// never encoded into the QR code itself.
  final String label;

  /// Optional short abbreviation (e.g. "INV", "JR-") pre-filled at the start
  /// of the reference field every time a new payment code is generated —
  /// saves retyping a recurring invoice-number prefix. Unlike [holderName]/
  /// [iban]/[bic], it's not fixed: the payment sheet only uses it to seed
  /// the reference field, and the user can freely edit or remove it there
  /// per code.
  final String referencePrefix;

  bool get isComplete => holderName.trim().isNotEmpty && iban.trim().isNotEmpty;

  static const empty = BankAccount(holderName: '', iban: '', bic: '', label: '');

  BankAccount copyWith({
    String? holderName,
    String? iban,
    String? bic,
    String? label,
    String? referencePrefix,
  }) {
    return BankAccount(
      holderName: holderName ?? this.holderName,
      iban: iban ?? this.iban,
      bic: bic ?? this.bic,
      label: label ?? this.label,
      referencePrefix: referencePrefix ?? this.referencePrefix,
    );
  }

  Map<String, String> toJson() => {
        'holderName': holderName,
        'iban': iban,
        'bic': bic,
        'label': label,
        'referencePrefix': referencePrefix,
      };

  factory BankAccount.fromJson(Map<String, dynamic> json) => BankAccount(
        holderName: json['holderName'] as String? ?? '',
        iban: json['iban'] as String? ?? '',
        bic: json['bic'] as String? ?? '',
        label: json['label'] as String? ?? '',
        referencePrefix: json['referencePrefix'] as String? ?? '',
      );

  /// Last four characters, to tell which account a logged code belongs to
  /// without storing the full IBAN outside the secure storage.
  String get ibanTail {
    final clean = iban.replaceAll(' ', '');
    return clean.length <= 4 ? clean : clean.substring(clean.length - 4);
  }

  /// A masked IBAN for display, e.g. "DE89 3704 •••• •••• •• 00".
  String get maskedIban {
    final clean = iban.replaceAll(' ', '');
    if (clean.length <= 8) return clean;
    final head = clean.substring(0, 8);
    final tail = clean.substring(clean.length - 4);
    final middleGroups = ((clean.length - 12) / 4).ceil().clamp(1, 6);
    final dots = List.filled(middleGroups, '••••').join(' ');
    return '${_group(head)} $dots ${_group(tail)}';
  }

  static String _group(String value) {
    final buffer = StringBuffer();
    for (var i = 0; i < value.length; i += 4) {
      if (i > 0) buffer.write(' ');
      buffer.write(value.substring(i, (i + 4).clamp(0, value.length)));
    }
    return buffer.toString();
  }
}
