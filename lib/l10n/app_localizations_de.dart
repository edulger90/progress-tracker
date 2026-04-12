// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Fortschritts-Tracker';

  @override
  String get googleSignIn => 'Mit Google anmelden';

  @override
  String get loginError => 'Anmeldung fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String get welcome => 'Willkommen!';

  @override
  String get languageFollowsDevice => 'Die App-Sprache folgt den Geräteeinstellungen.';

  @override
  String get languageSettingsTitle => 'Sprache';

  @override
  String get chooseLanguage => 'Sprache wählen';

  @override
  String get languageEnglish => 'Englisch';

  @override
  String get languageTurkish => 'Türkisch';

  @override
  String get languageDutch => 'Niederländisch';

  @override
  String get languageItalian => 'Italienisch';

  @override
  String get languageGerman => 'Deutsch';

  @override
  String get languageUpdated => 'Sprache aktualisiert.';

  @override
  String get settings => 'Einstellungen';

  @override
  String get logout => 'Abmelden';

  @override
  String get goals => 'Ziele';

  @override
  String get completed => 'Abgeschlossen';

  @override
  String get streak => 'Serie';

  @override
  String get streakDaysZero => '0 Tage';

  @override
  String get scheduleAdd => 'Zeitplan hinzufügen';

  @override
  String get scheduleFormTitle => 'Zeitplan erstellen';

  @override
  String get scheduleNameLabel => 'Name des Zeitplans';

  @override
  String get scheduleNameRequiredError => 'Name des Zeitplans ist erforderlich.';

  @override
  String get scheduleNameMaxLengthError => 'Der Name darf maximal 100 Zeichen lang sein.';

  @override
  String get schedulePackageTypeLabel => 'Pakettyp';

  @override
  String get schedulePackageDaily => 'Täglich';

  @override
  String get schedulePackageMonthly => 'Monatlich';

  @override
  String get scheduleDaysCountLabel => 'Anzahl der Tage';

  @override
  String get scheduleDaysCountRequiredError => 'Bitte eine gültige Tagesanzahl eingeben.';

  @override
  String get scheduleSlotsTitle => 'Tage und Uhrzeiten';

  @override
  String get scheduleAddSlot => 'Tag/Uhrzeit hinzufügen';

  @override
  String get scheduleDayLabel => 'Tag';

  @override
  String get scheduleAtLeastOneSlotError => 'Mindestens einen Tag/Uhrzeit hinzufügen.';

  @override
  String get scheduleSaveButton => 'Zeitplan speichern';

  @override
  String get scheduleSaveSuccess => 'Zeitplan erfolgreich gespeichert.';

  @override
  String scheduleSaveFailed(Object error) {
    return 'Speichern fehlgeschlagen: $error';
  }

  @override
  String get weekdayMonday => 'Montag';

  @override
  String get weekdayTuesday => 'Dienstag';

  @override
  String get weekdayWednesday => 'Mittwoch';

  @override
  String get weekdayThursday => 'Donnerstag';

  @override
  String get weekdayFriday => 'Freitag';

  @override
  String get weekdaySaturday => 'Samstag';

  @override
  String get weekdaySunday => 'Sonntag';

  @override
  String get scheduleComingSoon => 'Die Zeitplan-Funktion kommt bald!';

  @override
  String get emptyGoalsTitle => 'Noch keine Ziele';

  @override
  String get emptyGoalsSubtitle => 'Beginne mit dem Hinzufügen deines ersten Ziels!';

  @override
  String get goalAdd => 'Ziel hinzufügen';

  @override
  String get goalComingSoon => 'Die Ziel-Funktion kommt bald!';

  @override
  String get defaultUser => 'Benutzer';

  @override
  String get signOutTitle => 'Abmelden';

  @override
  String get signOutConfirmMessage => 'Möchtest du dich wirklich abmelden?';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get welcomeTitle => 'Willkommen';

  @override
  String get emailVerificationTitle => 'E-Mail-Bestätigung';

  @override
  String get emailNotAvailable => 'E-Mail-Informationen sind nicht verfügbar.';

  @override
  String get emailVerified => 'E-Mail-Adresse ist bestätigt';

  @override
  String get emailNotVerified => 'E-Mail-Adresse ist noch nicht bestätigt';

  @override
  String get verificationSent => 'Bestätigungs-E-Mail wurde gesendet.';

  @override
  String verificationSendFailed(Object error) {
    return 'E-Mail konnte nicht gesendet werden: $error';
  }

  @override
  String get sending => 'Wird gesendet...';

  @override
  String get sendVerificationEmail => 'Bestätigungs-E-Mail senden';
}
