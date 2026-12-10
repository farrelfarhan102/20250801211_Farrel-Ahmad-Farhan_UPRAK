// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Student Savings Goal';

  @override
  String get startSaving => 'Start Saving';

  @override
  String get splashSubtitle =>
      'Track your savings deposits toward the Rp 1,000,000 goal';

  @override
  String get savingsList => 'Deposit List';

  @override
  String get summarySettings => 'Summary & Settings';

  @override
  String get addDeposit => 'Add Deposit';

  @override
  String get depositDetail => 'Deposit Detail';

  @override
  String get delete => 'Delete';

  @override
  String get totalSavings => 'Total Savings';

  @override
  String get goalTitle => 'Goal Title';

  @override
  String get depositAmount => 'Deposit Amount';

  @override
  String get remainingTarget => 'Remaining Target';

  @override
  String get location => 'Location';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get enterGoalTitle => 'Enter goal title';

  @override
  String get enterDepositAmount => 'Enter deposit amount';

  @override
  String get getLocation => 'Get Location';

  @override
  String get save => 'Save';

  @override
  String get achievement => 'Target Achievement';

  @override
  String get language => 'Language';

  @override
  String get profile => 'Student Profile';

  @override
  String get profileName => 'Name';

  @override
  String get profileNim => 'Student ID (NIM)';

  @override
  String get profileNimCategory => 'NIM Category';

  @override
  String get profileClass => 'Class';

  @override
  String get nimOdd => 'Odd (Ganjil)';

  @override
  String get simulatedData => 'Simulated data';

  @override
  String get fieldRequired => 'This field is required';

  @override
  String get amountInvalid => 'Amount must be a number greater than 0';

  @override
  String get depositSaved => 'Deposit saved';

  @override
  String get depositDeleted => 'Deposit deleted';

  @override
  String get loadError => 'Failed to load data from the server';

  @override
  String get actionFailed => 'Action failed, please try again';

  @override
  String get noData => 'No deposits yet';

  @override
  String get locationFallback =>
      'Permission/GPS unavailable, using campus fallback coordinates';

  @override
  String get locationObtained => 'Location obtained';

  @override
  String get latitude => 'Latitude';

  @override
  String get longitude => 'Longitude';
}
