import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/bank_account.dart';
import '../providers/bank_account_provider.dart';
import '../providers/subscription_provider.dart';
import '../providers/usage_provider.dart';
import '../services/amount_parser.dart';
import '../services/epc_qr_builder.dart';
import '../services/example_account.dart';
import '../services/iban_validator.dart';
import '../theme/app_colors.dart';
import '../widgets/amount_display.dart';
import '../widgets/floating_cta.dart';
import '../widgets/fly_from_rect_route.dart';
import '../widgets/payment_qr_card.dart';
import '../widgets/status_badge.dart';
import '../widgets/top_glass_snackbar.dart';
import 'legal_screen.dart';
import 'paywall_screen.dart';

enum _Stage { form, generating, result, limitReached }

/// The "flying" mask: amount and reference — the only values a
/// user can change per code. Pushed via [FlyFromRectRoute] so it visually
/// expands out of the button that opened it.
class PaymentSheet extends StatefulWidget {
  const PaymentSheet({super.key});

  /// Opens the sheet flying out of [sourceKey] — the docked floating scan
  /// button in [MainShell], the only entry point into code generation.
  ///
  /// No account check here: if no bank account is set up yet, the sheet
  /// itself falls back to an example account for that one code (see
  /// [_PaymentSheetState._submit]) rather than blocking the whole flow, so
  /// a first-time user can still try scan-to-pay end to end.
  static void open(BuildContext context, GlobalKey sourceKey) {
    Navigator.of(context).push(
      FlyFromRectRoute<void>(
        sourceKey: sourceKey,
        builder: (_) => const PaymentSheet(),
      ),
    );
  }

  @override
  State<PaymentSheet> createState() => _PaymentSheetState();
}

class _PaymentSheetState extends State<PaymentSheet> {
  final _formKey = GlobalKey<FormState>();
  final _amountCtrl = TextEditingController();
  final _referenceCtrl = TextEditingController();
  final _qrBoundaryKey = GlobalKey();
  _Stage _stage = _Stage.form;
  String? _payload;
  double _lastAmount = 0;
  String _lastReference = '';
  String _refId = '';
  DateTime? _generatedAt;
  bool _detailsExpanded = false;

  /// The account actually embedded in the last generated code — the real
  /// stored account, or [ExampleAccount.build] when none is set up yet.
  /// Recorded separately from [BankAccountProvider] so the result stage
  /// always shows what the QR actually contains, even if the real account
  /// changes (or gets set up) while this result is still on screen.
  BankAccount? _usedAccount;
  bool _usedExampleAccount = false;

  @override
  void initState() {
    super.initState();
    // Seed the reference field with the account's saved abbreviation (e.g.
    // "INV-"), if any — the user can still edit or clear it before
    // generating. Read once here rather than watched, since the sheet is a
    // single-use form and shouldn't overwrite what the user typed if the
    // account changes while it's open.
    final prefix = context.read<BankAccountProvider>().account.referencePrefix;
    if (prefix.isNotEmpty) {
      _referenceCtrl.text = prefix;
      _referenceCtrl.selection = TextSelection.collapsed(offset: prefix.length);
    }
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _referenceCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final isPro = context.read<SubscriptionProvider>().isPro;
    final usage = context.read<UsageProvider>();
    final canGenerate = await usage.canGenerate(isPro: isPro);
    if (!canGenerate) {
      setState(() => _stage = _Stage.limitReached);
      return;
    }
    if (!mounted) return;

    final l10n = AppLocalizations.of(context);
    final bank = context.read<BankAccountProvider>();
    final savedAccount = bank.account;
    final slot = bank.activeSlot;
    final usedExample = !savedAccount.isComplete;
    final account = usedExample ? ExampleAccount.build(l10n) : savedAccount;
    // An account saved before the SEPA check existed may no longer be valid.
    if (!IbanValidator.isValid(account.iban)) {
      TopGlassSnackbar.showWarning(
        context,
        title: l10n.bankAccountTitle,
        message: l10n.bankAccountIbanInvalid,
      );
      return;
    }
    final amount = AmountParser.parse(_amountCtrl.text)!;
    final reference = _referenceCtrl.text.trim();

    setState(() => _stage = _Stage.generating);
    await Future.delayed(const Duration(milliseconds: 420));

    final payload = EpcQrBuilder.build(
      account: account,
      amount: amount,
      reference: reference,
    );
    final record = await usage.recordGeneration(
      amount: amount,
      currency: EpcQrBuilder.mandatedCurrency,
      reference: reference,
      accountSlot: usedExample ? null : slot,
      ibanTail: usedExample ? null : account.ibanTail,
    );

    if (!mounted) return;
    setState(() {
      _payload = payload;
      _lastAmount = amount;
      _lastReference = reference;
      _refId = record.id.replaceAll('-', '').substring(0, 8).toUpperCase();
      _generatedAt = record.timestamp;
      _detailsExpanded = false;
      _usedAccount = account;
      _usedExampleAccount = usedExample;
      _stage = _Stage.result;
    });

    if (usedExample) await ExampleAccount.maybeWarn(context, l10n);
  }

