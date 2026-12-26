import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// A clean, elevated card used across the app for the professional banking
/// look: solid surface, hairline border, and a soft shadow — no blur, no
/// translucent tint.
class BankCard extends StatelessWidget {
  const BankCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.margin = EdgeInsets.zero,
    this.backgroundColor,
    this.borderColor,
    this.elevation = 1.0,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final Color? backgroundColor;
  final Color? borderColor;
  final double elevation;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final effectiveBg = backgroundColor ??
        (isDark ? AppColors.surface : AppColors.surfaceLightTheme);
    final effectiveBorder = borderColor ??
        (isDark ? AppColors.borderSubtle : AppColors.borderLight);

    return Container(
      margin: margin,
      decoration: BoxDecoration(
        color: effectiveBg,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: effectiveBorder, width: 1),
        boxShadow: elevation <= 0
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.22 : 0.06),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}
