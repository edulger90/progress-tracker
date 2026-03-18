// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Progress Tracker';

  @override
  String get loginButton => 'Login';

  @override
  String get googleSignIn => 'Sign in with Google';

  @override
  String get loginError => 'Login failed. Please try again.';

  @override
  String get warning => 'Warning';

  @override
  String get welcome => 'Welcome!';

  @override
  String get defaultLanguage => 'Default language is English.';
}