  /// Switches to the other stored account. The prefilled abbreviation belongs
  /// to the account, so it changes too — unless the user already typed
  /// something of their own.
  void _switchAccount() {
    final bank = context.read<BankAccountProvider>();
    final untouched = _referenceCtrl.text == bank.account.referencePrefix;
    bank.switchAccount();
    if (untouched) _referenceCtrl.text = bank.account.referencePrefix;
  }

  void _resetToForm() {
    setState(() {
      _stage = _Stage.form;
      _payload = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    // A centered floating card, not a bottom sheet: the padding still
    // tracks the keyboard (shrinking the area Center has to work with,
    // which shifts the card up) without anchoring the card itself to the
    // bottom edge.
    return Center(
      child: AnimatedPadding(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + bottomInset),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: screenHeight * 0.85,
            maxWidth: 480,
          ),
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 40,
                  offset: const Offset(0, 16),
                ),
              ],
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 680),
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 260),
                            child: switch (_stage) {
                              _Stage.form => _buildForm(context),
                              _Stage.generating => _buildGenerating(context),
                              _Stage.result => _buildResult(context),
                              _Stage.limitReached => _buildLimitReached(
                                context,
                              ),
                            },
                          ),
                        ),
                      ),
                    ),
                    // The stage's primary action floats pinned under the
                    // scrollable content — it never scrolls away, and stays
                    // above the keyboard via the sheet's AnimatedPadding.
                    const SizedBox(height: AppSpacing.md),
                    Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 680),
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 260),
                          child: _buildStageAction(context),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// The floating primary action for the current stage, pinned under the
  /// scrollable content: "Generate QR code" (form), nothing (generating),
  /// "New" (result), "See zpayr Pro" + "Back" (limit).
  Widget _buildStageAction(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final account = context.watch<BankAccountProvider>().account;
    return switch (_stage) {
      _Stage.form => Column(
          key: const ValueKey('action-form'),
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            FloatingCta(
              label: l10n.paymentSheetGenerateQrCode,
              icon: Icons.qr_code_2_rounded,
              onPressed: _submit,
            ),
            if (!account.isComplete) ...[
              const SizedBox(height: 8),
              Text(
                l10n.paymentSheetUsingExampleAccountHint,
                textAlign: TextAlign.end,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppColors.warning),
              ),
            ],
          ],
        ),
      _Stage.generating => const SizedBox.shrink(
          key: ValueKey('action-generating'),
        ),
      // Sole action once Share was removed — promoted to the same
      // full-width primary style the form stage's generate button uses,
      // rather than staying the secondary OutlinedButton it was when it
      // shared the row with Share.
      _Stage.result => FloatingCta(
          key: const ValueKey('action-result'),
          label: l10n.newCode,
          icon: Icons.refresh_rounded,
          onPressed: _resetToForm,
        ),
      _Stage.limitReached => Row(
          key: const ValueKey('action-limit'),
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(onPressed: _resetToForm, child: Text(l10n.back)),
            Flexible(
              child: FloatingCta(
                label: l10n.paymentSheetSeePro,
                icon: Icons.workspace_premium_rounded,
                onPressed: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const PaywallScreen()),
                  );
                },
              ),
            ),
          ],
        ),
    };
  }

  Widget _buildForm(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bank = context.watch<BankAccountProvider>();
    return SingleChildScrollView(
      key: const ValueKey('form'),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.paymentSheetTitle,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
            _RecipientChip(
              l10n: l10n,
              account: bank.account,
              onSwitch: bank.canSwitch ? _switchAccount : null,
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _amountCtrl,
              autofocus: true,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              // Digits and separators only; [AmountParser] decides whether
              // the result is an unambiguous amount.
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
              ],
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.6,
                color: AppColors.textPrimaryFor(context),
              ),
              decoration: InputDecoration(
                labelText: l10n.paymentSheetAmountLabel,
                hintText: l10n.paymentSheetAmountHint,
                suffixText: EpcQrBuilder.mandatedCurrency,
                errorMaxLines: 3,
              ),
              validator: (v) {
                if ((v ?? '').trim().isEmpty) {
                  return l10n.paymentSheetAmountRequired;
                }
                final parsed = AmountParser.parse(v!);
                if (parsed == null) return l10n.paymentSheetAmountInvalid;
                if (parsed < 0.01) return l10n.paymentSheetAmountRequired;
                if (parsed > 999999999.99) {
                  return l10n.paymentSheetAmountTooLarge;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _referenceCtrl,
              maxLength: EpcQrBuilder.maxReferenceLength,
              maxLines: 2,
              keyboardType: TextInputType.text,
              inputFormatters: [
                FilteringTextInputFormatter.singleLineFormatter,
              ],
              decoration: InputDecoration(
                labelText: l10n.paymentSheetReferenceLabel,
                hintText: l10n.paymentSheetReferenceHint,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGenerating(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SizedBox(
      key: const ValueKey('generating'),
      height: 280,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 56,
              height: 56,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const CircularProgressIndicator(strokeWidth: 2.5),
                  Icon(
                    Icons.qr_code_2_rounded,
                    size: 22,
                    color: AppColors.textMutedFor(context),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              l10n.paymentSheetPreparingCode,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: AppColors.textSecondaryFor(context)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLimitReached(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      key: const ValueKey('limit'),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.paymentSheetDailyLimitTitle,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.close_rounded),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          l10n.paymentSheetDailyLimitBody,
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: AppColors.textSecondaryFor(context)),
        ),
      ],
    );
  }

  Widget _buildResult(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // The account actually embedded in this QR — the real stored account,
    // or the example fallback used when none was set up yet — not a fresh
    // read of the provider, which could since have changed.
    final account = _usedAccount!;
    final payload = _payload!;

    final qr = PaymentQrCard(
      boundaryKey: _qrBoundaryKey,
      payload: payload,
      caption: l10n.paymentSheetScanInstruction,
    );
    final info = _ResultInfo(
      l10n: l10n,
      account: account,
      usedExampleAccount: _usedExampleAccount,
      amount: _lastAmount,
      currency: EpcQrBuilder.mandatedCurrency,
      reference: _lastReference,
      refId: _refId,
      generatedAt: _generatedAt,
      detailsExpanded: _detailsExpanded,
      onToggleDetails: () =>
          setState(() => _detailsExpanded = !_detailsExpanded),
    );
    final disclaimer = InkWell(
      onTap: () =>
          Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => const LegalScreen())),
      child: Row(
        children: [
          Icon(
            Icons.info_outline_rounded,
            size: 16,
            color: AppColors.textMutedFor(context),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              l10n.paymentSheetBankFeeDisclaimer,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: AppColors.textMutedFor(context)),
            ),
          ),
        ],
      ),
    );

    return SingleChildScrollView(
      key: const ValueKey('result'),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.paymentSheetScanToPay,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close_rounded),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 520;
              if (isWide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    qr,
                    const SizedBox(width: AppSpacing.xl),
                    Expanded(child: info),
                  ],
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(child: qr),
                  const SizedBox(height: AppSpacing.lg),
                  info,
                ],
              );
            },
          ),
          const SizedBox(height: AppSpacing.md2),
          // The EPC standard has no field for instant transfers (its only
          // identification code is "SCT"), so all we can do is tell people.
          Text(
            l10n.paymentSheetInstantHint,
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: AppColors.textSecondaryFor(context)),
          ),
          const SizedBox(height: AppSpacing.sm2),
          disclaimer,
        ],
      ),
    );
  }
}

