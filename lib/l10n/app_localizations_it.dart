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
  String get googleSignIn => 'Accedi con Google';

  @override
  String get loginError => 'Accesso fallito. Riprova.';

  @override
  String get welcome => 'Benvenuto!';

  @override
  String get languageFollowsDevice => 'La lingua dell\'app segue le impostazioni del dispositivo.';

  @override
  String get languageSettingsTitle => 'Lingua';

  @override
  String get chooseLanguage => 'Scegli lingua';

  @override
  String get languageEnglish => 'Inglese';

  @override
  String get languageTurkish => 'Turco';

  @override
  String get languageDutch => 'Olandese';

  @override
  String get languageItalian => 'Italiano';

  @override
  String get languageGerman => 'Tedesco';

  @override
  String get languageUpdated => 'Lingua aggiornata.';

  @override
  String get settings => 'Impostazioni';

  @override
  String get logout => 'Disconnetti';

  @override
  String get goals => 'Obiettivi';

  @override
  String get completed => 'Completati';

  @override
  String get streak => 'Serie';

  @override
  String get streakDaysZero => '0 giorni';

  @override
  String get scheduleAdd => 'Aggiungi programma';

  @override
  String get scheduleFormTitle => 'Crea programma';

  @override
  String get scheduleNameLabel => 'Nome programma';

  @override
  String get scheduleNameRequiredError => 'Il nome del programma è obbligatorio.';

  @override
  String get scheduleNameMaxLengthError => 'Il nome può avere al massimo 100 caratteri.';

  @override
  String get schedulePackageTypeLabel => 'Tipo pacchetto';

  @override
  String get schedulePackageDaily => 'Giornaliero';

  @override
  String get schedulePackageMonthly => 'Mensile';

  @override
  String get scheduleDaysCountLabel => 'Numero di giorni';

  @override
  String get scheduleDaysCountRequiredError => 'Inserisci un numero di giorni valido.';

  @override
  String get scheduleSlotsTitle => 'Giorni e orari';

  @override
  String get scheduleAddSlot => 'Aggiungi giorno/orario';

  @override
  String get scheduleDayLabel => 'Giorno';

  @override
  String get scheduleAtLeastOneSlotError => 'Aggiungi almeno un giorno/orario.';

  @override
  String get scheduleSaveButton => 'Salva programma';

  @override
  String get scheduleSaveSuccess => 'Programma salvato con successo.';

  @override
  String scheduleSaveFailed(Object error) {
    return 'Salvataggio non riuscito: $error';
  }

  @override
  String get weekdayMonday => 'Lunedì';

  @override
  String get weekdayTuesday => 'Martedì';

  @override
  String get weekdayWednesday => 'Mercoledì';

  @override
  String get weekdayThursday => 'Giovedì';

  @override
  String get weekdayFriday => 'Venerdì';

  @override
  String get weekdaySaturday => 'Sabato';

  @override
  String get weekdaySunday => 'Domenica';

  @override
  String get scheduleComingSoon => 'La funzione programma arriverà presto!';

  @override
  String get emptyGoalsTitle => 'Nessun obiettivo ancora';

  @override
  String get emptyGoalsSubtitle => 'Inizia aggiungendo il tuo primo obiettivo!';

  @override
  String get goalAdd => 'Aggiungi obiettivo';

  @override
  String get goalComingSoon => 'La funzione obiettivi arriverà presto!';

  @override
  String get defaultUser => 'Utente';

  @override
  String get signOutTitle => 'Disconnetti';

  @override
  String get signOutConfirmMessage => 'Sei sicuro di voler uscire dal tuo account?';

  @override
  String get cancel => 'Annulla';

  @override
  String get welcomeTitle => 'Benvenuto';

  @override
  String get emailVerificationTitle => 'Verifica email';

  @override
  String get emailNotAvailable => 'Informazioni email non disponibili.';

  @override
  String get emailVerified => 'L\'indirizzo email è verificato';

  @override
  String get emailNotVerified => 'L\'indirizzo email non è ancora verificato';

  @override
  String get verificationSent => 'Email di verifica inviata.';

  @override
  String verificationSendFailed(Object error) {
    return 'Invio email non riuscito: $error';
  }

  @override
  String get sending => 'Invio in corso...';

  @override
  String get sendVerificationEmail => 'Invia email di verifica';
}
