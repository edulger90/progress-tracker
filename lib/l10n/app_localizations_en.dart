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
  String get googleSignIn => 'Sign in with Google';

  @override
  String get loginError => 'Login failed. Please try again.';

  @override
  String get welcome => 'Welcome!';

  @override
  String get languageFollowsDevice => 'App language follows your device settings.';

  @override
  String get languageSettingsTitle => 'Language';

  @override
  String get chooseLanguage => 'Choose language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageTurkish => 'Turkish';

  @override
  String get languageDutch => 'Dutch';

  @override
  String get languageItalian => 'Italian';

  @override
  String get languageGerman => 'German';

  @override
  String get languageUpdated => 'Language updated.';

  @override
  String get settings => 'Settings';

  @override
  String get logout => 'Logout';

  @override
  String get goals => 'Goals';

  @override
  String get completed => 'Completed';

  @override
  String get streak => 'Streak';

  @override
  String get streakDaysZero => '0 days';

  @override
  String get scheduleAdd => 'Add Schedule';

  @override
  String get scheduleFormTitle => 'Create Schedule';

  @override
  String get scheduleNameLabel => 'Schedule name';

  @override
  String get scheduleNameRequiredError => 'Schedule name is required.';

  @override
  String get scheduleNameMaxLengthError => 'Name can be at most 100 characters.';

  @override
  String get schedulePackageTypeLabel => 'Package type';

  @override
  String get schedulePackageDaily => 'Daily';

  @override
  String get schedulePackageMonthly => 'Monthly';

  @override
  String get scheduleDaysCountLabel => 'Number of days';

  @override
  String get scheduleDaysCountRequiredError => 'Please enter a valid day count.';

  @override
  String get scheduleSlotsTitle => 'Days and times';

  @override
  String get scheduleAddSlot => 'Add day/time';

  @override
  String get scheduleDayLabel => 'Day';

  @override
  String get scheduleAtLeastOneSlotError => 'Add at least one day/time.';

  @override
  String get scheduleSaveButton => 'Save Schedule';

  @override
  String get scheduleSaveSuccess => 'Schedule saved successfully.';

  @override
  String scheduleSaveFailed(Object error) {
    return 'Save failed: $error';
  }

  @override
  String get weekdayMonday => 'Monday';

  @override
  String get weekdayTuesday => 'Tuesday';

  @override
  String get weekdayWednesday => 'Wednesday';

  @override
  String get weekdayThursday => 'Thursday';

  @override
  String get weekdayFriday => 'Friday';

  @override
  String get weekdaySaturday => 'Saturday';

  @override
  String get weekdaySunday => 'Sunday';

  @override
  String get scheduleComingSoon => 'Schedule feature is coming soon!';

  @override
  String get emptyGoalsTitle => 'No goals yet';

  @override
  String get emptyGoalsSubtitle => 'Start by adding your first goal!';

  @override
  String get goalAdd => 'Add Goal';

  @override
  String get goalComingSoon => 'Goal feature is coming soon!';

  @override
  String get defaultUser => 'User';

  @override
  String get signOutTitle => 'Logout';

  @override
  String get signOutConfirmMessage => 'Are you sure you want to log out of your account?';

  @override
  String get cancel => 'Cancel';

  @override
  String get welcomeTitle => 'Welcome';

  @override
  String get emailVerificationTitle => 'Email Verification';

  @override
  String get emailNotAvailable => 'Email information is unavailable.';

  @override
  String get emailVerified => 'Email address is verified';

  @override
  String get emailNotVerified => 'Email address is not verified yet';

  @override
  String get verificationSent => 'Verification email sent.';

  @override
  String verificationSendFailed(Object error) {
    return 'Could not send email: $error';
  }

  @override
  String get sending => 'Sending...';

  @override
  String get sendVerificationEmail => 'Send Verification Email';
}
