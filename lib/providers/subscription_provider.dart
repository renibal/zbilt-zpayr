import 'dart:async';
import 'package:flutter/foundation.dart';
import '../services/subscription_service.dart';

/// Exposes the current Pro entitlement to the widget tree. Backed by
/// [SubscriptionService]; on platforms Adapty doesn't support (web/desktop),
/// the real entitlement stays false forever.
///
/// [debugUnlocked] is a debug-build-only override so the unlimited-Pro flow
/// can be exercised without a real purchase or Adapty sandbox setup. It's
/// gated on `kDebugMode`, so it has no effect — and can't be toggled on —
/// in a release build.
class SubscriptionProvider extends ChangeNotifier {
  final SubscriptionService _service = SubscriptionService.instance;
  StreamSubscription<bool>? _sub;

  bool _realIsPro = false;
  bool loading = true;
  bool debugUnlocked = false;

  bool get isPro => _realIsPro || (kDebugMode && debugUnlocked);

  SubscriptionProvider() {
    _sub = _service.isPro.listen((value) {
      _realIsPro = value;
      loading = false;
      notifyListeners();
    });
    _service.activate().then((_) {
      if (loading) {
        loading = false;
        notifyListeners();
      }
    });
  }

  void setDebugUnlocked(bool value) {
    if (!kDebugMode) return;
    debugUnlocked = value;
    notifyListeners();
  }

  Future<bool> restore() async {
    final result = await _service.restore();
    _realIsPro = result || _realIsPro;
    notifyListeners();
    return result;
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
