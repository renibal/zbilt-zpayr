import 'package:flutter/foundation.dart';

import '../models/qr_generation_record.dart';
import '../services/usage_limiter_service.dart';

/// Tracks the free-tier daily quota so the UI (remaining count, disabled
/// generate button) can react without every widget reaching into
/// [UsageLimiterService] and SharedPreferences directly.
class UsageProvider extends ChangeNotifier {
  final UsageLimiterService _service = UsageLimiterService.instance;

  int remainingFree = UsageLimiterService.freeDailyLimit;
  bool loading = true;

  UsageProvider() {
    refresh();
  }

  Future<void> refresh() async {
    remainingFree = await _service.remainingFree();
    loading = false;
    notifyListeners();
  }

  Future<bool> canGenerate({required bool isPro}) =>
      _service.canGenerate(isPro: isPro);

  /// The full local generation log, newest first — backs the Übersicht
  /// tab's transaction list. Re-read (not cached on the provider) since the
  /// list is only ever fetched right before display via a `FutureBuilder`.
  Future<List<QrGenerationRecord>> fullHistory() async {
    final log = await _service.exportLog();
    log.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return log;
  }

  Future<QrGenerationRecord> recordGeneration({
    required double amount,
    required String currency,
    required String reference,
    int? accountSlot,
    String? ibanTail,
  }) async {
    final record = await _service.recordGeneration(
      amount: amount,
      currency: currency,
      reference: reference,
      accountSlot: accountSlot,
      ibanTail: ibanTail,
    );
    await refresh();
    return record;
  }
}
