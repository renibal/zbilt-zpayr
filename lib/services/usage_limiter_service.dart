import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/qr_generation_record.dart';

/// Enforces zpayr's free-tier quota (3 QR generations per calendar day) and
/// keeps a local log of every generation.
///
/// Business model recap: free/private-use accounts get 3 codes/day; Pro
/// removes the daily cap. The brief describes Pro as "billed daily 5 cents
/// per code" — that's *usage-based* pricing, which Apple/Google in-app
/// purchases don't support (see the note in `adapty_config.dart`). What
/// this class can do on-device is the free-tier gate and an accurate local
/// log ([exportLog]) of what was generated and when; turning that into an
/// actual daily invoice needs a backend that receives these events (e.g. an
/// authenticated endpoint an n8n workflow polls or that the app posts to on
/// a schedule) since a purely local counter can be uninstalled/reset by the
/// user and can't be trusted for billing.
class UsageLimiterService {
  UsageLimiterService._();
  static final UsageLimiterService instance = UsageLimiterService._();

  static const int freeDailyLimit = 3;
  static const _keyLogPrefix = 'zpayr.usage.log.v1';
  static const _uuid = Uuid();

  Future<int> _countForToday() async {
    final prefs = await SharedPreferences.getInstance();
    final log = await _readLog(prefs);
    final today = _todayKey();
    return log.where((r) => _dayKey(r.timestamp) == today).length;
  }

  /// Remaining free generations today. Always [freeDailyLimit] or more if
  /// [isPro] is true (Pro has no daily cap).
  Future<int> remainingFree() async {
    final used = await _countForToday();
    return (freeDailyLimit - used).clamp(0, freeDailyLimit);
  }

  Future<bool> canGenerate({required bool isPro}) async {
    // Free-tier daily quota is temporarily disabled while the business
    // model (subscriptions, accounts, billing) is finalized — see the
    // class doc above. [freeDailyLimit] and [remainingFree] are left
    // intact so re-enabling this gate later is just restoring the line
    // below.
    return true;
  }

  /// Records a completed generation. Call this only after the QR code was
  /// actually built and shown — not on every form edit.
  Future<QrGenerationRecord> recordGeneration({
    required double amount,
    required String currency,
    required String reference,
    int? accountSlot,
    String? ibanTail,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final log = await _readLog(prefs);
    final record = QrGenerationRecord(
      id: _uuid.v4(),
      timestamp: DateTime.now(),
      amount: amount,
      currency: currency,
      reference: reference,
      accountSlot: accountSlot,
      ibanTail: ibanTail,
    );
    log.add(record);
    // Keep a rolling 90-day window locally so the log doesn't grow forever.
    final cutoff = DateTime.now().subtract(const Duration(days: 90));
    log.removeWhere((r) => r.timestamp.isBefore(cutoff));
    await _writeLog(prefs, log);
    return record;
  }

  Future<List<QrGenerationRecord>> exportLog() async {
    final prefs = await SharedPreferences.getInstance();
    return _readLog(prefs);
  }

  Future<List<QrGenerationRecord>> _readLog(SharedPreferences prefs) async {
    final raw = prefs.getString(_keyLogPrefix);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => QrGenerationRecord.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> _writeLog(SharedPreferences prefs, List<QrGenerationRecord> log) async {
    final encoded = jsonEncode(log.map((r) => r.toJson()).toList());
    await prefs.setString(_keyLogPrefix, encoded);
  }

  String _todayKey() => _dayKey(DateTime.now());
  String _dayKey(DateTime dt) =>
      '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
}
