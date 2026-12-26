// Captures the real onboarding UI as store-ready screenshots — this is a
// test, not shipped app code, so it can render with real fonts disabled
// (see the google_fonts note below) without touching production behaviour.
//
// Run with: flutter test test/screenshot/onboarding_screenshots_test.dart
// Output lands in store_assets/<platform>/onboarding_N.png.
import 'dart:io';
import 'dart:ui' as ui;
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:zpayr/l10n/app_localizations.dart';
import 'package:zpayr/l10n/app_localizations_en.dart';
import 'package:zpayr/screens/onboarding_screen.dart';
import 'package:zpayr/theme/app_theme.dart';

class _Target {
  const _Target(this.platform, this.widthPx, this.heightPx, this.devicePixelRatio);
  final String platform;
  final double widthPx;
  final double heightPx;
  final double devicePixelRatio;
}

// iOS 6.7" (iPhone 15/14 Pro Max class) and a standard Android phone size —
// both accepted directly by App Store Connect / Play Console screenshot
// upload without further scaling.
const _targets = [
  _Target('ios_6.7in', 1290, 2796, 3),
  _Target('android_phone', 1080, 1920, 3),
];

/// The headless `flutter_tester` engine used by `flutter test` has no real
/// system font — any text renders as blank placeholder glyphs unless a real
/// font is explicitly loaded. This loads the app's own typeface from
/// `assets/fonts/` and the icon font from the Flutter SDK's cache.
Future<void> _loadBundledFont() async {
  final materialFonts = _findMaterialFontsDir();

  final text = FontLoader(AppTheme.fontFamily);
  for (final weight in const [400, 500, 600, 700, 800]) {
    text.addFont(Future.value(ByteData.view(File('assets/fonts/Baloo2-$weight.ttf').readAsBytesSync().buffer)));
  }
  await text.load();

  // The onboarding page icons (lock, QR, percent, ...) are glyphs in the
  // MaterialIcons icon font, not text — without loading it too, every Icon
  // renders as a blank "missing glyph" box in this headless test engine.
  final icons = FontLoader('MaterialIcons');
  icons.addFont(Future.value(ByteData.view(File('$materialFonts/materialicons-regular.otf').readAsBytesSync().buffer)));
  await icons.load();
}

String _findMaterialFontsDir() {
  var dir = File(Platform.resolvedExecutable).parent;
  for (var i = 0; i < 8; i++) {
    for (final candidate in [Directory('${dir.path}/material_fonts'), Directory('${dir.path}/artifacts/material_fonts')]) {
      if (candidate.existsSync()) return candidate.path;
    }
    dir = dir.parent;
  }
  throw StateError(
    'Could not find material_fonts near ${Platform.resolvedExecutable}. '
    'Point this at your Flutter SDK\'s bin/cache/artifacts/material_fonts.',
  );
}

void main() {
  setUpAll(_loadBundledFont);

  final pages = buildOnboardingPages(AppLocalizationsEn());

  // Needs the real font, so it lives here: on a 360x640 screen the first page
  // must show its badge without scrolling, in every language.
  for (final locale in AppLocalizations.supportedLocales) {
    testWidgets('onboarding page 1 fits a small phone in $locale', (tester) async {
      tester.view.physicalSize = const Size(1080, 1920);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(fontFamily: AppTheme.fontFamily),
          locale: locale,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: const OnboardingScreen(),
        ),
      );
      await tester.pump(const Duration(milliseconds: 50));
      final scroll = tester.state<ScrollableState>(
        find.descendant(of: find.byType(SingleChildScrollView), matching: find.byType(Scrollable)),
      );
      expect(scroll.position.maxScrollExtent, 0);
    });
  }

  for (final target in _targets) {
    for (var page = 0; page < pages.length; page++) {
      testWidgets('captures onboarding page ${page + 1} for ${target.platform}', (tester) async {
        tester.view.physicalSize = Size(target.widthPx, target.heightPx);
        tester.view.devicePixelRatio = target.devicePixelRatio;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final boundaryKey = GlobalKey();
        // Jump straight to the target page (no animated PageView transition
        // to drive) — keeps this a single, simple frame to capture.
        await tester.pumpWidget(
          MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(fontFamily: AppTheme.fontFamily),
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [Locale('en')],
            home: RepaintBoundary(
              key: boundaryKey,
              child: OnboardingScreen(initialPage: page),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 50));

        final outDir = Directory('store_assets/${target.platform}');
        outDir.createSync(recursive: true);

        final boundary = boundaryKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
        final bytes = await tester.runAsync(() async {
          final image = await boundary.toImage(pixelRatio: target.devicePixelRatio);
          final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
          image.dispose();
          return byteData!.buffer.asUint8List();
        });

        final file = File('${outDir.path}/onboarding_${page + 1}.png');
        file.writeAsBytesSync(bytes!);
      });
    }
  }
}
