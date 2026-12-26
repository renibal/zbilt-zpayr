import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// The single most important number on screen: the payment amount. Used
/// wherever an amount needs to read as the dominant element (payment sheet
/// result, and the amount field's live-format echo), per the app's "amount
/// first" visual hierarchy.
class AmountDisplay extends StatelessWidget {
  const AmountDisplay({
    super.key,
    required this.amount,
    required this.currency,
    this.large = true,
    this.color,
  });

  final double amount;
  final String currency;
  final bool large;
  final Color? color;

  static const _currencySymbols = {
    'EUR': '€',
    'USD': '\$',
    'GBP': '£',
    'CHF': 'CHF',
  };

  @override
  Widget build(BuildContext context) {
    final symbol = _currencySymbols[currency] ?? currency;
    final formatted = amount.toStringAsFixed(2).replaceAll('.', ',');
    final effectiveColor = color ?? AppColors.textPrimaryFor(context);
    return Text(
      '$formatted $symbol',
      style: TextStyle(
        fontFamily: Theme.of(context).textTheme.headlineSmall?.fontFamily,
        fontSize: large ? 44 : 28,
        fontWeight: FontWeight.w800,
        letterSpacing: -1.0,
        height: 1.05,
        color: effectiveColor,
      ),
    );
  }
}
