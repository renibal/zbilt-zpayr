import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zpayr/services/bank_account_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const stored = {
    'zpayr.bank.holderName': 'Jordan Rivera',
    'zpayr.bank.iban': 'DE89370400440532013000',
  };

  Future<bool> survives(TargetPlatform platform, Map<String, Object> prefs) async {
    debugDefaultTargetPlatformOverride = platform;
    try {
      FlutterSecureStorage.setMockInitialValues(Map.of(stored));
      SharedPreferences.setMockInitialValues(prefs);
      return (await BankAccountService.instance.load()).accounts.first.isComplete;
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  }

  test('iOS reinstall does not bring old bank details back', () async {
    expect(await survives(TargetPlatform.iOS, {}), isFalse);
  });

  test('iOS update from an older version keeps the account', () async {
    expect(await survives(TargetPlatform.iOS, {'zpayr.onboarding_seen': true}), isTrue);
  });

  test('normal iOS restart keeps the account', () async {
    expect(await survives(TargetPlatform.iOS, {'zpayr.installed': true}), isTrue);
  });

  test('Android is left alone', () async {
    expect(await survives(TargetPlatform.android, {}), isTrue);
  });
}
