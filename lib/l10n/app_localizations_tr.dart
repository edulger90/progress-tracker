// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'İlerleme Takipçisi';

  @override
  String get loginButton => 'Giriş Yap';

  @override
  String get googleSignIn => 'Google ile Giriş Yap';

  @override
  String get loginError => 'Giriş başarısız. Lütfen tekrar deneyin.';

  @override
  String get warning => 'Uyarı';

  @override
  String get welcome => 'Hoşgeldiniz!';

  @override
  String get defaultLanguage => 'Varsayılan dil İngilizce olarak ayarlandı.';
}
