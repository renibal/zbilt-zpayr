import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'l10n/app_localizations.dart';
import 'providers/bank_account_provider.dart';
import 'providers/locale_provider.dart';
import 'providers/subscription_provider.dart';
import 'providers/theme_mode_provider.dart';
import 'providers/usage_provider.dart';
import 'screens/main_shell.dart';
import 'screens/onboarding_screen.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarContrastEnforced: false,
      systemStatusBarContrastEnforced: false,
    ),
  );
  runApp(const ZpayrApp());
}

class ZpayrApp extends StatelessWidget {
  const ZpayrApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BankAccountProvider()),
        ChangeNotifierProvider(create: (_) => SubscriptionProvider()),
        ChangeNotifierProvider(create: (_) => UsageProvider()),
        ChangeNotifierProvider(create: (_) => ThemeModeProvider()),
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
      ],
      child: Builder(
        builder: (context) {
          final themeMode = context.watch<ThemeModeProvider>().mode;
          final locale = context.watch<LocaleProvider>().locale;
          return MaterialApp(
            title: 'zpayr',
            debugShowCheckedModeBanner: false,
            themeMode: themeMode,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            locale: locale,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: LocaleProvider.supportedLocales,
            localeResolutionCallback: LocaleProvider.localeResolution,
            home: const _StartupGate(),
          );
        },
      ),
    );
  }
}

/// Decides whether to show onboarding (first launch only) or the home
/// screen, without blocking `main()` on the async SharedPreferences read.
class _StartupGate extends StatelessWidget {
  const _StartupGate();

  Future<bool> _onboardingSeen() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('zpayr.onboarding_seen') ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _onboardingSeen(),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return Scaffold(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            body: Center(child: CircularProgressIndicator()),
          );
        }
        // If reading prefs failed for any reason, fail open to onboarding
        // rather than getting stuck on the spinner forever.
        final seen = snapshot.data ?? false;
        return seen ? const MainShell() : const OnboardingScreen();
      },
    );
  }
}
