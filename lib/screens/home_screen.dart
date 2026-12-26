import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/bank_account.dart';
import '../models/qr_generation_record.dart';
import '../providers/bank_account_provider.dart';
import '../providers/usage_provider.dart';
import '../services/epc_qr_builder.dart';
import '../services/example_account.dart';
import '../services/iban_validator.dart';
import '../theme/app_colors.dart';
import '../widgets/amount_display.dart';
import '../widgets/app_background.dart';
import '../widgets/bank_card.dart';
import '../widgets/payment_qr_card.dart';
import '../widgets/zpayr_logo.dart';

/// The "Übersicht" (overview) tab — the receiving account (read-only), the
/// last generated code (rebuilt from the newest log entry so it's always
/// scannable, not just a receipt line), and the full local transaction
/// history below it, combined onto one screen (this used to be two tabs;
/// merged since they were always showing the same underlying receipt log at
/// different lengths). Code *generation* isn't on this screen at all — it's
/// reachable everywhere via [MainShell]'s docked floating scan button
/// ([PaymentSheet]), which opens as a centered card rather than living
/// inline here.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bankProvider = context.watch<BankAccountProvider>();
    // Watched so a code generated elsewhere (payment sheet) refreshes the
    // list the next time it rebuilds.
    final usage = context.watch<UsageProvider>();
    final account = bankProvider.account;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        // Left-aligned, not the theme's default centerTitle: true — this is
        // a logo+wordmark brand lockup (asymmetric content: icon then
        // text), not a plain section title. Centering it with nothing on
        // the trailing side to balance against just drifts the logo toward
        // mid-screen, which doesn't match the design reference (logo flush
        // left, matching every other screen's app bar).
        centerTitle: false,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ZpayrMark(size: 28),
            const SizedBox(width: 10),
            Text(l10n.homeAppBarTitle),
          ],
        ),
      ),
      body: AppBackground(
        child: SafeArea(
          // Not gated on bankProvider.loading: the secure-storage read it
          // waits on is effectively instant, and account.isComplete already
          // renders a correct "not set up yet" state in the meantime — no
          // need to block the whole screen behind a spinner for it.
          child: Column(
            children: [
              if (account.isComplete)
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                  child: _ReceivingCard(
                    l10n: l10n,
                    account: account,
                    onSwitch: bankProvider.canSwitch
                        ? bankProvider.switchAccount
                        : null,
                  ),
                ),
              Expanded(
                child: FutureBuilder<List<QrGenerationRecord>>(
                  future: usage.fullHistory(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    final records = snapshot.data!;
                    final lastAccount = records.isEmpty
                        ? null
                        : bankProvider.accountFor(records.first);
                    if (records.isEmpty) {
                      return _EmptyState(l10n: l10n);
                    }
                    return ListView(
                      // Extra bottom padding clears the docked floating
                      // scan button.
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 96),
                      children: [
                        if (lastAccount != null &&
                            _canRebuild(records.first, lastAccount)) ...[
                          _SectionLabel(text: l10n.homeLastCodeTitle),
                          const SizedBox(height: 8),
                          _LastCodeCard(
                            l10n: l10n,
                            record: records.first,
                            account: lastAccount,
                            showAccount: bankProvider.canSwitch,
                          ),
                          const SizedBox(height: AppSpacing.xl),
                        ],
                        _SectionLabel(text: l10n.homeRecentActivityTitle),
                        const SizedBox(height: 8),
                        for (var i = 0; i < records.length; i++) ...[
                          if (i != 0) const SizedBox(height: AppSpacing.sm2),
                          _TransactionTile(l10n: l10n, record: records[i]),
                        ],
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Log entries from before the app was EUR-only (or an account saved before
/// the SEPA check) can't be turned back into a correct code.
bool _canRebuild(QrGenerationRecord record, BankAccount account) =>
    record.currency == EpcQrBuilder.mandatedCurrency &&
    record.amount >= 0.01 &&
    (!account.isComplete || IbanValidator.isValid(account.iban));

class _ReceivingCard extends StatelessWidget {
  const _ReceivingCard({
    required this.l10n,
    required this.account,
    this.onSwitch,
  });

  final AppLocalizations l10n;
  final BankAccount account;

  /// Set when a second account is stored.
  final VoidCallback? onSwitch;

  @override
  Widget build(BuildContext context) {
    return BankCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  account.label.isNotEmpty
                      ? account.label
                      : l10n.homeReceivingAccount,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelMedium
                      ?.copyWith(color: AppColors.textMutedFor(context)),
                ),
              ),
              if (onSwitch != null)
                TextButton.icon(
                  onPressed: onSwitch,
                  icon: const Icon(Icons.swap_horiz_rounded, size: 18),
                  label: Text(l10n.accountSwitch),
                )
              else
                Icon(
                  Icons.lock_outline_rounded,
                  size: 16,
                  color: AppColors.textMutedFor(context),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.money.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.account_balance_rounded,
                  color: AppColors.money,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      account.holderName,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      account.maskedIban,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondaryFor(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        text.toUpperCase(),
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: AppColors.textMutedFor(context),
          fontWeight: FontWeight.w700,
          letterSpacing: 0.6,
        ),
      ),
    );
  }
}

/// The most recently generated code, rebuilt as a live, scannable QR (not
/// just a receipt line like [_TransactionTile] below it) from the log's
/// newest entry. [QrGenerationRecord] only stores amount/currency/reference
/// — not the payload itself — so this rebuilds it from the stored account the
/// code was made for ([BankAccountProvider.accountFor]). If that account was
/// removed or has another IBAN now, the card is not shown at all.
class _LastCodeCard extends StatelessWidget {
  const _LastCodeCard({
    required this.l10n,
    required this.record,
    required this.account,
    required this.showAccount,
  });

  final AppLocalizations l10n;
  final QrGenerationRecord record;
  final BankAccount account;

  /// Names the account under the reference, since it can differ from the
  /// active one shown at the top.
  final bool showAccount;

  @override
  Widget build(BuildContext context) {
    final buildAccount = account.isComplete
        ? account
        : ExampleAccount.build(l10n);
    final payload = EpcQrBuilder.build(
      account: buildAccount,
      amount: record.amount,
      reference: record.reference,
    );
    final label = record.reference.isNotEmpty
        ? record.reference
        : l10n.homeRecentActivityFallbackLabel;

    return BankCard(
      child: Column(
        children: [
          AmountDisplay(amount: record.amount, currency: record.currency),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondaryFor(context),
            ),
          ),
          if (showAccount && account.isComplete)
            Text(
              l10n.paymentSheetRecipientChip(
                account.label.isNotEmpty ? account.label : account.holderName,
                account.maskedIban,
              ),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondaryFor(context),
              ),
            ),
          const SizedBox(height: AppSpacing.lg),
          PaymentQrCard(
            boundaryKey: GlobalKey(),
            payload: payload,
            size: 180,
            caption: l10n.paymentSheetScanInstruction,
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.receipt_long_outlined,
              size: 40,
              color: AppColors.textMutedFor(context),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              l10n.transactionsEmptyTitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              l10n.transactionsEmptySubtitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: AppColors.textSecondaryFor(context)),
            ),
          ],
        ),
      ),
    );
  }
}

/// One generated code — a receipt trail, not a payment-status list: the app
/// has no way to know whether the customer actually paid, so this never
/// shows a success/fail indicator, just what was generated and when.
class _TransactionTile extends StatelessWidget {
  const _TransactionTile({required this.l10n, required this.record});

  final AppLocalizations l10n;
  final QrGenerationRecord record;

  static String _two(int n) => n.toString().padLeft(2, '0');

  String _formatDateTime(DateTime t) =>
      '${_two(t.day)}.${_two(t.month)}.${t.year} · ${_two(t.hour)}:${_two(t.minute)}';

  @override
  Widget build(BuildContext context) {
    final label = record.reference.isNotEmpty
        ? record.reference
        : l10n.homeRecentActivityFallbackLabel;
    return BankCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm2,
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.secondary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: const Icon(
              Icons.qr_code_2_rounded,
              size: 18,
              color: AppColors.secondary,
            ),
          ),
          const SizedBox(width: AppSpacing.sm2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w600),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  _formatDateTime(record.timestamp),
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: AppColors.textMutedFor(context)),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          AmountDisplay(
            amount: record.amount,
            currency: record.currency,
            large: false,
          ),
        ],
      ),
    );
  }
}
