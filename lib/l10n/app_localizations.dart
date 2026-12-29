import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('tr'),
  ];

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Visa Quest'**
  String get title;

  /// No description provided for @subtitle.
  ///
  /// In en, this message translates to:
  /// **'A life in motion'**
  String get subtitle;

  /// No description provided for @fiction.
  ///
  /// In en, this message translates to:
  /// **'A fictional simulation. It does not predict real visa decisions.'**
  String get fiction;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get day;

  /// No description provided for @balance.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get balance;

  /// No description provided for @energy.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get energy;

  /// No description provided for @stress.
  ///
  /// In en, this message translates to:
  /// **'Stress'**
  String get stress;

  /// No description provided for @documents.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get documents;

  /// No description provided for @relationship.
  ///
  /// In en, this message translates to:
  /// **'Manager relationship'**
  String get relationship;

  /// No description provided for @leave.
  ///
  /// In en, this message translates to:
  /// **'Leave days'**
  String get leave;

  /// No description provided for @destination.
  ///
  /// In en, this message translates to:
  /// **'NEXT DESTINATION'**
  String get destination;

  /// No description provided for @destinationName.
  ///
  /// In en, this message translates to:
  /// **'Italy · Rome'**
  String get destinationName;

  /// No description provided for @goal.
  ///
  /// In en, this message translates to:
  /// **'Prepare for your first journey'**
  String get goal;

  /// No description provided for @prepare.
  ///
  /// In en, this message translates to:
  /// **'Prepare documents'**
  String get prepare;

  /// No description provided for @prepareDetail.
  ///
  /// In en, this message translates to:
  /// **'−100 budget · −10 energy · +25 preparation'**
  String get prepareDetail;

  /// No description provided for @overtime.
  ///
  /// In en, this message translates to:
  /// **'Work overtime'**
  String get overtime;

  /// No description provided for @overtimeDetail.
  ///
  /// In en, this message translates to:
  /// **'+180 budget · −15 energy · +8 stress'**
  String get overtimeDetail;

  /// No description provided for @rest.
  ///
  /// In en, this message translates to:
  /// **'Take a break'**
  String get rest;

  /// No description provided for @restDetail.
  ///
  /// In en, this message translates to:
  /// **'+20 energy · −10 stress'**
  String get restDetail;

  /// No description provided for @appointment.
  ///
  /// In en, this message translates to:
  /// **'Book an earlier appointment'**
  String get appointment;

  /// No description provided for @appointmentDetail.
  ///
  /// In en, this message translates to:
  /// **'−250 budget · −1 leave · appointment in 14 days'**
  String get appointmentDetail;

  /// No description provided for @actions.
  ///
  /// In en, this message translates to:
  /// **'YOUR CHOICES'**
  String get actions;

  /// No description provided for @advance.
  ///
  /// In en, this message translates to:
  /// **'Advance one day'**
  String get advance;

  /// No description provided for @week.
  ///
  /// In en, this message translates to:
  /// **'Advance one week'**
  String get week;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'Recent history'**
  String get history;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'No decisions yet.'**
  String get none;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Attend appointment'**
  String get submit;

  /// No description provided for @approved.
  ///
  /// In en, this message translates to:
  /// **'Fictional result: approved'**
  String get approved;

  /// No description provided for @moreDocuments.
  ///
  /// In en, this message translates to:
  /// **'Fictional result: additional documents requested'**
  String get moreDocuments;

  /// No description provided for @appointmentOn.
  ///
  /// In en, this message translates to:
  /// **'Appointment: day'**
  String get appointmentOn;

  /// No description provided for @manager.
  ///
  /// In en, this message translates to:
  /// **'Your manager\'s response follows the leave taken on day'**
  String get manager;

  /// No description provided for @income.
  ///
  /// In en, this message translates to:
  /// **'Monthly income after living costs'**
  String get income;

  /// No description provided for @prepareEvent.
  ///
  /// In en, this message translates to:
  /// **'Prepared documents'**
  String get prepareEvent;

  /// No description provided for @overtimeEvent.
  ///
  /// In en, this message translates to:
  /// **'Worked overtime'**
  String get overtimeEvent;

  /// No description provided for @restEvent.
  ///
  /// In en, this message translates to:
  /// **'Took a break'**
  String get restEvent;

  /// No description provided for @appointmentEvent.
  ///
  /// In en, this message translates to:
  /// **'Booked an early appointment'**
  String get appointmentEvent;

  /// No description provided for @newGame.
  ///
  /// In en, this message translates to:
  /// **'New career'**
  String get newGame;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Türkçe'**
  String get language;

  /// No description provided for @ready.
  ///
  /// In en, this message translates to:
  /// **'Your appointment is today. Attend before time can advance.'**
  String get ready;

  /// No description provided for @result.
  ///
  /// In en, this message translates to:
  /// **'Application result'**
  String get result;

  /// No description provided for @intro.
  ///
  /// In en, this message translates to:
  /// **'Every choice leaves a trace. Prepare, make time and follow the consequences.'**
  String get intro;

  /// No description provided for @slots.
  ///
  /// In en, this message translates to:
  /// **'Career slots'**
  String get slots;

  /// No description provided for @slot.
  ///
  /// In en, this message translates to:
  /// **'Slot'**
  String get slot;

  /// No description provided for @emptySlot.
  ///
  /// In en, this message translates to:
  /// **'Empty slot'**
  String get emptySlot;

  /// No description provided for @recovered.
  ///
  /// In en, this message translates to:
  /// **'The previous snapshot was restored.'**
  String get recovered;

  /// No description provided for @storageError.
  ///
  /// In en, this message translates to:
  /// **'Unable to access this save. Your current game remains in memory.'**
  String get storageError;

  /// No description provided for @corruptSave.
  ///
  /// In en, this message translates to:
  /// **'This slot and its backup could not be read. They were not overwritten.'**
  String get corruptSave;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @startNew.
  ///
  /// In en, this message translates to:
  /// **'Start a new career'**
  String get startNew;

  /// No description provided for @confirmNew.
  ///
  /// In en, this message translates to:
  /// **'Replace this slot with a new career?'**
  String get confirmNew;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @replace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get replace;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get saving;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Autosaved'**
  String get saved;

  /// No description provided for @loadSlot.
  ///
  /// In en, this message translates to:
  /// **'Open slot'**
  String get loadSlot;

  /// No description provided for @routeSelect.
  ///
  /// In en, this message translates to:
  /// **'Choose a destination'**
  String get routeSelect;

  /// No description provided for @routeDetails.
  ///
  /// In en, this message translates to:
  /// **'Route details'**
  String get routeDetails;

  /// No description provided for @routeInfo.
  ///
  /// In en, this message translates to:
  /// **'Fictional route conditions (0–100)'**
  String get routeInfo;

  /// No description provided for @fee.
  ///
  /// In en, this message translates to:
  /// **'Appointment fee'**
  String get fee;

  /// No description provided for @wait.
  ///
  /// In en, this message translates to:
  /// **'Appointment wait'**
  String get wait;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// No description provided for @density.
  ///
  /// In en, this message translates to:
  /// **'Appointment demand'**
  String get density;

  /// No description provided for @complexity.
  ///
  /// In en, this message translates to:
  /// **'Document complexity'**
  String get complexity;

  /// No description provided for @costPressure.
  ///
  /// In en, this message translates to:
  /// **'Cost pressure'**
  String get costPressure;

  /// No description provided for @access.
  ///
  /// In en, this message translates to:
  /// **'Transport access'**
  String get access;

  /// No description provided for @predictability.
  ///
  /// In en, this message translates to:
  /// **'Predictability'**
  String get predictability;

  /// No description provided for @variability.
  ///
  /// In en, this message translates to:
  /// **'Processing variability'**
  String get variability;

  /// No description provided for @capacity.
  ///
  /// In en, this message translates to:
  /// **'Centre capacity'**
  String get capacity;

  /// No description provided for @options.
  ///
  /// In en, this message translates to:
  /// **'Travel options'**
  String get options;

  /// No description provided for @seasonality.
  ///
  /// In en, this message translates to:
  /// **'Seasonal demand'**
  String get seasonality;

  /// No description provided for @stability.
  ///
  /// In en, this message translates to:
  /// **'Administrative stability'**
  String get stability;

  /// No description provided for @routeNotice.
  ///
  /// In en, this message translates to:
  /// **'These figures describe a fictional game world; they are not real visa statistics.'**
  String get routeNotice;

  /// No description provided for @chooseRoute.
  ///
  /// In en, this message translates to:
  /// **'Choose this destination'**
  String get chooseRoute;

  /// No description provided for @appointmentDynamic.
  ///
  /// In en, this message translates to:
  /// **'−{fee} budget · −1 leave · appointment in {days} days'**
  String appointmentDynamic(int fee, int days);

  /// No description provided for @nextJourney.
  ///
  /// In en, this message translates to:
  /// **'Plan another journey'**
  String get nextJourney;

  /// No description provided for @journeyEvent.
  ///
  /// In en, this message translates to:
  /// **'New journey destination'**
  String get journeyEvent;

  /// No description provided for @characterSelect.
  ///
  /// In en, this message translates to:
  /// **'Choose a character'**
  String get characterSelect;

  /// No description provided for @incomeLabel.
  ///
  /// In en, this message translates to:
  /// **'Monthly income'**
  String get incomeLabel;

  /// No description provided for @expensesLabel.
  ///
  /// In en, this message translates to:
  /// **'Monthly expenses'**
  String get expensesLabel;

  /// No description provided for @characterLabel.
  ///
  /// In en, this message translates to:
  /// **'Character'**
  String get characterLabel;

  /// No description provided for @characterOrigin.
  ///
  /// In en, this message translates to:
  /// **'Country of residence'**
  String get characterOrigin;

  /// No description provided for @eventTag.
  ///
  /// In en, this message translates to:
  /// **'NEW DEVELOPMENT'**
  String get eventTag;

  /// No description provided for @eventWaiting.
  ///
  /// In en, this message translates to:
  /// **'Time is paused until you choose.'**
  String get eventWaiting;

  /// No description provided for @followUpHint.
  ///
  /// In en, this message translates to:
  /// **'This will have a consequence later.'**
  String get followUpHint;

  /// No description provided for @appointmentShift.
  ///
  /// In en, this message translates to:
  /// **'Appointment (days)'**
  String get appointmentShift;

  /// No description provided for @noImmediateEffect.
  ///
  /// In en, this message translates to:
  /// **'No immediate effect'**
  String get noImmediateEffect;

  /// No description provided for @because.
  ///
  /// In en, this message translates to:
  /// **'On day {day} you chose “{choice}”.'**
  String because(int day, String choice);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
