import 'package:material_ui/material_ui.dart';
import '../theme/app_colors.dart';

/// A small trust cue used in onboarding and other surfaces where we want to
/// reinforce security or compliance (e.g. "Bank-grade security", "SEPA").
///
/// Designed to be subtle and theme-aware so it works on both dark and light
/// backgrounds.
class TrustBadge extends StatelessWidget {
  const TrustBadge({
    super.key,
    required this.icon,
    required this.label,
    this.iconColor,
  });

  final IconData icon;
  final String label;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final effectiveIconColor = iconColor ?? AppColors.success;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: effectiveIconColor.withValues(alpha: isDark ? 0.08 : 0.08),
        border: Border.all(
          color: effectiveIconColor.withValues(alpha: isDark ? 0.18 : 0.18),
        ),
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: effectiveIconColor),
          const SizedBox(width: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: isDark ? AppColors.textSecondary : AppColors.textSecondaryLight,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}
