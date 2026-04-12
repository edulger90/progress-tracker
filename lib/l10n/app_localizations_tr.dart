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
  String get googleSignIn => 'Google ile Giriş Yap';

  @override
  String get loginError => 'Giriş başarısız. Lütfen tekrar deneyin.';

  @override
  String get welcome => 'Hoş geldiniz!';

  @override
  String get languageFollowsDevice => 'Uygulama dili cihaz ayarlarını takip eder.';

  @override
  String get languageSettingsTitle => 'Dil';

  @override
  String get chooseLanguage => 'Dil seç';

  @override
  String get languageEnglish => 'İngilizce';

  @override
  String get languageTurkish => 'Türkçe';

  @override
  String get languageDutch => 'Flemenkçe';

  @override
  String get languageItalian => 'İtalyanca';

  @override
  String get languageGerman => 'Almanca';

  @override
  String get languageUpdated => 'Dil güncellendi.';

  @override
  String get settings => 'Ayarlar';

  @override
  String get logout => 'Çıkış Yap';

  @override
  String get goals => 'Hedefler';

  @override
  String get completed => 'Tamamlanan';

  @override
  String get streak => 'Seri';

  @override
  String get streakDaysZero => '0 gün';

  @override
  String get scheduleAdd => 'Schedule Ekle';

  @override
  String get scheduleFormTitle => 'Schedule Oluştur';

  @override
  String get scheduleNameLabel => 'Schedule adı';

  @override
  String get scheduleNameRequiredError => 'Schedule adı zorunludur.';

  @override
  String get scheduleNameMaxLengthError => 'Ad en fazla 100 karakter olabilir.';

  @override
  String get schedulePackageTypeLabel => 'Paket tipi';

  @override
  String get schedulePackageDaily => 'Günlük';

  @override
  String get schedulePackageMonthly => 'Aylık';

  @override
  String get scheduleDaysCountLabel => 'Gün sayısı';

  @override
  String get scheduleDaysCountRequiredError => 'Geçerli bir gün sayısı girin.';

  @override
  String get scheduleSlotsTitle => 'Gün ve saatler';

  @override
  String get scheduleAddSlot => 'Gün/saat ekle';

  @override
  String get scheduleDayLabel => 'Gün';

  @override
  String get scheduleAtLeastOneSlotError => 'En az bir gün/saat ekleyin.';

  @override
  String get scheduleSaveButton => 'Schedule Kaydet';

  @override
  String get scheduleSaveSuccess => 'Schedule başarıyla kaydedildi.';

  @override
  String scheduleSaveFailed(Object error) {
    return 'Kaydetme başarısız: $error';
  }

  @override
  String get weekdayMonday => 'Pazartesi';

  @override
  String get weekdayTuesday => 'Salı';

  @override
  String get weekdayWednesday => 'Çarşamba';

  @override
  String get weekdayThursday => 'Perşembe';

  @override
  String get weekdayFriday => 'Cuma';

  @override
  String get weekdaySaturday => 'Cumartesi';

  @override
  String get weekdaySunday => 'Pazar';

  @override
  String get scheduleComingSoon => 'Schedule ekleme özelliği yakında!';

  @override
  String get emptyGoalsTitle => 'Henüz bir hedef eklenmemiş';

  @override
  String get emptyGoalsSubtitle => 'İlk hedefini ekleyerek başla!';

  @override
  String get goalAdd => 'Hedef Ekle';

  @override
  String get goalComingSoon => 'Hedef ekleme özelliği yakında!';

  @override
  String get defaultUser => 'Kullanıcı';

  @override
  String get signOutTitle => 'Çıkış Yap';

  @override
  String get signOutConfirmMessage => 'Hesabınızdan çıkış yapmak istediğinize emin misiniz?';

  @override
  String get cancel => 'İptal';

  @override
  String get welcomeTitle => 'Hoş Geldin';

  @override
  String get emailVerificationTitle => 'Mail Adresi Doğrulama';

  @override
  String get emailNotAvailable => 'Mail bilgisi bulunamadı.';

  @override
  String get emailVerified => 'Mail adresi doğrulandı';

  @override
  String get emailNotVerified => 'Mail adresi henüz doğrulanmadı';

  @override
  String get verificationSent => 'Doğrulama maili gönderildi.';

  @override
  String verificationSendFailed(Object error) {
    return 'Mail gönderilemedi: $error';
  }

  @override
  String get sending => 'Gönderiliyor...';

  @override
  String get sendVerificationEmail => 'Doğrulama Maili Gönder';
}
