// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Rastreador de progreso';

  @override
  String get loginButton => 'Iniciar sesión';

  @override
  String get googleSignIn => 'Iniciar sesión con Google';

  @override
  String get loginError => 'Error de inicio de sesión. Inténtalo de nuevo.';

  @override
  String get warning => 'Advertencia';

  @override
  String get welcome => '¡Bienvenido!';

  @override
  String get defaultLanguage => 'El idioma predeterminado es inglés.';
}
