/// IBAN validation: SEPA country, country-specific length and the ISO 7064
/// MOD 97-10 checksum.
class IbanValidator {
  IbanValidator._();

  static final RegExp _shape = RegExp(r'^[A-Z]{2}[0-9]{2}[A-Z0-9]{11,30}$');

  /// IBAN length per SEPA country (EPC409-09). Scan-to-pay codes start a SEPA
  /// credit transfer, so an IBAN from any other country can't be paid with one.
  static const Map<String, int> sepaIbanLengths = {
    'AD': 24, 'AL': 28, 'AT': 20, 'BE': 16, 'BG': 22, 'CH': 21, 'CY': 28,
    'CZ': 24, 'DE': 22, 'DK': 18, 'EE': 20, 'ES': 24, 'FI': 18, 'FR': 27,
    'GB': 22, 'GI': 23, 'GR': 27, 'HR': 21, 'HU': 28, 'IE': 22, 'IS': 26,
    'IT': 27, 'LI': 21, 'LT': 20, 'LU': 20, 'LV': 21, 'MC': 27, 'MD': 24,
    'ME': 22, 'MK': 19, 'MT': 31, 'NL': 18, 'NO': 15, 'PL': 28, 'PT': 25,
    'RO': 24, 'RS': 22, 'SE': 24, 'SI': 19, 'SK': 24, 'SM': 27, 'VA': 22,
  };

  /// Strips spaces and upper-cases, the canonical storage form.
  static String normalize(String raw) => raw.replaceAll(' ', '').toUpperCase();

  static bool isValid(String raw) {
    final iban = normalize(raw);
    if (!_shape.hasMatch(iban)) return false;
    if (sepaIbanLengths[iban.substring(0, 2)] != iban.length) return false;

    // Move the first 4 characters (country + check digits) to the end.
    final rearranged = iban.substring(4) + iban.substring(0, 4);

    // Letters -> numbers (A=10 ... Z=35), then a rolling mod-97 over the
    // resulting digit stream (never materialised as one giant int, since
    // IBANs can produce 40+ digit numbers).
    var remainder = 0;
    for (final char in rearranged.codeUnits) {
      final isDigit = char >= 48 && char <= 57;
      final value = isDigit ? char - 48 : (char - 65) + 10; // 'A' = 65
      if (value > 9) {
        remainder = (remainder * 10 + value ~/ 10) % 97;
        remainder = (remainder * 10 + value % 10) % 97;
      } else {
        remainder = (remainder * 10 + value) % 97;
      }
    }
    return remainder == 1;
  }

  /// Groups an IBAN into 4-character blocks for display while typing, e.g.
  /// "DE89 3704 0044 0532 0130 00".
  static String formatForDisplay(String raw) {
    final clean = normalize(raw);
    final buffer = StringBuffer();
    for (var i = 0; i < clean.length; i += 4) {
      if (i > 0) buffer.write(' ');
      buffer.write(clean.substring(i, (i + 4).clamp(0, clean.length)));
    }
    return buffer.toString();
  }
}