class _RecipientChip extends StatelessWidget {
  const _RecipientChip({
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
    return Container(
      margin: const EdgeInsets.only(top: 4),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.secondary.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.lock_outline_rounded,
            size: 14,
            color: AppColors.secondary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              account.isComplete
                  ? l10n.paymentSheetRecipientChip(
                      // With two accounts the nickname tells them apart.
                      onSwitch != null && account.label.isNotEmpty
                          ? account.label
                          : account.holderName,
                      account.maskedIban,
                    )
                  : l10n.paymentSheetNoBankAccountChip,
              maxLines: onSwitch != null ? 2 : 1,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: AppColors.secondary),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (onSwitch != null)
            TextButton.icon(
              onPressed: onSwitch,
              icon: const Icon(Icons.swap_horiz_rounded, size: 18),
              label: Text(l10n.accountSwitch),
            ),
        ],
      ),
    );
  }
}

/// The amount, status and (collapsed) technical details next to/under the
/// QR code — everything the merchant needs, in order of importance.
class _ResultInfo extends StatelessWidget {
  const _ResultInfo({
    required this.l10n,
    required this.account,
    required this.usedExampleAccount,
    required this.amount,
    required this.currency,
    required this.reference,
    required this.refId,
    required this.generatedAt,
    required this.detailsExpanded,
    required this.onToggleDetails,
  });

