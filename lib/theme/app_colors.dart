import 'package:material_ui/material_ui.dart';

/// Color & spacing tokens for zpayr's professional banking/fintech identity.
///
/// The palette is intentionally restrained: deep navy anchors convey trust,
/// a teal accent marks interactive/scan elements, emerald signals
/// money/success, and a subtle champagne gold marks premium/Pro tiers.
/// Matches the zpayr brand mark (navy debit card, rounded teal scan frame).
class AppColors {
  // Primary brand / action (deep navy)
  static const Color primary = Color(0xFF10233F);
  static const Color primaryDark = Color(0xFF0A1830);
  static const Color primaryLight = Color(0xFF223C61);

  // Secondary accent (teal — scan/QR corner frame, active nav, links)
  static const Color secondary = Color(0xFF139A8C);

  // Semantic colors
  static const Color success = Color(0xFF10b981);
  static const Color warning = Color(0xFFf59e0b);
  static const Color error = Color(0xFFef4444);
  static const Color info = Color(0xFF3b82f6);

  // Dark theme — deep navy/slate banking surfaces
  static const Color background = Color(0xFF0b1120);
  static const Color surface = Color(0xFF101a2d);
  static const Color surfaceLight = Color(0xFF18243a);
  static const Color surfaceElevated = Color(0xFF18243a);

  // Light theme — clean paper/card surfaces
  static const Color backgroundLight = Color(0xFFf8fafc);
  static const Color surfaceLightTheme = Color(0xFFFFFFFF);
  static const Color surfaceLightSecondary = Color(0xFFF1F5F9);

  // Text colors — dark theme
  static const Color textPrimary = Color(0xFFf8fafc);
  static const Color textSecondary = Color(0xFF94a3b8);
  static const Color textMuted = Color(0xFF64748b);

  // Text colors — light theme
  static const Color textPrimaryLight = Color(0xFF10233F);
  static const Color textSecondaryLight = Color(0xFF475569);
  static const Color textMutedLight = Color(0xFF94a3b8);

  // Legacy gradient stops (kept for backwards compatibility in other widgets).
  // Prefer [brandGradient] and [moneyGradient] for new work.
  static const Color gradientViolet = Color(0xFF139A8C);
  static const Color gradientFuchsia = Color(0xFF10233F);
  static const Color gradientCyan = Color(0xFF139A8C);

  // Money/receipt accent — the green used for amounts & confirmed states.
  static const Color money = Color(0xFF10b981);
  static const Color moneyDeep = Color(0xFF059669);

  // Premium / Pro tier accent — champagne gold, used sparingly.
  static const Color gold = Color(0xFFC9A227);
  static const Color goldLight = Color(0xFFE8D48B);

  // Border colors
  static const Color borderDark = Color(0xFF2c3b54);
  static const Color borderLight = Color(0xFFe2e8f0);
  static const Color borderSubtle = Color(0xFF21314a);

  /// Primary brand gradient — used for CTAs and the app mark.
  /// Kept lighter (primary → primaryLight) for a softer, modern banking feel.
  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryLight],
  );

  /// Money/success gradient — used for confirmation and financial highlights.
  static const LinearGradient moneyGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [money, Color(0xFF14b8a6)],
  );

  /// Premium gradient — used for Pro upsells.
  static const LinearGradient premiumGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [goldLight, gold],
  );

  /// Theme-aware text color helpers. Prefer these over the bare
  /// [textPrimary]/[textSecondary]/[textMuted] constants (which are the
  /// *dark*-theme values) whenever a widget overrides `TextStyle.color`
  /// explicitly — otherwise the override stays dark-theme-colored even when
  /// the light theme is active.
  static Color textPrimaryFor(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? textPrimary
      : textPrimaryLight;
  static Color textSecondaryFor(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? textSecondary
      : textSecondaryLight;
  static Color textMutedFor(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? textMuted
      : textMutedLight;
}

class AppRadius {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double full = 9999;
}

/// Spacing scale — 4/8/12/16/20/24/32/40/48. Prefer these over hardcoded
/// gaps so padding stays consistent across screens.
class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double sm2 = 12;
  static const double md = 16;
  static const double md2 = 20;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 40;
  static const double xxxl = 48;
}
