import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import '../widgets/app_background.dart';
import '../widgets/bank_card.dart';

/// Plain-language legal/fee hints, shown from Settings and linked from the
/// QR result screen. This is guidance for the app's own users, not a
/// substitute for a lawyer-drafted Terms of Service / Privacy Policy —
/// said explicitly on screen below.
class LegalScreen extends StatelessWidget {
  const LegalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.legalTitle)),
      body: AppBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            children: [
              const _NoticeBanner(),
              const SizedBox(height: 20),
              _Section(
                icon: Icons.account_balance_outlined,
                title: l10n.legalNotProcessorTitle,
                body: l10n.legalNotProcessorBody,
              ),
              const SizedBox(height: 16),
              _Section(
                icon: Icons.percent_rounded,
                title: l10n.legalBankFeesTitle,
                body: l10n.legalBankFeesBody,
              ),
              const SizedBox(height: 16),
              _Section(
                icon: Icons.rule_outlined,
                title: l10n.legalUserResponsibilityTitle,
                body: l10n.legalUserResponsibilityBody,
              ),
              const SizedBox(height: 16),
              _Section(
                icon: Icons.euro_symbol_rounded,
                title: l10n.legalCurrencyTitle,
                body: l10n.legalCurrencyBody,
              ),
              const SizedBox(height: 16),
              _Section(
                icon: Icons.lock_outline_rounded,
                title: l10n.legalDataStorageTitle,
                body: l10n.legalDataStorageBody,
              ),
              const SizedBox(height: 16),
              _Section(
                icon: Icons.workspace_premium_outlined,
                title: l10n.legalFreePlanTitle,
                body: l10n.legalFreePlanBody,
              ),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }
}

class _NoticeBanner extends StatelessWidget {
  const _NoticeBanner();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BankCard(
      backgroundColor: AppColors.warning.withValues(alpha: 0.12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.info_outline_rounded,
            color: AppColors.warning,
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              l10n.legalNotice,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondaryFor(context),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.icon, required this.title, required this.body});

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return BankCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.secondary, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            body,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondaryFor(context),
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}
