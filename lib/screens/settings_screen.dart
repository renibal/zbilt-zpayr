import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_localizations.dart';
import '../providers/bank_account_provider.dart';
import '../providers/locale_provider.dart';
import '../providers/theme_mode_provider.dart';
import '../theme/app_colors.dart';
import '../widgets/app_background.dart';
import '../widgets/bank_card.dart';
import 'bank_account_screen.dart';
import 'legal_screen.dart';
import 'onboarding_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const String _baseUrl = 'https://zpayr.com';
  static const String eulaUrl = '$_baseUrl/eula.html';
  static const String privacyUrl = '$_baseUrl/privacy-policy.html';

  /// The operator's own legal notice on zbilt.com, so there is one source.
  /// It exists in German, English and Spanish; other languages get English.
  static String imprintUrl(String languageCode) => switch (languageCode) {
    'de' || 'es' => 'https://www.zbilt.com/$languageCode/legal',
    _ => 'https://www.zbilt.com/legal',
  };

  Future<void> _open(BuildContext context, String url) async {
    final l10n = AppLocalizations.of(context);
    final uri = Uri.parse(url);
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.settingsCouldNotOpenUrl(url))),
      );
    }
  }

  Future<void> _replayOnboarding(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('zpayr.onboarding_seen', false);
    if (!context.mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(l10n.settingsTitle),
      ),
      body: AppBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              _SectionLabel(l10n.settingsBankAccountSection),
              const SizedBox(height: 8),
              const _AccountsSection(),
              const SizedBox(height: 24),
              _SectionLabel(l10n.settingsAppearanceSection),
              const SizedBox(height: 8),
              const _AppearanceSection(),
              const SizedBox(height: 24),
              _SectionLabel(l10n.settingsLanguageSection),
              const SizedBox(height: 8),
              const _LanguageSection(),
              const SizedBox(height: 24),
              _SectionLabel(l10n.settingsLegalSection),
              const SizedBox(height: 8),
              BankCard(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Material(
                  type: MaterialType.transparency,
                  child: Column(
                    children: [
                      _LinkTile(
                        icon: Icons.gavel_rounded,
                        title: l10n.settingsLegalFeesHints,
                        subtitle: l10n.settingsLegalFeesHintsSubtitle,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const LegalScreen(),
                          ),
                        ),
                        external: false,
                      ),
                      _divider(context),
                      _LinkTile(
                        icon: Icons.description_outlined,
                        title: l10n.settingsTermsOfUse,
                        subtitle: l10n.settingsTermsOfUseSubtitle,
                        onTap: () => _open(context, eulaUrl),
                      ),
                      _divider(context),
                      _LinkTile(
                        icon: Icons.privacy_tip_outlined,
                        title: l10n.settingsPrivacyPolicy,
                        subtitle: l10n.settingsPrivacyPolicySubtitle,
                        onTap: () => _open(context, privacyUrl),
                      ),
                      _divider(context),
                      _LinkTile(
                        icon: Icons.info_outline_rounded,
                        title: l10n.settingsImprint,
                        subtitle: l10n.settingsImprintSubtitle,
                        onTap: () => _open(
                          context,
                          imprintUrl(
                            Localizations.localeOf(context).languageCode,
                          ),
                        ),
                      ),
                      _divider(context),
                      _LinkTile(
                        icon: Icons.replay_rounded,
                        title: l10n.settingsReplayOnboarding,
                        subtitle: l10n.settingsReplayOnboardingSubtitle,
                        external: false,
                        onTap: () => _replayOnboarding(context),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Center(child: _AppVersionLabel()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _divider(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Divider(
      height: 1,
      thickness: 1,
      indent: 56,
      endIndent: 16,
      color: (isDark ? Colors.white : Colors.black).withValues(alpha: 0.06),
    );
  }
}

/// The stored accounts. With two of them, the leading radio button picks the
/// one used for new codes; tapping a row opens it for editing.
class _AccountsSection extends StatelessWidget {
  const _AccountsSection();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bank = context.watch<BankAccountProvider>();
    final used = bank.usedSlots;
    final free = [
      for (var i = 0; i < bank.accounts.length; i++)
        if (!used.contains(i)) i,
    ];

    void open(int slot) => Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => BankAccountScreen(slot: slot)),
    );

    return BankCard(
      padding: EdgeInsets.zero,
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          children: [
            for (final slot in used)
              _tile(
                context,
                leading: bank.canSwitch
                    ? IconButton(
                        tooltip: l10n.accountUseForNewCodes,
                        isSelected: slot == bank.activeSlot,
                        color: AppColors.secondary,
                        onPressed: () => bank.select(slot),
                        icon: Icon(
                          slot == bank.activeSlot
                              ? Icons.radio_button_checked_rounded
                              : Icons.radio_button_off_rounded,
                        ),
                      )
                    : const Icon(
                        Icons.account_balance_rounded,
                        color: AppColors.secondary,
                      ),
                title: bank.accounts[slot].label.isNotEmpty
                    ? bank.accounts[slot].label
                    : bank.accounts[slot].holderName,
                subtitle: bank.accounts[slot].maskedIban,
                onTap: () => open(slot),
              ),
            if (used.isEmpty)
              _tile(
                context,
                leading: const Icon(
                  Icons.account_balance_rounded,
                  color: AppColors.secondary,
                ),
                title: l10n.settingsNotSetupYet,
                subtitle: l10n.settingsAddIbanToStart,
                onTap: () => open(0),
              )
            else if (free.isNotEmpty)
              _tile(
                context,
                leading: const Icon(
                  Icons.add_rounded,
                  color: AppColors.secondary,
                ),
                title: l10n.settingsAddSecondAccount,
                subtitle: l10n.settingsAddSecondAccountSubtitle,
                onTap: () => open(free.first),
              ),
          ],
        ),
      ),
    );
  }

  Widget _tile(
    BuildContext context, {
    required Widget leading,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: SizedBox(width: 48, child: Center(child: leading)),
      title: Text(title, style: Theme.of(context).textTheme.titleMedium),
      subtitle: Text(
        subtitle,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: AppColors.textSecondaryFor(context),
        ),
      ),
      trailing: Icon(
        Icons.chevron_right_rounded,
        color: AppColors.textMutedFor(context),
      ),
      onTap: onTap,
    );
  }
}

