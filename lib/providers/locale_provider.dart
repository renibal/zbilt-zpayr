import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// User-selectable app locale, persisted across launches.
///
/// Defaults to the system locale if it is one of the supported languages,
/// otherwise falls back to English.
class LocaleProvider extends ChangeNotifier {
  static const _key = 'zpayr.locale';

  static const supportedLocales = [
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('de'),
    Locale('it'),
    Locale('pt'),
    Locale('nl'),
    Locale('pl'),
  ];

  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  LocaleProvider() {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getString(_key);
    _locale = _resolve(stored);
    notifyListeners();
  }

  Future<void> setLocale(Locale value) async {
    final resolved = _resolve(value.languageCode);
    if (_locale == resolved) return;
    _locale = resolved;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, resolved.languageCode);
  }

  /// Returns the best supported locale from a language code, defaulting to
  /// English when the code is missing or unsupported.
  static Locale _resolve(String? languageCode) {
    if (languageCode == null || languageCode.isEmpty) {
      return const Locale('en');
    }
    final normalized = languageCode.toLowerCase().split('_').first;
    return supportedLocales.firstWhere(
      (l) => l.languageCode == normalized,
      orElse: () => const Locale('en'),
    );
  }

  /// Resolves a device locale against supported locales. Used by
  /// [MaterialApp.localeResolutionCallback].
  static Locale? localeResolution(Locale? locale, Iterable<Locale> supported) {
    if (locale == null) return const Locale('en');
    final normalized = locale.languageCode.toLowerCase();
    return supportedLocales.firstWhere(
      (l) => l.languageCode == normalized,
      orElse: () => const Locale('en'),
    );
  }
}
