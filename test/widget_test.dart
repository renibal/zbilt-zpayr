import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:zpayr/main.dart';

void main() {
  // Without this, google_fonts tries a real network fetch on every text
  // style build; in the sandboxed test runner that request never resolves,
  // and the retry loop keeps scheduling frames until pumpAndSettle times out.
  testWidgets('App boots to onboarding on first launch', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const ZpayrApp());
    // Not pumpAndSettle: the subscription provider's Adapty activation never
    // truly settles in a plugin-less test environment (no real platform
    // channel to answer it). A few bounded pumps are enough for the
    // onboarding UI itself to finish building.
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }

    expect(find.text('Next'), findsOneWidget);
    expect(find.textContaining('Get paid without'), findsOneWidget);
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
