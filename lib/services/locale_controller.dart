import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleController extends ChangeNotifier {
  static const String _storageKey = 'app_language_code';
  static const Set<String> _supportedCodes = {'en', 'tr', 'nl', 'it', 'de'};

  Locale? _locale;

  Locale? get locale => _locale;

  Future<void> loadSavedLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final savedCode = prefs.getString(_storageKey);
    if (savedCode != null && _supportedCodes.contains(savedCode)) {
      _locale = Locale(savedCode);
      notifyListeners();
    }
  }

  Future<void> updateLocale(String languageCode) async {
    if (!_supportedCodes.contains(languageCode)) {
      return;
    }

    _locale = Locale(languageCode);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, languageCode);
  }
}
