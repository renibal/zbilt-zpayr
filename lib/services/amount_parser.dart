/// Parses a typed money amount without ever guessing.
///
/// Accepts "1234", "1234,5", "1234.50" and fully grouped forms such as
/// "1.234,50" or "1,234.50". A single separator followed by three digits
/// ("1.234") is ambiguous — 1234 to a German or Spanish reader, 1.234 to a
/// parser — so it is rejected rather than silently turned into EUR 1.23.
///
/// Pure Dart; `website/js/epc.js` holds the matching JS port.
class AmountParser {
  AmountParser._();

  static final RegExp _plain = RegExp(r'^\d+(?:[.,]\d{1,2})?$');
  static final RegExp _dotGrouped = RegExp(
    r'^[1-9]\d{0,2}(?:(?:\.\d{3})+,\d{1,2}|(?:\.\d{3}){2,})$',
  );
  static final RegExp _commaGrouped = RegExp(
    r'^[1-9]\d{0,2}(?:(?:,\d{3})+\.\d{1,2}|(?:,\d{3}){2,})$',
  );

  /// Returns null if [raw] is not an unambiguous amount.
  static double? parse(String raw) {
    final text = raw.replaceAll(RegExp(r'\s'), '');
    if (_plain.hasMatch(text)) return double.parse(text.replaceAll(',', '.'));
    if (_dotGrouped.hasMatch(text)) {
      return double.parse(text.replaceAll('.', '').replaceAll(',', '.'));
    }
    if (_commaGrouped.hasMatch(text)) {
      return double.parse(text.replaceAll(',', ''));
    }
    return null;
  }
}