  final AppLocalizations l10n;
  final BankAccount account;

  /// Whether this code was generated with the example fallback account
  /// rather than a real one — swaps the usual "Ready to scan" badge for a
  /// standing red warning on this screen (the one-time top banner already
  /// fired once; this stays visible for as long as the result is on
  /// screen).
  final bool usedExampleAccount;
  final double amount;
  final String currency;
  final String reference;
  final String refId;
  final DateTime? generatedAt;
  final bool detailsExpanded;
  final VoidCallback onToggleDetails;

  String _formatTime(DateTime t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final hasDetails =
        reference.isNotEmpty || refId.isNotEmpty || generatedAt != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        AmountDisplay(amount: amount, currency: currency),
        const SizedBox(height: AppSpacing.sm2),
        usedExampleAccount
            ? StatusBadge(
                icon: Icons.warning_amber_rounded,
                title: l10n.paymentSheetExampleWarningTitle,
                description: l10n.paymentSheetExampleWarningBody,
                color: AppColors.error,
              )
            : StatusBadge(
                icon: Icons.qr_code_scanner_rounded,
                title: l10n.paymentSheetReadyBadge,
                description: l10n.paymentSheetReadyBadgeSubtitle,
                color: AppColors.info,
              ),
        const SizedBox(height: AppSpacing.md),
        _SummaryRow(
          label: l10n.paymentSheetToLabel,
          value: '${account.holderName} · ${account.maskedIban}',
        ),
        if (hasDetails) ...[
          InkWell(
            onTap: onToggleDetails,
            borderRadius: BorderRadius.circular(AppRadius.sm),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.paymentSheetDetailsToggle,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AppColors.secondary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  AnimatedRotation(
                    turns: detailsExpanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 18,
                      color: AppColors.secondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            alignment: Alignment.topLeft,
            child: !detailsExpanded
                ? const SizedBox(width: double.infinity)
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (reference.isNotEmpty)
                        _SummaryRow(
                          label: l10n.paymentSheetReferenceSummaryLabel,
                          value: reference,
                        ),
                      if (refId.isNotEmpty)
                        _SummaryRow(
                          label: l10n.paymentSheetReferenceIdLabel,
                          value: refId,
                          mono: true,
                        ),
                      if (generatedAt != null)
                        _SummaryRow(
                          label: l10n.paymentSheetGeneratedAtLabel,
                          value: _formatTime(generatedAt!),
                        ),
                    ],
                  ),
          ),
        ],
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.mono = false,
  });

  final String label;
  final String value;
  final bool mono;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 90,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: AppColors.textMutedFor(context)),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                fontFamily: mono ? 'monospace' : null,
                letterSpacing: mono ? 0.4 : null,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
