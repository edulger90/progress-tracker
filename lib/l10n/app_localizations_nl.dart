// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Voortgangstracker';

  @override
  String get googleSignIn => 'Inloggen met Google';

  @override
  String get loginError => 'Inloggen mislukt. Probeer het opnieuw.';

  @override
  String get welcome => 'Welkom!';

  @override
  String get languageFollowsDevice => 'De app-taal volgt de instellingen van je apparaat.';

  @override
  String get languageSettingsTitle => 'Taal';

  @override
  String get chooseLanguage => 'Kies taal';

  @override
  String get languageEnglish => 'Engels';

  @override
  String get languageTurkish => 'Turks';

  @override
  String get languageDutch => 'Nederlands';

  @override
  String get languageItalian => 'Italiaans';

  @override
  String get languageGerman => 'Duits';

  @override
  String get languageUpdated => 'Taal bijgewerkt.';

  @override
  String get settings => 'Instellingen';

  @override
  String get logout => 'Uitloggen';

  @override
  String get goals => 'Doelen';

  @override
  String get completed => 'Voltooid';

  @override
  String get streak => 'Reeks';

  @override
  String get streakDaysZero => '0 dagen';

  @override
  String get scheduleAdd => 'Planning toevoegen';

  @override
  String get scheduleFormTitle => 'Planning maken';

  @override
  String get scheduleNameLabel => 'Planningsnaam';

  @override
  String get scheduleNameRequiredError => 'Planningsnaam is verplicht.';

  @override
  String get scheduleNameMaxLengthError => 'Naam mag maximaal 100 tekens bevatten.';

  @override
  String get schedulePackageTypeLabel => 'Pakkettype';

  @override
  String get schedulePackageDaily => 'Dagelijks';

  @override
  String get schedulePackageMonthly => 'Maandelijks';

  @override
  String get scheduleDaysCountLabel => 'Aantal dagen';

  @override
  String get scheduleDaysCountRequiredError => 'Voer een geldig aantal dagen in.';

  @override
  String get scheduleSlotsTitle => 'Dagen en tijden';

  @override
  String get scheduleAddSlot => 'Dag/tijd toevoegen';

  @override
  String get scheduleDayLabel => 'Dag';

  @override
  String get scheduleAtLeastOneSlotError => 'Voeg minimaal één dag/tijd toe.';

  @override
  String get scheduleSaveButton => 'Planning opslaan';

  @override
  String get scheduleSaveSuccess => 'Planning succesvol opgeslagen.';

  @override
  String scheduleSaveFailed(Object error) {
    return 'Opslaan mislukt: $error';
  }

  @override
  String get weekdayMonday => 'Maandag';

  @override
  String get weekdayTuesday => 'Dinsdag';

  @override
  String get weekdayWednesday => 'Woensdag';

  @override
  String get weekdayThursday => 'Donderdag';

  @override
  String get weekdayFriday => 'Vrijdag';

  @override
  String get weekdaySaturday => 'Zaterdag';

  @override
  String get weekdaySunday => 'Zondag';

  @override
  String get scheduleComingSoon => 'De planningsfunctie komt binnenkort!';

  @override
  String get emptyGoalsTitle => 'Nog geen doelen';

  @override
  String get emptyGoalsSubtitle => 'Begin met het toevoegen van je eerste doel!';

  @override
  String get goalAdd => 'Doel toevoegen';

  @override
  String get goalComingSoon => 'De doelfunctie komt binnenkort!';

  @override
  String get defaultUser => 'Gebruiker';

  @override
  String get signOutTitle => 'Uitloggen';

  @override
  String get signOutConfirmMessage => 'Weet je zeker dat je wilt uitloggen?';

  @override
  String get cancel => 'Annuleren';

  @override
  String get welcomeTitle => 'Welkom';

  @override
  String get emailVerificationTitle => 'E-mailverificatie';

  @override
  String get emailNotAvailable => 'E-mailinformatie is niet beschikbaar.';

  @override
  String get emailVerified => 'E-mailadres is geverifieerd';

  @override
  String get emailNotVerified => 'E-mailadres is nog niet geverifieerd';

  @override
  String get verificationSent => 'Verificatie-e-mail verzonden.';

  @override
  String verificationSendFailed(Object error) {
    return 'E-mail kon niet worden verzonden: $error';
  }

  @override
  String get sending => 'Versturen...';

  @override
  String get sendVerificationEmail => 'Verificatie-e-mail verzenden';
}
