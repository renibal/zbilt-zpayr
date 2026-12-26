import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/bank_account.dart';

/// Persists the user's bank accounts in the platform Keychain/Keystore rather
/// than plain SharedPreferences — it's financial data (name + IBAN), even
/// though it's the same information printed on any invoice or bank card.
class BankAccountService {
  BankAccountService._();
  static final BankAccountService instance = BankAccountService._();

  /// Accounts that can be stored, in the free version too.
  static const maxAccounts = 2;

  static const _storage = FlutterSecureStorage();
  static const _fields = ['holderName', 'iban', 'bic', 'label', 'referencePrefix'];
  static const _keyActive = 'zpayr.bank.active';
  static const _keyInstalled = 'zpayr.installed';

  /// Slot 0 keeps the key names from the single-account version, so existing
  /// installs keep their account.
  static String _key(int slot, String field) =>
      slot == 0 ? 'zpayr.bank.$field' : 'zpayr.bank${slot + 1}.$field';

  /// iOS keeps Keychain entries when an app is deleted, so a reinstall would
  /// bring the old bank details back although the privacy policy says that
  /// uninstalling removes them. SharedPreferences *are* deleted with the app:
  /// if neither marker exists this is a fresh install, so start clean.
  /// Installs from before this marker existed are recognised by the
  /// onboarding flag and keep their data.
  Future<void> _clearLeftoversFromPreviousInstall() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.iOS) return;
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_keyInstalled) ?? false) return;
    if (!(prefs.getBool('zpayr.onboarding_seen') ?? false)) {
      for (var slot = 0; slot < maxAccounts; slot++) {
        await clear(slot);
      }
      await _storage.delete(key: _keyActive);
    }
    await prefs.setBool(_keyInstalled, true);
  }

  /// All slots in order; an unused slot is an incomplete account.
  Future<({List<BankAccount> accounts, int active})> load() async {
    await _clearLeftoversFromPreviousInstall();
    final accounts = await Future.wait([
      for (var slot = 0; slot < maxAccounts; slot++) _loadSlot(slot),
    ]);
    final stored = int.tryParse(await _storage.read(key: _keyActive) ?? '') ?? 0;
    return (accounts: accounts, active: stored.clamp(0, maxAccounts - 1));
  }

  Future<BankAccount> _loadSlot(int slot) async {
    final values = await Future.wait([
      for (final field in _fields) _storage.read(key: _key(slot, field)),
    ]);
    return BankAccount.fromJson(Map.fromIterables(_fields, values));
  }

  Future<void> save(int slot, BankAccount account) async {
    final values = {
      'holderName': account.holderName.trim(),
      'iban': account.iban.replaceAll(' ', '').toUpperCase(),
      'bic': account.bic.trim().toUpperCase(),
      'label': account.label.trim(),
      'referencePrefix': account.referencePrefix.trim(),
    };
    await Future.wait([
      for (final field in _fields)
        _storage.write(key: _key(slot, field), value: values[field]),
    ]);
  }

  Future<void> saveActive(int slot) =>
      _storage.write(key: _keyActive, value: '$slot');

  Future<void> clear(int slot) => Future.wait([
        for (final field in _fields) _storage.delete(key: _key(slot, field)),
      ]);
}
