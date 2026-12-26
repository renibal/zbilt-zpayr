import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import '../widgets/trust_badge.dart';
import 'main_shell.dart';

class OnboardingPage {
  const OnboardingPage({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trustLabel,
    this.trustIcon,
  });
  final IconData icon;
  final String title;
  final String subtitle;
  final String? trustLabel;
  final IconData? trustIcon;
}

/// Builds the localized onboarding page data. Exposed as a function (rather
/// than a const list) so screenshots/tests can still access the English pages
/// via `buildOnboardingPages(AppLocalizationsEn())`.
List<OnboardingPage> buildOnboardingPages(AppLocalizations l10n) => [
  OnboardingPage(
    icon: Icons.percent_rounded,
    title: l10n.onboardingPage1Title,
    subtitle: l10n.onboardingPage1Subtitle,
    trustLabel: l10n.onboardingPage1Trust,
    trustIcon: Icons.account_balance_rounded,
  ),
  OnboardingPage(
    icon: Icons.lock_outline_rounded,
    title: l10n.onboardingPage2Title,
    subtitle: l10n.onboardingPage2Subtitle,
    trustLabel: l10n.onboardingPage2Trust,
    trustIcon: Icons.verified_user_outlined,
  ),
  OnboardingPage(
    icon: Icons.qr_code_2_rounded,
    title: l10n.onboardingPage3Title,
    subtitle: l10n.onboardingPage3Subtitle,
    trustLabel: l10n.onboardingPage3Trust,
    trustIcon: Icons.phone_iphone_outlined,
  ),
  OnboardingPage(
    icon: Icons.account_balance_wallet_outlined,
    title: l10n.onboardingPage4Title,
    subtitle: l10n.onboardingPage4Subtitle,
    trustLabel: l10n.onboardingPage4Trust,
    trustIcon: Icons.account_balance_wallet_outlined,
  ),
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, this.initialPage = 0});

  /// Only meant for screenshot capture (see
  /// test/screenshot/onboarding_screenshots_test.dart) — jumps straight to a
  /// page without an animated PageView transition, so tests don't have to drive
  /// the real page-turn animation to reach page 3 or 4.
  final int initialPage;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final _controller = PageController(initialPage: widget.initialPage);
  late int _page = widget.initialPage;

  Future<void> _finish() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('zpayr.onboarding_seen', true);
    if (!mounted) return;
    Navigator.of(context)
        .pushReplacement(MaterialPageRoute(builder: (_) => const MainShell()));
  }

  void _next() {
    final pages = buildOnboardingPages(AppLocalizations.of(context));
    if (_page == pages.length - 1) {
      _finish();
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final pages = buildOnboardingPages(l10n);
    final isLast = _page == pages.length - 1;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark
          ? AppColors.background
          : AppColors.backgroundLight,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Soft navy/indigo ambient gradient — deliberately light so the
          // onboarding pages feel open and premium rather than heavy.
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0, -0.35),
                radius: 1.25,
                colors: isDark
                    ? [AppColors.surfaceElevated, AppColors.background]
                    : const [Color(0xFFDCF3EF), AppColors.backgroundLight],
              ),
            ),
          ),
          // Subtle security-pattern motif (bank-note dot grid).
          _SecurityPattern(isDark: isDark),
          SafeArea(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: TextButton(
                      onPressed: isLast ? null : _finish,
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.textSecondary,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                      ),
                      child: Text(
                        isLast ? '' : l10n.skip,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: pages.length,
                    onPageChanged: (i) => setState(() => _page = i),
                    itemBuilder: (context, i) =>
                        _OnboardingPageView(page: pages[i]),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(pages.length, (i) {
                      final active = i == _page;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 240),
                        curve: Curves.easeOutCubic,
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        width: active ? 28 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: active
                              ? AppColors.primaryLight
                              : AppColors.textMuted.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    }),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(28, 0, 28, 32),
                  child: _PrimaryButton(
                    label: isLast ? l10n.getStarted : l10n.next,
                    onTap: _next,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingPageView extends StatelessWidget {
  const _OnboardingPageView({required this.page});
  final OnboardingPage page;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Short screens get a smaller icon so the page fits without scrolling.
        final compact = constraints.maxHeight < 500;
        final verticalPadding = compact ? 8.0 : 24.0;
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: 36,
            vertical: verticalPadding,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: constraints.maxHeight - 2 * verticalPadding,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [_pageContent(context, page, compact)],
            ),
          ),
        );
      },
    );
  }

  Widget _pageContent(BuildContext context, OnboardingPage page, bool compact) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _SecureIcon(icon: page.icon, size: compact ? 80 : 128),
        SizedBox(height: compact ? 24 : 40),
        Text(
          page.title,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isDark ? Colors.white : AppColors.textPrimaryLight,
            fontSize: 30,
            fontWeight: FontWeight.w800,
            height: 1.15,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          page.subtitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.textSecondaryFor(context),
            fontSize: 16,
            height: 1.55,
          ),
        ),
        if (page.trustLabel != null) ...[
          const SizedBox(height: 24),
          TrustBadge(
            icon: page.trustIcon ?? Icons.verified_user_outlined,
            label: page.trustLabel!,
          ),
        ],
      ],
    );
  }
}

