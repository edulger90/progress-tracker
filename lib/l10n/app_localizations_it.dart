// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Tracciatore di progresso';

  @override
  String get loginButton => 'Accedi';

  @override
  String get googleSignIn => 'Accedi con Google';

  @override
  String get loginError => 'Accesso fallito. Riprova.';

  @override
  String get warning => 'Avviso';

  @override
  String get welcome => 'Benvenuto!';

  @override
  String get defaultLanguage => 'La lingua predefinita è l\'inglese.';
}
