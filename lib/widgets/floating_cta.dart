import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// The app's floating save/create call-to-action — a flat, brand-colored
/// [FloatingActionButton.extended] (no glow shadow), matching
/// [GradientButton]'s flat look.
///
/// Every action that saves or creates something ("Save account", "Generate
/// QR code", "Share", ...) uses this so the button stays pinned above the
/// content/keyboard instead of scrolling away with the form. Mirrors
/// [GradientButton]'s API (label / icon / loading / null-to-disable).
class FloatingCta extends StatelessWidget {
  const FloatingCta({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.loading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final disabled = onPressed == null && !loading;
    return FloatingActionButton.extended(
      onPressed: loading ? null : onPressed,
      backgroundColor: disabled
          ? AppColors.textMuted.withValues(alpha: 0.4)
          : AppColors.primary,
      foregroundColor: Colors.white,
      elevation: 0,
      highlightElevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      icon: loading
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2.4,
                color: Colors.white,
              ),
            )
          : (icon != null ? Icon(icon) : null),
      label: Text(label),
    );
  }
}
