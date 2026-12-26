import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/bank_account.dart';
import '../providers/bank_account_provider.dart';
import '../services/iban_validator.dart';
import '../theme/app_colors.dart';
import '../widgets/app_background.dart';
import '../widgets/bank_card.dart';
import '../widgets/floating_cta.dart';

/// Where the "fixed values" live: beneficiary name, IBAN and (optional) BIC.
/// Everything entered here is what every future QR code encodes — nothing
/// on the main screen or the payment sheet can override it.
class BankAccountScreen extends StatefulWidget {
  const BankAccountScreen({super.key, this.slot = 0});

  /// Which of the stored accounts to edit.
  final int slot;

  @override
  State<BankAccountScreen> createState() => _BankAccountScreenState();
}

class _BankAccountScreenState extends State<BankAccountScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _ibanCtrl;
  late final TextEditingController _bicCtrl;
  late final TextEditingController _labelCtrl;
  late final TextEditingController _referencePrefixCtrl;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final account = context.read<BankAccountProvider>().accounts[widget.slot];
    _nameCtrl = TextEditingController(text: account.holderName);
    _ibanCtrl = TextEditingController(
      text: IbanValidator.formatForDisplay(account.iban),
    );
    _bicCtrl = TextEditingController(text: account.bic);
    _labelCtrl = TextEditingController(text: account.label);
    _referencePrefixCtrl = TextEditingController(text: account.referencePrefix);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _ibanCtrl.dispose();
    _bicCtrl.dispose();
    _labelCtrl.dispose();
    _referencePrefixCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final account = BankAccount(
      holderName: _nameCtrl.text.trim(),
      iban: IbanValidator.normalize(_ibanCtrl.text),
      bic: _bicCtrl.text.trim().toUpperCase(),
      label: _labelCtrl.text.trim(),
      referencePrefix: _referencePrefixCtrl.text.trim(),
    );
    await context.read<BankAccountProvider>().save(widget.slot, account);
    if (!mounted) return;
    setState(() => _saving = false);
    Navigator.of(context).pop();
  }

  Future<void> _remove() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.bankAccountRemove),
        content: Text(l10n.bankAccountRemoveConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.back),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(
              l10n.bankAccountRemove,
              style: const TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await context.read<BankAccountProvider>().remove(widget.slot);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final stored = context
        .watch<BankAccountProvider>()
        .accounts[widget.slot]
        .isComplete;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.bankAccountTitle),
        actions: [
          if (stored)
            IconButton(
              onPressed: _saving ? null : _remove,
              tooltip: l10n.bankAccountRemove,
              icon: const Icon(Icons.delete_outline_rounded),
            ),
        ],
      ),
      // The save action is a floating button pinned above the form (and the
      // keyboard), not the last row of the scrollable form itself.
      floatingActionButton: FloatingCta(
        label: _saving
            ? l10n.bankAccountSaving
            : l10n.bankAccountSaveAccount,
        icon: Icons.check_rounded,
        loading: _saving,
        onPressed: _saving ? null : _save,
      ),
      body: AppBackground(
        child: SafeArea(
          child: Form(
            key: _formKey,
            child: ListView(
              // Bottom padding clears the floating save button.
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 130),
              children: [
                BankCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.lock_outline_rounded,
                        color: AppColors.secondary,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          l10n.bankAccountFixedValuesHint,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: AppColors.textSecondaryFor(context),
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _label(context, l10n.bankAccountHolderNameLabel),
                TextFormField(
                  controller: _nameCtrl,
                  textCapitalization: TextCapitalization.words,
                  maxLength: 70,
                  decoration: InputDecoration(
                    hintText: l10n.bankAccountHolderNameHint,
                    counterText: '',
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? l10n.bankAccountHolderNameRequired
                      : null,
                ),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.only(left: 2),
                  child: Text(
                    l10n.bankAccountHolderNameHelper,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: AppColors.textMutedFor(context)),
                  ),
                ),
                const SizedBox(height: 20),
                _label(context, l10n.bankAccountIbanLabel),
                TextFormField(
                  controller: _ibanCtrl,
                  textCapitalization: TextCapitalization.characters,
                  keyboardType: TextInputType.text,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9 ]')),
                    _IbanFormatter(),
                  ],
                  decoration: InputDecoration(
                    hintText: l10n.bankAccountIbanHint,
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return l10n.bankAccountIbanRequired;
                    }
                    if (!IbanValidator.isValid(v)) {
                      return l10n.bankAccountIbanInvalid;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                _label(context, l10n.bankAccountBicLabel),
                TextFormField(
                  controller: _bicCtrl,
                  textCapitalization: TextCapitalization.characters,
                  maxLength: 11,
                  decoration: InputDecoration(
                    hintText: l10n.bankAccountBicHint,
                    counterText: '',
                  ),
                ),
                const SizedBox(height: 20),
                _label(context, l10n.bankAccountNicknameLabel),
                TextFormField(
                  controller: _labelCtrl,
                  maxLength: 40,
                  decoration: InputDecoration(
                    hintText: l10n.bankAccountNicknameHint,
                    counterText: '',
                  ),
                ),
                const SizedBox(height: 20),
                _label(context, l10n.bankAccountReferencePrefixLabel),
                TextFormField(
                  controller: _referencePrefixCtrl,
                  textCapitalization: TextCapitalization.characters,
                  maxLength: 20,
                  decoration: InputDecoration(
                    hintText: l10n.bankAccountReferencePrefixHint,
                    counterText: '',
                  ),
                ),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.only(left: 2),
                  child: Text(
                    l10n.bankAccountReferencePrefixHelper,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: AppColors.textMutedFor(context)),
              ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _label(BuildContext context, String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8, left: 2),
    child: Text(
      text,
      style: Theme.of(context).textTheme.labelLarge
          ?.copyWith(fontWeight: FontWeight.w600),
    ),
  );
}

/// Groups digits into 4-character blocks as the user types, matching how
/// IBANs are printed on statements ("DE89 3704 0044 ...").
class _IbanFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final clean = newValue.text.replaceAll(' ', '').toUpperCase();
    final formatted = IbanValidator.formatForDisplay(clean);
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
