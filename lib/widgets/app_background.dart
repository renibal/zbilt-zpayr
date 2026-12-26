import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// A clean, professional backdrop: a flat theme background with a very
/// subtle top-to-bottom gradient so screens don't feel completely flat,
/// without decorative glows or blur.
class AppBackground extends StatelessWidget {
  const AppBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDark
              ? [AppColors.background, AppColors.surface]
              : [AppColors.backgroundLight, AppColors.surfaceLightSecondary],
        ),
      ),
      child: child,
    );
  }
}
