import 'package:flutter/foundation.dart';
import '../models/bank_account.dart';
import '../models/qr_generation_record.dart';
import '../services/bank_account_service.dart';

/// Holds the stored bank accounts (up to [BankAccountService.maxAccounts])
/// and which one is active. Only the bank account screen changes their
/// details; other screens can just switch between them.
class BankAccountProvider extends ChangeNotifier {
  final BankAccountService _service = BankAccountService.instance;

  /// One entry per slot; an unused slot is an incomplete account.
  List<BankAccount> accounts =
      List.filled(BankAccountService.maxAccounts, BankAccount.empty);
  int activeSlot = 0;
  bool loading = true;

  /// The account new codes are created for.
  BankAccount get account => accounts[activeSlot];
  set account(BankAccount value) => _set(activeSlot, value);

  List<int> get usedSlots => [
        for (var i = 0; i < accounts.length; i++)
          if (accounts[i].isComplete) i,
      ];
  bool get canSwitch => usedSlots.length > 1;

  BankAccountProvider() {
    _load();
  }

  Future<void> _load() async {
    final stored = await _service.load();
    accounts = stored.accounts;
    activeSlot = stored.active;
    if (!account.isComplete && usedSlots.isNotEmpty) activeSlot = usedSlots.first;
    loading = false;
    notifyListeners();
  }

  void _set(int slot, BankAccount value) {
    accounts = [...accounts]..[slot] = value;
  }

  Future<void> save(int slot, BankAccount updated) async {
    await _service.save(slot, updated);
    _set(slot, updated);
    // The first account to exist becomes active; a second one does not
    // silently take over.
    if (usedSlots.length == 1 && activeSlot != slot) {
      activeSlot = slot;
      await _service.saveActive(slot);
    }
    notifyListeners();
  }

  Future<void> select(int slot) async {
    if (slot == activeSlot || !accounts[slot].isComplete) return;
    activeSlot = slot;
    notifyListeners();
    await _service.saveActive(slot);
  }

  /// Switches to the other stored account.
  Future<void> switchAccount() async {
    if (!canSwitch) return;
    await select(usedSlots.firstWhere((slot) => slot != activeSlot));
  }

  Future<void> remove(int slot) async {
    await _service.clear(slot);
    _set(slot, BankAccount.empty);
    if (slot == activeSlot && usedSlots.isNotEmpty) {
      activeSlot = usedSlots.first;
      await _service.saveActive(activeSlot);
    }
    notifyListeners();
  }

  /// The account [record] was created for, or null if it was removed or now
  /// has another IBAN. Showing the code for a different account would send
  /// the money to the wrong place.
  BankAccount? accountFor(QrGenerationRecord record) {
    final slot = record.accountSlot;
    // Entries from the single-account version, or from the example account.
    if (slot == null) return accounts[0].isComplete ? accounts[0] : account;
    if (slot < 0 || slot >= accounts.length) return null;
    final stored = accounts[slot];
    return stored.isComplete && stored.ibanTail == record.ibanTail ? stored : null;
  }
}
