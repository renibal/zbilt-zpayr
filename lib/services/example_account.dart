import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/app_localizations.dart';
import '../models/bank_account.dart';
import '../widgets/top_glass_snackbar.dart';

/// The clearly-fake fallback account used to generate a payment code when
/// no real bank account is set up yet — shared by every place that can
/// generate a code (the payment sheet, the Übersicht tab's inline
/// "Zahlungscode" card), so the "this is an example" safeguard behaves
/// identically everywhere instead of being reimplemented per screen.
class ExampleAccount {
  ExampleAccount._();

  /// The same placeholder IBAN already used as the Bank Account form's hint
  /// text and in the app's own tests — an established "this is an example,
  /// not a real account" convention in this codebase.
  static const String iban = 'DE89370400440532013000';

  static const String _warningShownPrefKey =
      'zpayr.example_account_warning_shown';

  /// A [BankAccount] whose holder name embeds the "example" marker
  /// directly, so it's visible even inside the payer's banking app after
  /// scanning — on top of the in-app warning in [maybeWarn].
  static BankAccount build(AppLocalizations l10n) =>
      BankAccount(holderName: l10n.paymentSheetExampleHolderName, iban: iban);

  /// Shows the red frosted-glass warning the first time ever a code is
  /// generated without a real bank account — persisted so it only
  /// interrupts once, not every time (the example holder name embedded in
  /// the QR itself is the standing reminder after that). No-ops silently
  /// if it's already been shown or [context] is no longer mounted.
  static Future<void> maybeWarn(BuildContext context, AppLocalizations l10n) async {
    final prefs = await SharedPreferences.getInstance();
    final alreadyShown = prefs.getBool(_warningShownPrefKey) ?? false;
    if (alreadyShown) return;
    await prefs.setBool(_warningShownPrefKey, true);
    if (!context.mounted) return;
    TopGlassSnackbar.showWarning(
      context,
      title: l10n.paymentSheetExampleWarningTitle,
      message: l10n.paymentSheetExampleWarningBody,
    );
  }
}
