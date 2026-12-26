// Covers the merged Übersicht tab: receiving account card + full
// transaction history on one screen (previously two separate tabs).
import 'package:material_ui/material_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zpayr/l10n/app_localizations.dart';
import 'package:zpayr/models/bank_account.dart';
import 'package:zpayr/providers/bank_account_provider.dart';
import 'package:zpayr/providers/usage_provider.dart';
import 'package:zpayr/screens/home_screen.dart';
import 'package:zpayr/services/epc_qr_builder.dart';

void main() {
  testWidgets('shows the receiving account and an empty-history state with no codes yet', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final bankProvider = BankAccountProvider();
    bankProvider.account = const BankAccount(
      holderName: 'Jordan Rivera',
      iban: 'DE89370400440532013000',
    );

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: bankProvider),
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
          home: const HomeScreen(),
        ),
      ),
    );
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }

    expect(tester.takeException(), isNull);
    expect(find.text('Jordan Rivera'), findsOneWidget);
    expect(find.text('No codes yet'), findsOneWidget);
  });

  testWidgets('shows a generated code in the same screen\'s history list', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final bankProvider = BankAccountProvider();
    bankProvider.account = const BankAccount(
      holderName: 'Jordan Rivera',
      iban: 'DE89370400440532013000',
    );
    final usage = UsageProvider();
    // Directly exercises the payload builder + records a generation, rather
    // than driving the payment sheet UI — this test is about the Übersicht
    // list rendering, not the generation flow (see payment_sheet_test.dart).
    EpcQrBuilder.build(
      account: bankProvider.account,
      amount: 12.5,
      reference: 'Tisch 3',
    );
    await usage.recordGeneration(amount: 12.5, currency: 'EUR', reference: 'Tisch 3');

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: bankProvider),
          ChangeNotifierProvider.value(value: usage),
        ],
        child: MaterialApp(
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en')],
          home: const HomeScreen(),
        ),
      ),
    );
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }

    expect(tester.takeException(), isNull);
    expect(find.text('Jordan Rivera'), findsOneWidget);
    expect(find.text('Tisch 3'), findsOneWidget);
  });
}
