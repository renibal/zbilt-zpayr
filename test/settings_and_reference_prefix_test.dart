// Verifies two additions: (1) the Settings "Appearance" selector actually
// switches ThemeModeProvider's mode, and (2) a bank-account reference
// abbreviation both round-trips through BankAccountScreen's form and
// pre-fills the payment sheet's reference field when a new code is started.
//
// These tests set BankAccountProvider.account directly rather than awaiting
// BankAccountProvider.save()/the constructor's own load — flutter_secure_
// storage has no built-in test mock (unlike shared_preferences), and an
// awaited call through its MethodChannel never completes in a plain
// `flutter test` run (no registered handler), which hangs the test instead
// of failing it fast.
import 'package:material_ui/material_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zpayr/l10n/app_localizations.dart';
import 'package:zpayr/models/bank_account.dart';
import 'package:zpayr/providers/bank_account_provider.dart';
import 'package:zpayr/providers/locale_provider.dart';
import 'package:zpayr/providers/subscription_provider.dart';
import 'package:zpayr/providers/theme_mode_provider.dart';
import 'package:zpayr/providers/usage_provider.dart';
import 'package:zpayr/screens/bank_account_screen.dart';
import 'package:zpayr/screens/payment_sheet.dart';
import 'package:zpayr/screens/settings_screen.dart';

// NOTE: this must be List<SingleChildWidget>, not List<ChangeNotifierProvider>
// — the latter makes Dart's downward type inference collapse every element's
// generic parameter to `dynamic` (inferred from the list's declared element
// type rather than each `create`/`value` callback), so e.g.
// `ChangeNotifierProvider<BankAccountProvider>` actually becomes
// `ChangeNotifierProvider<dynamic>` and `Provider.of<BankAccountProvider>()`
// throws ProviderNotFoundException even though the instance is right there.
Widget _wrap(Widget child, {required List<SingleChildWidget> providers}) {
  return MultiProvider(
    providers: providers,
    child: MaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en')],
      home: child,
    ),
  );
}

void main() {
  test('the imprint opens the zbilt.com legal notice in an available language', () {
    expect(SettingsScreen.imprintUrl('de'), 'https://www.zbilt.com/de/legal');
    expect(SettingsScreen.imprintUrl('es'), 'https://www.zbilt.com/es/legal');
    expect(SettingsScreen.imprintUrl('en'), 'https://www.zbilt.com/legal');
    expect(SettingsScreen.imprintUrl('fr'), 'https://www.zbilt.com/legal');
  });

  testWidgets('tapping "Light" in Settings switches ThemeModeProvider to light', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final themeProvider = ThemeModeProvider();

    await tester.pumpWidget(
      _wrap(
        const SettingsScreen(),
        providers: [
          ChangeNotifierProvider(create: (_) => BankAccountProvider()),
          ChangeNotifierProvider(create: (_) => SubscriptionProvider()),
          ChangeNotifierProvider.value(value: themeProvider),
          ChangeNotifierProvider(create: (_) => LocaleProvider()),
        ],
      ),
    );
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }

    expect(themeProvider.mode, ThemeMode.system);

    await tester.tap(find.text('Light'));
    await tester.pump();

    expect(themeProvider.mode, ThemeMode.light);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a stored reference abbreviation pre-fills the Bank Account form field', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final bankProvider = BankAccountProvider();
    bankProvider.account = const BankAccount(
      holderName: 'Jordan Rivera',
      iban: 'DE89370400440532013000',
      referencePrefix: 'INV-',
    );

    await tester.pumpWidget(
      _wrap(
        const BankAccountScreen(),
        providers: [ChangeNotifierProvider.value(value: bankProvider)],
      ),
    );
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }

    expect(tester.takeException(), isNull);
    // Scroll the last form field into view so it's built. (The save action
    // itself can't be the target anymore: it's a pinned floating button,
    // always visible and never part of the scrollable form.)
    await tester.scrollUntilVisible(
      find.textContaining('Pre-filled at the start'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pump();
    expect(find.text('Reference abbreviation (optional)'), findsOneWidget);
    // Fields render in order: holder name, IBAN, BIC, nickname, reference prefix.
    final referencePrefixField = tester.widget<TextFormField>(
      find.byType(TextFormField).last,
    );
    expect(referencePrefixField.controller?.text, 'INV-');
  });

  testWidgets('a saved reference abbreviation pre-fills the payment sheet\'s reference field', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final bankProvider = BankAccountProvider();
    bankProvider.account = const BankAccount(
      holderName: 'Jordan Rivera',
      iban: 'DE89370400440532013000',
      referencePrefix: 'INV-',
    );
    final openKey = GlobalKey();

    await tester.pumpWidget(
      _wrap(
        Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              key: openKey,
              onPressed: () => PaymentSheet.open(context, openKey),
              child: const Text('Open sheet'),
            ),
          ),
        ),
        providers: [
          ChangeNotifierProvider.value(value: bankProvider),
          ChangeNotifierProvider(create: (_) => SubscriptionProvider()),
          ChangeNotifierProvider(create: (_) => UsageProvider()),
        ],
      ),
    );
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }

    await tester.tap(find.text('Open sheet'));
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }

    expect(tester.takeException(), isNull);
    final referenceField = tester.widget<TextFormField>(
      find.widgetWithText(TextFormField, 'Reference (optional)'),
    );
    expect(referenceField.controller?.text, 'INV-');
  });
}
