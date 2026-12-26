// Two stored accounts: switching, removal, and never showing a logged code
// for the wrong account.
import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zpayr/l10n/app_localizations.dart';
import 'package:zpayr/models/bank_account.dart';
import 'package:zpayr/models/qr_generation_record.dart';
import 'package:zpayr/providers/bank_account_provider.dart';
import 'package:zpayr/providers/locale_provider.dart';
import 'package:zpayr/providers/subscription_provider.dart';
import 'package:zpayr/providers/theme_mode_provider.dart';
import 'package:zpayr/providers/usage_provider.dart';
import 'package:zpayr/screens/home_screen.dart';
import 'package:zpayr/screens/payment_sheet.dart';
import 'package:zpayr/screens/settings_screen.dart';

const german = BankAccount(
  holderName: 'Jordan Rivera',
  iban: 'DE89370400440532013000',
  label: 'Werkstatt',
  referencePrefix: 'W-',
);
const austrian = BankAccount(
  holderName: 'Jordan Rivera',
  iban: 'AT611904300234573201',
  label: 'Verein',
  referencePrefix: 'V-',
);

QrGenerationRecord recordFor(int? slot, BankAccount account) => QrGenerationRecord(
      id: '1',
      timestamp: DateTime(2026),
      amount: 5,
      currency: 'EUR',
      reference: '',
      accountSlot: slot,
      ibanTail: slot == null ? null : account.ibanTail,
    );

Future<BankAccountProvider> loaded() async {
  final provider = BankAccountProvider();
  while (provider.loading) {
    await Future<void>.delayed(Duration.zero);
  }
  return provider;
}

Widget app(BankAccountProvider bank, Widget home) => MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: bank),
        ChangeNotifierProvider(create: (_) => SubscriptionProvider()),
        ChangeNotifierProvider(create: (_) => UsageProvider()),
        ChangeNotifierProvider(create: (_) => ThemeModeProvider()),
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
      ],
      child: MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en')],
        home: home,
      ),
    );

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 6; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferences.setMockInitialValues({});
  });

  test('both accounts and the choice survive a restart', () async {
    final first = await loaded();
    await first.save(0, german);
    await first.save(1, austrian);
    expect(first.account.iban, german.iban, reason: 'a second account must not take over');
    await first.switchAccount();

    final restarted = await loaded();
    expect(restarted.usedSlots, [0, 1]);
    expect(restarted.account.iban, austrian.iban);
    expect(restarted.account.referencePrefix, 'V-');
  });

  test('an account from the single-account version is kept', () async {
    FlutterSecureStorage.setMockInitialValues({
      'zpayr.bank.holderName': german.holderName,
      'zpayr.bank.iban': german.iban,
    });
    final bank = await loaded();
    expect(bank.account.iban, german.iban);
    expect(bank.canSwitch, isFalse);
  });

  test('removing the active account activates the other one', () async {
    final bank = await loaded();
    await bank.save(0, german);
    await bank.save(1, austrian);
    await bank.remove(0);
    expect(bank.account.iban, austrian.iban);
    expect((await loaded()).account.iban, austrian.iban);
  });

  test('a logged code only ever matches the account it was made for', () async {
    final bank = await loaded();
    await bank.save(0, german);
    await bank.save(1, austrian);
    final record = recordFor(0, german);
    await bank.switchAccount();
    expect(bank.accountFor(record)?.iban, german.iban);
    expect(bank.accountFor(recordFor(null, german))?.iban, german.iban);

    await bank.remove(0);
    expect(bank.accountFor(record), isNull);
    await bank.save(0, austrian);
    expect(bank.accountFor(record), isNull);
    expect(bank.accountFor(recordFor(1, austrian))?.iban, austrian.iban);
  });

  test('the log entry keeps the account reference', () {
    final json = recordFor(1, austrian).toJson();
    expect(json.toString(), isNot(contains(austrian.iban)));
    final copy = QrGenerationRecord.fromJson(json);
    expect((copy.accountSlot, copy.ibanTail), (1, '3201'));
  });

  testWidgets('payment sheet switches account and its abbreviation', (tester) async {
    final bank = (await tester.runAsync(() async {
      final provider = await loaded();
      await provider.save(0, german);
      await provider.save(1, austrian);
      return provider;
    }))!;
    await tester.pumpWidget(app(bank, const Scaffold(body: PaymentSheet())));
    await settle(tester);
    expect(find.text('W-'), findsOneWidget);
    await tester.tap(find.text('Switch'));
    await settle(tester);
    expect(tester.takeException(), isNull);
    expect(bank.activeSlot, 1);
    expect(find.textContaining('Verein'), findsOneWidget);
    expect(find.text('V-'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(1), 'my text');
    await tester.tap(find.text('Switch'));
    await settle(tester);
    expect(bank.activeSlot, 0);
    expect(find.text('my text'), findsOneWidget);
  });

  testWidgets('settings lists both accounts and switches', (tester) async {
    FlutterSecureStorage.setMockInitialValues({
      'zpayr.bank.holderName': german.holderName,
      'zpayr.bank.iban': german.iban,
      'zpayr.bank.label': german.label,
    });
    final bank = BankAccountProvider();
    await tester.pumpWidget(app(bank, const SettingsScreen()));
    await settle(tester);
    expect(find.text('Werkstatt'), findsOneWidget);
    expect(find.text('Add a second account'), findsOneWidget);

    await bank.save(1, austrian);
    await settle(tester);
    expect(find.text('Add a second account'), findsNothing);
    await tester.tap(find.byIcon(Icons.radio_button_off_rounded));
    await settle(tester);
    expect(bank.activeSlot, 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('home switches the receiving account', (tester) async {
    final bank = BankAccountProvider();
    await tester.pumpWidget(app(bank, const HomeScreen()));
    await settle(tester);
    await bank.save(0, german);
    await bank.save(1, austrian);
    await settle(tester);
    expect(find.text('Werkstatt'), findsOneWidget);
    await tester.tap(find.text('Switch'));
    await settle(tester);
    expect(find.text('Verein'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