class _AppearanceSection extends StatelessWidget {
  const _AppearanceSection();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final options = [
      (
        mode: ThemeMode.system,
        label: l10n.settingsSystemTheme,
        icon: Icons.brightness_auto_rounded,
      ),
      (
        mode: ThemeMode.light,
        label: l10n.settingsLightTheme,
        icon: Icons.light_mode_rounded,
      ),
      (
        mode: ThemeMode.dark,
        label: l10n.settingsDarkTheme,
        icon: Icons.dark_mode_rounded,
      ),
    ];

    final themeProvider = context.watch<ThemeModeProvider>();
    return BankCard(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: options
            .map(
              (option) => Expanded(
                child: _AppearanceOption(
                  label: option.label,
                  icon: option.icon,
                  selected: themeProvider.mode == option.mode,
                  onTap: () => themeProvider.setMode(option.mode),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _LanguageSection extends StatelessWidget {
  const _LanguageSection();

  static const _options = [
    ('en', 'English'),
    ('es', 'Español'),
    ('fr', 'Français'),
    ('de', 'Deutsch'),
    ('it', 'Italiano'),
    ('pt', 'Português'),
    ('nl', 'Nederlands'),
    ('pl', 'Polski'),
  ];

  @override
  Widget build(BuildContext context) {
    final localeProvider = context.watch<LocaleProvider>();
    return BankCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: localeProvider.locale.languageCode,
          isExpanded: true,
          borderRadius: BorderRadius.circular(AppRadius.md),
          icon: Icon(
            Icons.expand_more_rounded,
            color: AppColors.textMutedFor(context),
          ),
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.textPrimaryFor(context),
            fontWeight: FontWeight.w600,
          ),
          items: _options
              .map(
                (option) => DropdownMenuItem(
                  value: option.$1,
                  child: Text(option.$2),
                ),
              )
              .toList(),
          onChanged: (code) {
            if (code != null) localeProvider.setLocale(Locale(code));
          },
        ),
      ),
    );
  }
}

class _AppearanceOption extends StatelessWidget {
  const _AppearanceOption({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.md),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.secondary.withValues(alpha: 0.14)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: selected ? AppColors.secondary : Colors.transparent,
            width: 1.4,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 20,
              color: selected
                  ? AppColors.secondary
                  : AppColors.textMutedFor(context),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: selected
                    ? AppColors.secondary
                    : AppColors.textSecondaryFor(context),
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, top: 8),
      child: Text(
        text.toUpperCase(),
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: AppColors.secondary,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}

class _AppVersionLabel extends StatefulWidget {
  const _AppVersionLabel();

  @override
  State<_AppVersionLabel> createState() => _AppVersionLabelState();
}

class _AppVersionLabelState extends State<_AppVersionLabel> {
  String? _version;
  String? _buildNumber;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final info = await PackageInfo.fromPlatform();
    if (!mounted) return;
    setState(() {
      _version = info.version;
      _buildNumber = info.buildNumber;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = _version != null && _buildNumber != null
        ? l10n.settingsAppVersion(_version!, _buildNumber!)
        : l10n.settingsAppVersionFallback;
    return Text(
      text,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.bodySmall
          ?.copyWith(color: AppColors.textMutedFor(context)),
    );
  }
}

class _LinkTile extends StatelessWidget {
  const _LinkTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.external = true,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool external;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.secondary),
      title: Text(title, style: Theme.of(context).textTheme.titleMedium),
      subtitle: Text(
        subtitle,
        style: Theme.of(context).textTheme.bodySmall
            ?.copyWith(color: AppColors.textSecondaryFor(context)),
      ),
      trailing: Icon(
        external ? Icons.open_in_new_rounded : Icons.chevron_right_rounded,
        size: 18,
        color: AppColors.textMutedFor(context),
      ),
      onTap: onTap,
    );
  }
}