/// A frosted-glass rounded square that frames the page icon, replacing the
/// previous glowing circle with something that reads as a secure banking app.
class _SecureIcon extends StatelessWidget {
  const _SecureIcon({required this.icon, required this.size});

  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.xl),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? [AppColors.surfaceElevated, AppColors.background]
                  : const [Color(0xFFFFFFFF), Color(0xFFDCF3EF)],
            ),
            borderRadius: BorderRadius.circular(AppRadius.xl),
            border: Border.all(
              color: (isDark ? Colors.white : AppColors.primary).withValues(
                alpha: 0.14,
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.18),
                blurRadius: 40,
                offset: const Offset(0, 18),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Top highlight for the glass edge.
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 1,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        Colors.white.withValues(alpha: 0.25),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              Center(
                child: Container(
                  width: size * 0.5625,
                  height: size * 0.5625,
                  decoration: const BoxDecoration(
                    gradient: AppColors.brandGradient,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: size * 0.27, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The primary CTA for onboarding — brand gradient, glossy sheen, full width.
class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(AppRadius.md),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.20),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.md),
            onTap: onTap,
            child: Center(
              child: Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A very subtle, large-scale dot grid that evokes the security patterns on
/// bank notes or ID cards. Rendered cheaply with a single [CustomPainter].
class _SecurityPattern extends StatelessWidget {
  const _SecurityPattern({required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(
        size: Size.infinite,
        painter: _DotGridPainter(isDark: isDark),
      ),
    );
  }
}

class _DotGridPainter extends CustomPainter {
  _DotGridPainter({required this.isDark});

  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    const spacing = 56.0;
    final paint = Paint()
      ..color = AppColors.primaryLight.withValues(alpha: isDark ? 0.04 : 0.09)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final dotPaint = Paint()
      ..color = AppColors.primaryLight.withValues(alpha: isDark ? 0.05 : 0.11)
      ..style = PaintingStyle.fill;

    final cols = (size.width / spacing).ceil() + 1;
    final rows = (size.height / spacing).ceil() + 1;

    for (var y = 0; y < rows; y++) {
      for (var x = 0; x < cols; x++) {
        final dx = x * spacing;
        final dy = y * spacing;
        // Tiny cross motif.
        canvas.drawCircle(Offset(dx, dy), 1.6, dotPaint);
        canvas.drawLine(Offset(dx - 3, dy), Offset(dx + 3, dy), paint);
        canvas.drawLine(Offset(dx, dy - 3), Offset(dx, dy + 3), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
