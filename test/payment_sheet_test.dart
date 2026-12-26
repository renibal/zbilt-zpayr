// Regression test for the "No Material widget found" crash: FlyFromRectRoute
// is a raw PageRouteBuilder, which — unlike MaterialPageRoute — does not
// wrap its content in a Material ancestor. PaymentSheet has no Scaffold of
// its own, so every Material-dependent descendant (TextFormField, InkWell,
// DropdownButtonFormField, ...) used to throw as soon as the sheet opened.
//
// Exercises PaymentSheet.open directly (the same entry point the bottom
// nav's floating scan button and Übersicht's inline card both use) rather
// than going through a specific screen's button, so this stays valid
// regardless of which screen's UI triggers it.
import 'package:material_ui/material_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zpayr/l10n/app_localizations.dart';
import 'package:zpayr/models/bank_account.dart';
import 'package:zpayr/providers/bank_account_provider.dart';
import 'package:zpayr/providers/subscription_provider.dart';
import 'package:zpayr/providers/usage_provider.dart';
import 'package:zpayr/screens/payment_sheet.dart';

void main() {
  testWidgets('PaymentSheet.open opens the sheet without a Material error', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final bankProvider = BankAccountProvider();
    bankProvider.account = const BankAccount(
      holderName: 'Jordan Rivera',
      iban: 'DE89370400440532013000',
    );
    final openKey = GlobalKey();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: bankProvider),
          ChangeNotifierProvider(create: (_) => SubscriptionProvider()),
          ChangeNotifierProvider(create: (_) => UsageProvider()),
        ],
        child: MaterialApp(
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en')],
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                key: openKey,
                onPressed: () => PaymentSheet.open(context, openKey),
                child: const Text('Open sheet'),
              ),
            ),
          ),
        ),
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
    // The sheet's own header, plus its Amount field — proof the form (with
    // its Material-dependent TextFormField) actually rendered, not just
    // that no exception happened to fire.
    expect(find.text('New payment code', skipOffstage: false), findsWidgets);
    expect(find.widgetWithText(TextFormField, 'Amount'), findsOneWidget);
    // EUR only: a currency picker would change the label, not the money.
    expect(find.text('Currency'), findsNothing);

    // An ambiguous amount must not produce a code.
    await tester.enterText(find.widgetWithText(TextFormField, 'Amount'), '1.234');
    await tester.tap(find.text('Generate QR code'));
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.textContaining('without a thousands separator'), findsOneWidget);
    expect(find.text('Scan to pay'), findsNothing);

    await tester.enterText(find.widgetWithText(TextFormField, 'Amount'), '1234,5');
    await tester.tap(find.text('Generate QR code'));
    for (var i = 0; i < 15; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.text('Scan to pay'), findsOneWidget);
    expect(find.text('1234,50 €'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
