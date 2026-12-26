import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// A glassmorphic card — frosted blur + translucent tint + hairline border.
/// Ported from the Zbilt-Zatalog design system.
class GlassmorphicCard extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final Color? backgroundColor;
  final double intensity;
  final bool enabled;

  const GlassmorphicCard({
    super.key,
    required this.child,
    this.borderRadius = 16,
    this.padding = const EdgeInsets.all(16),
    this.margin = EdgeInsets.zero,
    this.backgroundColor,
    this.intensity = 0.7,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final radius = BorderRadius.circular(borderRadius);

    if (!enabled) {
      return Container(
        margin: margin,
        decoration: BoxDecoration(
          color: backgroundColor ?? (isDark ? AppColors.surface : Colors.white),
          borderRadius: radius,
          border: Border.all(
            color: isDark ? AppColors.borderDark : AppColors.borderLight,
            width: 1,
          ),
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: Stack(
            children: [
              Padding(padding: padding, child: child),
              _TopHighlight(isDark: isDark),
            ],
          ),
        ),
      );
    }

    final blurSigma = 5.0 + (intensity * 25.0); // 5 to 30
    final opacity = 0.1 + (intensity * 0.2); // 0.1 to 0.3
    final borderAlpha = ((isDark ? 20 : 10) + intensity * (isDark ? 40 : 20))
        .round();

    return Container(
      margin: margin,
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
          child: Container(
            decoration: BoxDecoration(
              color:
                  (backgroundColor ??
                          (isDark ? AppColors.surface : Colors.white))
                      .withAlpha((opacity * 255).round()),
              borderRadius: radius,
              // Border stays a uniform color — BoxDecoration only supports a
              // borderRadius when every BorderSide matches; the "light from
              // above" highlight below is a separate overlay instead of a
              // brighter top BorderSide, specifically to avoid that.
              border: Border.all(
                color: (isDark ? Colors.white : Colors.black).withAlpha(
                  borderAlpha,
                ),
                width: 1,
              ),
            ),
            child: Stack(
              children: [
                Padding(padding: padding, child: child),
                _TopHighlight(isDark: isDark),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A hairline gradient at the very top inside a card's clipped bounds — the
/// "light catching the top edge" cue, without touching the card's own
/// (uniform) border.
class _TopHighlight extends StatelessWidget {
  const _TopHighlight({required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: IgnorePointer(
        child: Container(
          height: 1,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.transparent,
                Colors.white.withValues(alpha: isDark ? 0.22 : 0.55),
                Colors.transparent,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
