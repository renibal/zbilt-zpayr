import 'dart:async';
import 'dart:io';
import 'package:adapty_flutter/adapty_flutter.dart';
import 'package:flutter/foundation.dart';
import 'adapty_config.dart';

/// Thin wrapper around the Adapty SDK. Every call is guarded to Android/iOS
/// — Adapty's Flutter plugin has no desktop/web implementation, so there
/// this service simply stays inactive and [status] never reports Pro.
///
/// NOTE: method/class names below target adapty_flutter's current stable
/// API (see https://docs.adapty.io/docs/flutter-quickstart). If
/// `flutter pub get` resolves a version with a different surface,
/// `flutter analyze` will point at exactly what changed — this file is the
/// only place that needs updating.
class SubscriptionService {
  SubscriptionService._();
  static final SubscriptionService instance = SubscriptionService._();

  /// Also false while the placeholder key is in place, so the SDK is never
  /// started and contacts no server until Pro is really set up.
  static bool get _supported =>
      kAdaptyConfigured && !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  bool _activated = false;
  final _statusController = StreamController<bool>.broadcast();

  /// Emits the current Pro entitlement every time Adapty's profile changes.
  Stream<bool> get isPro => _statusController.stream;

  Future<void> activate() async {
    if (!_supported || _activated) return;
    _activated = true;
    try {
      await Adapty().activate(
        configuration: AdaptyConfiguration(apiKey: kAdaptyApiKey)..withLogLevel(AdaptyLogLevel.error),
      );
      Adapty().didUpdateProfileStream.listen((profile) {
        _statusController.add(_isProFrom(profile));
      });
      final profile = await Adapty().getProfile();
      _statusController.add(_isProFrom(profile));
    } catch (e) {
      // Placeholder credentials / no network / not configured yet — treat
      // as free tier rather than crashing the app.
      if (kDebugMode) debugPrint('SubscriptionService.activate failed: $e');
      _statusController.add(false);
    }
  }

  bool _isProFrom(AdaptyProfile profile) =>
      profile.accessLevels[kAdaptyProAccessLevel]?.isActive == true;

  Future<AdaptyFlow?> getPaywall() async {
    if (!_supported) return null;
    try {
      return await Adapty().getFlow(placementId: kAdaptyPlacementId);
    } catch (e) {
      if (kDebugMode) debugPrint('SubscriptionService.getPaywall failed: $e');
      return null;
    }
  }

  Future<List<AdaptyPaywallProduct>> getPaywallProducts(AdaptyFlow paywall) async {
    try {
      return await Adapty().getPaywallProducts(flow: paywall);
    } catch (e) {
      if (kDebugMode) debugPrint('SubscriptionService.getPaywallProducts failed: $e');
      return const [];
    }
  }

  Future<bool> purchase(AdaptyPaywallProduct product) async {
    if (!_supported) return false;
    try {
      final result = await Adapty().makePurchase(product: product);
      return switch (result) {
        AdaptyPurchaseResultSuccess(profile: final profile) => _isProFrom(profile),
        _ => false,
      };
    } catch (_) {
      return false;
    }
  }

  Future<bool> restore() async {
    if (!_supported) return false;
    try {
      final profile = await Adapty().restorePurchases();
      return _isProFrom(profile);
    } catch (_) {
      return false;
    }
  }
}
