// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get title => 'Visa Quest';

  @override
  String get subtitle => 'A life in motion';

  @override
  String get fiction =>
      'A fictional simulation. It does not predict real visa decisions.';

  @override
  String get day => 'Day';

  @override
  String get balance => 'Budget';

  @override
  String get energy => 'Energy';

  @override
  String get stress => 'Stress';

  @override
  String get documents => 'Documents';

  @override
  String get relationship => 'Manager relationship';

  @override
  String get leave => 'Leave days';

  @override
  String get destination => 'NEXT DESTINATION';

  @override
  String get destinationName => 'Italy · Rome';

  @override
  String get goal => 'Prepare for your first journey';

  @override
  String get prepare => 'Prepare documents';

  @override
  String get prepareDetail => '−100 budget · −10 energy · +25 preparation';

  @override
  String get overtime => 'Work overtime';

  @override
  String get overtimeDetail => '+180 budget · −15 energy · +8 stress';

  @override
  String get rest => 'Take a break';

  @override
  String get restDetail => '+20 energy · −10 stress';

  @override
  String get appointment => 'Book an earlier appointment';

  @override
  String get appointmentDetail =>
      '−250 budget · −1 leave · appointment in 14 days';

  @override
  String get actions => 'YOUR CHOICES';

  @override
  String get advance => 'Advance one day';

  @override
  String get week => 'Advance one week';

  @override
  String get history => 'Recent history';

  @override
  String get none => 'No decisions yet.';

  @override
  String get submit => 'Attend appointment';

  @override
  String get approved => 'Fictional result: approved';

  @override
  String get moreDocuments =>
      'Fictional result: additional documents requested';

  @override
  String get appointmentOn => 'Appointment: day';

  @override
  String get manager =>
      'Your manager\'s response follows the leave taken on day';

  @override
  String get income => 'Monthly income after living costs';

  @override
  String get prepareEvent => 'Prepared documents';

  @override
  String get overtimeEvent => 'Worked overtime';

  @override
  String get restEvent => 'Took a break';

  @override
  String get appointmentEvent => 'Booked an early appointment';

  @override
  String get newGame => 'New career';

  @override
  String get language => 'Türkçe';

  @override
  String get ready =>
      'Your appointment is today. Attend before time can advance.';

  @override
  String get result => 'Application result';

  @override
  String get intro =>
      'Every choice leaves a trace. Prepare, make time and follow the consequences.';

  @override
  String get slots => 'Career slots';

  @override
  String get slot => 'Slot';

  @override
  String get emptySlot => 'Empty slot';

  @override
  String get recovered => 'The previous snapshot was restored.';

  @override
  String get storageError =>
      'Unable to access this save. Your current game remains in memory.';

  @override
  String get corruptSave =>
      'This slot and its backup could not be read. They were not overwritten.';

  @override
  String get retry => 'Retry';

  @override
  String get startNew => 'Start a new career';

  @override
  String get confirmNew => 'Replace this slot with a new career?';

  @override
  String get cancel => 'Cancel';

  @override
  String get replace => 'Replace';

  @override
  String get saving => 'Saving…';

  @override
  String get saved => 'Autosaved';

  @override
  String get loadSlot => 'Open slot';

  @override
  String get routeSelect => 'Choose a destination';

  @override
  String get routeDetails => 'Route details';

  @override
  String get routeInfo => 'Fictional route conditions (0–100)';

  @override
  String get fee => 'Appointment fee';

  @override
  String get wait => 'Appointment wait';

  @override
  String get days => 'days';

  @override
  String get density => 'Appointment demand';

  @override
  String get complexity => 'Document complexity';

  @override
  String get costPressure => 'Cost pressure';

  @override
  String get access => 'Transport access';

  @override
  String get predictability => 'Predictability';

  @override
  String get variability => 'Processing variability';

  @override
  String get capacity => 'Centre capacity';

  @override
  String get options => 'Travel options';

  @override
  String get seasonality => 'Seasonal demand';

  @override
  String get stability => 'Administrative stability';

  @override
  String get routeNotice =>
      'These figures describe a fictional game world; they are not real visa statistics.';

  @override
  String get chooseRoute => 'Choose this destination';

  @override
  String appointmentDynamic(int fee, int days) {
    return '−$fee budget · −1 leave · appointment in $days days';
  }

  @override
  String get nextJourney => 'Plan another journey';

  @override
  String get journeyEvent => 'New journey destination';

  @override
  String get characterSelect => 'Choose a character';

  @override
  String get incomeLabel => 'Monthly income';

  @override
  String get expensesLabel => 'Monthly expenses';

  @override
  String get characterLabel => 'Character';

  @override
  String get characterOrigin => 'Country of residence';

  @override
  String get eventTag => 'NEW DEVELOPMENT';

  @override
  String get eventWaiting => 'Time is paused until you choose.';

  @override
  String get followUpHint => 'This will have a consequence later.';

  @override
  String get appointmentShift => 'Appointment (days)';

  @override
  String get noImmediateEffect => 'No immediate effect';

  @override
  String because(int day, String choice) {
    return 'On day $day you chose “$choice”.';
  }
}
