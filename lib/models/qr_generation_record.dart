/// One logged QR generation event. Kept locally so the free-tier daily
/// counter can be enforced and so the user has a receipt trail of what they
/// generated.
///
/// This is also the natural export unit for later server-side usage billing:
/// each record already carries everything a backend would need to invoice
/// "$0.05 per code" for Pro users — see [UsageLimiterService] for the
/// n8n/automation note.
class QrGenerationRecord {
  const QrGenerationRecord({
    required this.id,
    required this.timestamp,
    required this.amount,
    required this.currency,
    required this.reference,
    this.accountSlot,
    this.ibanTail,
  });

  final String id;
  final DateTime timestamp;
  final double amount;
  final String currency;
  final String reference;

  /// Which stored account the code was for, plus the last four characters of
  /// its IBAN. Null for the example account and for older entries.
  final int? accountSlot;
  final String? ibanTail;

  Map<String, dynamic> toJson() => {
        'id': id,
        'timestamp': timestamp.toIso8601String(),
        'amount': amount,
        'currency': currency,
        'reference': reference,
        if (accountSlot != null) 'accountSlot': accountSlot,
        if (ibanTail != null) 'ibanTail': ibanTail,
      };

  factory QrGenerationRecord.fromJson(Map<String, dynamic> json) => QrGenerationRecord(
        id: json['id'] as String,
        timestamp: DateTime.parse(json['timestamp'] as String),
        amount: (json['amount'] as num).toDouble(),
        currency: json['currency'] as String,
        reference: json['reference'] as String? ?? '',
        accountSlot: json['accountSlot'] as int?,
        ibanTail: json['ibanTail'] as String?,
      );
}
