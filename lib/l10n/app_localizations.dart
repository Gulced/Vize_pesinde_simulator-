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
  /// **'Visa Quest Simulator'**
  String get title;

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
  /// **'File strength'**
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

  /// No description provided for @prepare.
  ///
  /// In en, this message translates to:
  /// **'Prepare documents'**
  String get prepare;

  /// No description provided for @overtime.
  ///
  /// In en, this message translates to:
  /// **'Work overtime'**
  String get overtime;

  /// No description provided for @overtimeDetail.
  ///
  /// In en, this message translates to:
  /// **'+€{pay} · −15 energy · +8 stress · +3 performance'**
  String overtimeDetail(int pay);

  /// No description provided for @rest.
  ///
  /// In en, this message translates to:
  /// **'Take a break'**
  String get rest;

  /// No description provided for @restDetail.
  ///
  /// In en, this message translates to:
  /// **'+{energy} energy · −10 stress'**
  String restDetail(int energy);

  /// No description provided for @appointment.
  ///
  /// In en, this message translates to:
  /// **'Book an earlier appointment'**
  String get appointment;

  /// No description provided for @appointmentDetail.
  ///
  /// In en, this message translates to:
  /// **'−€250 · −1 leave · appointment in 14 days'**
  String get appointmentDetail;

  /// No description provided for @actions.
  ///
  /// In en, this message translates to:
  /// **'YOUR CHOICES'**
  String get actions;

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
  /// **'Go to the interview'**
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
  /// **'−€{fee} · −1 leave · appointment in {days} days'**
  String appointmentDynamic(int fee, int days);

  /// No description provided for @nextJourney.
  ///
  /// In en, this message translates to:
  /// **'Choose a new route'**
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

  /// No description provided for @focusEvent.
  ///
  /// In en, this message translates to:
  /// **'Focused on work'**
  String get focusEvent;

  /// No description provided for @familyEvent.
  ///
  /// In en, this message translates to:
  /// **'Spent time with family'**
  String get familyEvent;

  /// No description provided for @friendsEvent.
  ///
  /// In en, this message translates to:
  /// **'Met friends'**
  String get friendsEvent;

  /// No description provided for @supportEvent.
  ///
  /// In en, this message translates to:
  /// **'Your family sent support'**
  String get supportEvent;

  /// No description provided for @raiseEvent.
  ///
  /// In en, this message translates to:
  /// **'You got a raise'**
  String get raiseEvent;

  /// No description provided for @warningEvent.
  ///
  /// In en, this message translates to:
  /// **'You received a performance warning'**
  String get warningEvent;

  /// No description provided for @paperEvent.
  ///
  /// In en, this message translates to:
  /// **'Document prepared'**
  String get paperEvent;

  /// No description provided for @rejected.
  ///
  /// In en, this message translates to:
  /// **'Fictional result: refused'**
  String get rejected;

  /// No description provided for @fileScore.
  ///
  /// In en, this message translates to:
  /// **'file {score}/100'**
  String fileScore(int score);

  /// No description provided for @howToPlay.
  ///
  /// In en, this message translates to:
  /// **'You do one thing a day. Complete your file, book an appointment and attend on the day. Move time with the buttons below.'**
  String get howToPlay;

  /// No description provided for @adviceEvent.
  ///
  /// In en, this message translates to:
  /// **'Something happened: choose an option above.'**
  String get adviceEvent;

  /// No description provided for @adviceAttend.
  ///
  /// In en, this message translates to:
  /// **'Your appointment is today. Attend!'**
  String get adviceAttend;

  /// No description provided for @advicePlan.
  ///
  /// In en, this message translates to:
  /// **'This application is closed. Choose a new route.'**
  String get advicePlan;

  /// No description provided for @adviceRest.
  ///
  /// In en, this message translates to:
  /// **'You are running on empty. Take a break.'**
  String get adviceRest;

  /// No description provided for @adviceEarn.
  ///
  /// In en, this message translates to:
  /// **'Money is short. Work overtime or wait for payday.'**
  String get adviceEarn;

  /// No description provided for @advicePrepare.
  ///
  /// In en, this message translates to:
  /// **'Next document: {paper}.'**
  String advicePrepare(String paper);

  /// No description provided for @adviceTomorrow.
  ///
  /// In en, this message translates to:
  /// **'That is today\'s work done. Move to the next day.'**
  String get adviceTomorrow;

  /// No description provided for @adviceBook.
  ///
  /// In en, this message translates to:
  /// **'Your file is strong. Book an appointment now.'**
  String get adviceBook;

  /// No description provided for @adviceWait.
  ///
  /// In en, this message translates to:
  /// **'All set. Move on to your appointment.'**
  String get adviceWait;

  /// No description provided for @nothingToPrepare.
  ///
  /// In en, this message translates to:
  /// **'No document can be prepared right now'**
  String get nothingToPrepare;

  /// No description provided for @focus.
  ///
  /// In en, this message translates to:
  /// **'Focus on work'**
  String get focus;

  /// No description provided for @focusDetail.
  ///
  /// In en, this message translates to:
  /// **'−10 energy · +7 performance · +2 manager'**
  String get focusDetail;

  /// No description provided for @familyTime.
  ///
  /// In en, this message translates to:
  /// **'Spend time with family'**
  String get familyTime;

  /// No description provided for @familyDetail.
  ///
  /// In en, this message translates to:
  /// **'−€30 · −8 stress · stronger family tie'**
  String get familyDetail;

  /// No description provided for @friendTime.
  ///
  /// In en, this message translates to:
  /// **'Meet friends'**
  String get friendTime;

  /// No description provided for @friendDetail.
  ///
  /// In en, this message translates to:
  /// **'−€40 · −10 stress · stronger friendship'**
  String get friendDetail;

  /// No description provided for @fileStrength.
  ///
  /// In en, this message translates to:
  /// **'File strength'**
  String get fileStrength;

  /// No description provided for @thresholds.
  ///
  /// In en, this message translates to:
  /// **'{approve}+ strong file · {retry}+ can ask for more · below risks refusal'**
  String thresholds(int approve, int retry);

  /// No description provided for @fileNote.
  ///
  /// In en, this message translates to:
  /// **'Effect of events: {value}'**
  String fileNote(int value);

  /// No description provided for @onAppointmentDay.
  ///
  /// In en, this message translates to:
  /// **'Expected strength on appointment day: {value}/100'**
  String onAppointmentDay(int value);

  /// No description provided for @paperMissing.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get paperMissing;

  /// No description provided for @paperExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get paperExpired;

  /// No description provided for @paperValid.
  ///
  /// In en, this message translates to:
  /// **'Ready · valid until day {day}'**
  String paperValid(int day);

  /// No description provided for @paperLapses.
  ///
  /// In en, this message translates to:
  /// **'Expires before the appointment (day {day})'**
  String paperLapses(int day);

  /// No description provided for @validFor.
  ///
  /// In en, this message translates to:
  /// **'valid {days} days'**
  String validFor(int days);

  /// No description provided for @prepareShort.
  ///
  /// In en, this message translates to:
  /// **'Prepare'**
  String get prepareShort;

  /// No description provided for @actedToday.
  ///
  /// In en, this message translates to:
  /// **'You have used today. Move time forward.'**
  String get actedToday;

  /// No description provided for @payday.
  ///
  /// In en, this message translates to:
  /// **'Payday'**
  String get payday;

  /// No description provided for @reviewDay.
  ///
  /// In en, this message translates to:
  /// **'Work review'**
  String get reviewDay;

  /// No description provided for @appointmentShort.
  ///
  /// In en, this message translates to:
  /// **'Application appointment'**
  String get appointmentShort;

  /// No description provided for @expiresEntry.
  ///
  /// In en, this message translates to:
  /// **'Expires: {paper}'**
  String expiresEntry(String paper);

  /// No description provided for @managerPending.
  ///
  /// In en, this message translates to:
  /// **'Your manager will raise the leave'**
  String get managerPending;

  /// No description provided for @choicePending.
  ///
  /// In en, this message translates to:
  /// **'Result of “{choice}”'**
  String choicePending(String choice);

  /// No description provided for @nextFourWeeks.
  ///
  /// In en, this message translates to:
  /// **'The next four weeks'**
  String get nextFourWeeks;

  /// No description provided for @upcoming.
  ///
  /// In en, this message translates to:
  /// **'Coming up'**
  String get upcoming;

  /// No description provided for @approvalsCount.
  ///
  /// In en, this message translates to:
  /// **'Approved journeys'**
  String get approvalsCount;

  /// No description provided for @skills.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get skills;

  /// No description provided for @workAndTies.
  ///
  /// In en, this message translates to:
  /// **'Work and ties'**
  String get workAndTies;

  /// No description provided for @performance.
  ///
  /// In en, this message translates to:
  /// **'Work performance'**
  String get performance;

  /// No description provided for @performanceHint.
  ///
  /// In en, this message translates to:
  /// **'70+ with a good manager tie brings a raise every 60 days.'**
  String get performanceHint;

  /// No description provided for @relationshipHint.
  ///
  /// In en, this message translates to:
  /// **'A raise needs at least 60.'**
  String get relationshipHint;

  /// No description provided for @familyTie.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get familyTie;

  /// No description provided for @familyHint.
  ///
  /// In en, this message translates to:
  /// **'At 75+ they help out on payday.'**
  String get familyHint;

  /// No description provided for @friendTie.
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get friendTie;

  /// No description provided for @friendHint.
  ///
  /// In en, this message translates to:
  /// **'At 75+ your booking costs half.'**
  String get friendHint;

  /// No description provided for @milestones.
  ///
  /// In en, this message translates to:
  /// **'Milestones'**
  String get milestones;

  /// No description provided for @goalFirstPaper.
  ///
  /// In en, this message translates to:
  /// **'Prepare your first document'**
  String get goalFirstPaper;

  /// No description provided for @goalFullFile.
  ///
  /// In en, this message translates to:
  /// **'Reach a file strength of 100'**
  String get goalFullFile;

  /// No description provided for @goalFirstApproval.
  ///
  /// In en, this message translates to:
  /// **'Get your first approval'**
  String get goalFirstApproval;

  /// No description provided for @goalRaise.
  ///
  /// In en, this message translates to:
  /// **'Earn a raise'**
  String get goalRaise;

  /// No description provided for @goalTies.
  ///
  /// In en, this message translates to:
  /// **'Family and friends both 80+'**
  String get goalTies;

  /// No description provided for @goalTraveller.
  ///
  /// In en, this message translates to:
  /// **'{count} approved journeys'**
  String goalTraveller(int count);

  /// No description provided for @createCharacter.
  ///
  /// In en, this message translates to:
  /// **'Make your character'**
  String get createCharacter;

  /// No description provided for @startCareer.
  ///
  /// In en, this message translates to:
  /// **'Start career'**
  String get startCareer;

  /// No description provided for @characterName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get characterName;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @lookSkin.
  ///
  /// In en, this message translates to:
  /// **'Skin'**
  String get lookSkin;

  /// No description provided for @lookHair.
  ///
  /// In en, this message translates to:
  /// **'Hair'**
  String get lookHair;

  /// No description provided for @lookHairColor.
  ///
  /// In en, this message translates to:
  /// **'Hair colour'**
  String get lookHairColor;

  /// No description provided for @lookEyes.
  ///
  /// In en, this message translates to:
  /// **'Eye colour'**
  String get lookEyes;

  /// No description provided for @lookGlasses.
  ///
  /// In en, this message translates to:
  /// **'Glasses'**
  String get lookGlasses;

  /// No description provided for @lookOutfit.
  ///
  /// In en, this message translates to:
  /// **'Outfit'**
  String get lookOutfit;

  /// No description provided for @pointsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} points left'**
  String pointsLeft(int count);

  /// No description provided for @organisation.
  ///
  /// In en, this message translates to:
  /// **'Organisation'**
  String get organisation;

  /// No description provided for @organisationHint.
  ///
  /// In en, this message translates to:
  /// **'Documents take less energy.'**
  String get organisationHint;

  /// No description provided for @communication.
  ///
  /// In en, this message translates to:
  /// **'Communication'**
  String get communication;

  /// No description provided for @communicationHint.
  ///
  /// In en, this message translates to:
  /// **'Ties grow faster and leave upsets your manager less.'**
  String get communicationHint;

  /// No description provided for @stamina.
  ///
  /// In en, this message translates to:
  /// **'Stamina'**
  String get stamina;

  /// No description provided for @staminaHint.
  ///
  /// In en, this message translates to:
  /// **'Breaks restore more energy.'**
  String get staminaHint;

  /// No description provided for @tabOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get tabOverview;

  /// No description provided for @tabFiles.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get tabFiles;

  /// No description provided for @tabCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get tabCalendar;

  /// No description provided for @tabLife.
  ///
  /// In en, this message translates to:
  /// **'Character'**
  String get tabLife;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Next key day'**
  String get skip;

  /// No description provided for @dayShort.
  ///
  /// In en, this message translates to:
  /// **'+1 day'**
  String get dayShort;

  /// No description provided for @weekShort.
  ///
  /// In en, this message translates to:
  /// **'+1 week'**
  String get weekShort;

  /// No description provided for @familyEffect.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get familyEffect;

  /// No description provided for @friendEffect.
  ///
  /// In en, this message translates to:
  /// **'Friendship'**
  String get friendEffect;

  /// No description provided for @costLine.
  ///
  /// In en, this message translates to:
  /// **'−€{cost} · −{energy} energy'**
  String costLine(int cost, int energy);

  /// No description provided for @difficulty.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get difficulty;

  /// No description provided for @relaxed.
  ///
  /// In en, this message translates to:
  /// **'Relaxed'**
  String get relaxed;

  /// No description provided for @balanced.
  ///
  /// In en, this message translates to:
  /// **'Balanced'**
  String get balanced;

  /// No description provided for @realistic.
  ///
  /// In en, this message translates to:
  /// **'Realistic'**
  String get realistic;

  /// No description provided for @relaxedHint.
  ///
  /// In en, this message translates to:
  /// **'A file with one gap can still pass. Full savings, plenty of leave, earlier appointments, longer-lasting documents.'**
  String get relaxedHint;

  /// No description provided for @balancedHint.
  ///
  /// In en, this message translates to:
  /// **'A high chance needs an almost complete file. Less savings and slightly costlier living.'**
  String get balancedHint;

  /// No description provided for @realisticHint.
  ///
  /// In en, this message translates to:
  /// **'A flawless file, thin savings, a close appointment, short-lived documents and frequent events. A fictional game challenge only; it does not predict real visa outcomes.'**
  String get realisticHint;

  /// No description provided for @officer.
  ///
  /// In en, this message translates to:
  /// **'Officer'**
  String get officer;

  /// No description provided for @questionNumber.
  ///
  /// In en, this message translates to:
  /// **'Question {current}/{total}'**
  String questionNumber(int current, int total);

  /// No description provided for @contradicts.
  ///
  /// In en, this message translates to:
  /// **'Your file contradicts this'**
  String get contradicts;

  /// No description provided for @interviewNote.
  ///
  /// In en, this message translates to:
  /// **'A fictional interview. Keep your answers consistent with your file and history.'**
  String get interviewNote;

  /// No description provided for @resultBreakdown.
  ///
  /// In en, this message translates to:
  /// **'File {file} · interview −{lost}'**
  String resultBreakdown(int file, int lost);

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @interviewEvent.
  ///
  /// In en, this message translates to:
  /// **'Interview'**
  String get interviewEvent;

  /// No description provided for @planTrip.
  ///
  /// In en, this message translates to:
  /// **'Plan your trip: {city}'**
  String planTrip(String city);

  /// No description provided for @departure.
  ///
  /// In en, this message translates to:
  /// **'Departure'**
  String get departure;

  /// No description provided for @inDays.
  ///
  /// In en, this message translates to:
  /// **'In {days} days'**
  String inDays(int days);

  /// No description provided for @tripLength.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get tripLength;

  /// No description provided for @dayCount.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String dayCount(int days);

  /// No description provided for @flight.
  ///
  /// In en, this message translates to:
  /// **'Flight'**
  String get flight;

  /// No description provided for @direct.
  ///
  /// In en, this message translates to:
  /// **'Direct'**
  String get direct;

  /// No description provided for @connecting.
  ///
  /// In en, this message translates to:
  /// **'With a stopover'**
  String get connecting;

  /// No description provided for @stay.
  ///
  /// In en, this message translates to:
  /// **'Accommodation'**
  String get stay;

  /// No description provided for @hostel.
  ///
  /// In en, this message translates to:
  /// **'Hostel'**
  String get hostel;

  /// No description provided for @hotel.
  ///
  /// In en, this message translates to:
  /// **'Hotel'**
  String get hotel;

  /// No description provided for @friendsHome.
  ///
  /// In en, this message translates to:
  /// **'A friend\'s home'**
  String get friendsHome;

  /// No description provided for @tripCost.
  ///
  /// In en, this message translates to:
  /// **'Total €{price} · {days} days of leave'**
  String tripCost(int price, int days);

  /// No description provided for @needLeave.
  ///
  /// In en, this message translates to:
  /// **'You need {days} days of leave.'**
  String needLeave(int days);

  /// No description provided for @needFriend.
  ///
  /// In en, this message translates to:
  /// **'Your friendship tie must be at least 75.'**
  String get needFriend;

  /// No description provided for @needMoney.
  ///
  /// In en, this message translates to:
  /// **'Not enough budget. You could work overtime.'**
  String get needMoney;

  /// No description provided for @book.
  ///
  /// In en, this message translates to:
  /// **'Book flight and bed'**
  String get book;

  /// No description provided for @tripNote.
  ///
  /// In en, this message translates to:
  /// **'Prices are fictional. The trip is optional; choosing a new route leaves this approval unused.'**
  String get tripNote;

  /// No description provided for @tripBooked.
  ///
  /// In en, this message translates to:
  /// **'Booked: you leave on day {day}.'**
  String tripBooked(int day);

  /// No description provided for @momentNumber.
  ///
  /// In en, this message translates to:
  /// **'Moment {current}/{total}'**
  String momentNumber(int current, int total);

  /// No description provided for @tripDone.
  ///
  /// In en, this message translates to:
  /// **'Trip completed'**
  String get tripDone;

  /// No description provided for @bookingEvent.
  ///
  /// In en, this message translates to:
  /// **'Flight and accommodation booked'**
  String get bookingEvent;

  /// No description provided for @adviceTravel.
  ///
  /// In en, this message translates to:
  /// **'You are away. Live the moment above.'**
  String get adviceTravel;

  /// No description provided for @firstTrip.
  ///
  /// In en, this message translates to:
  /// **'Complete your first trip'**
  String get firstTrip;

  /// No description provided for @adviceTrip.
  ///
  /// In en, this message translates to:
  /// **'You are approved. Plan your trip or choose a new route.'**
  String get adviceTrip;

  /// No description provided for @tabPeople.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get tabPeople;

  /// No description provided for @people.
  ///
  /// In en, this message translates to:
  /// **'People around you'**
  String get people;

  /// No description provided for @wantsToTalk.
  ///
  /// In en, this message translates to:
  /// **'Would like a word'**
  String get wantsToTalk;

  /// No description provided for @talkAgain.
  ///
  /// In en, this message translates to:
  /// **'You can talk again in {days} days.'**
  String talkAgain(int days);

  /// No description provided for @news.
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get news;

  /// No description provided for @newsDay.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String newsDay(int day);

  /// No description provided for @inEffect.
  ///
  /// In en, this message translates to:
  /// **'in effect'**
  String get inEffect;

  /// No description provided for @newsNote.
  ///
  /// In en, this message translates to:
  /// **'The news is fictional and only affects the game.'**
  String get newsNote;

  /// No description provided for @talkEvent.
  ///
  /// In en, this message translates to:
  /// **'Talk'**
  String get talkEvent;

  /// No description provided for @adviceNoLeave.
  ///
  /// In en, this message translates to:
  /// **'You are out of leave. It renews on day {day}; until then you cannot book.'**
  String adviceNoLeave(int day);

  /// No description provided for @newYearEvent.
  ///
  /// In en, this message translates to:
  /// **'New year: {days} days of annual leave'**
  String newYearEvent(int days);

  /// No description provided for @leaveRenews.
  ///
  /// In en, this message translates to:
  /// **'Annual leave renews'**
  String get leaveRenews;

  /// No description provided for @career.
  ///
  /// In en, this message translates to:
  /// **'Career · year {year}'**
  String career(int year);

  /// No description provided for @cityGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal by year end: {done}/{target} cities'**
  String cityGoal(int done, int target);

  /// No description provided for @careerNote.
  ///
  /// In en, this message translates to:
  /// **'See five different cities within three years. Trips use annual leave, so plan where and when to go.'**
  String get careerNote;

  /// No description provided for @careerWon.
  ///
  /// In en, this message translates to:
  /// **'Career complete: you saw five different cities.'**
  String get careerWon;

  /// No description provided for @careerEnded.
  ///
  /// In en, this message translates to:
  /// **'Three years are up: {done}/5 cities. Keep playing or start a new career.'**
  String careerEnded(int done);

  /// No description provided for @visited.
  ///
  /// In en, this message translates to:
  /// **'Visited'**
  String get visited;

  /// No description provided for @helpTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings, help and privacy'**
  String get helpTitle;

  /// No description provided for @howTitle.
  ///
  /// In en, this message translates to:
  /// **'How to play'**
  String get howTitle;

  /// No description provided for @howBody.
  ///
  /// In en, this message translates to:
  /// **'The aim is the visa. You do one thing a day, and each move raises or lowers your chance. Prepare the route’s papers before they lapse, book, and answer consistently with your file. The decision is drawn from the chance you see. After an approval, plan your trip. Try to see five cities in three years; each trip uses annual leave.'**
  String get howBody;

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutTitle;

  /// No description provided for @aboutBody.
  ///
  /// In en, this message translates to:
  /// **'Visa Quest Simulator is a fictional life and application game. The fees, waiting times, questions and results used for each country are invented; they do not describe real visa rules, statistics or outcomes. For a real application, check official sources.'**
  String get aboutBody;

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacyTitle;

  /// No description provided for @privacyBody.
  ///
  /// In en, this message translates to:
  /// **'There is no account. What you enter, your character\'s name and your saves stay on this device; deleting the app or the site\'s data deletes them. On iPhone and iPad, Google\'s ad service is used for small banners and for rewarded videos you may choose to watch; it can collect device and usage information. Personalised ads are not requested. If you buy premium, Apple handles the payment and no adverts are shown.'**
  String get privacyBody;

  /// No description provided for @licences.
  ///
  /// In en, this message translates to:
  /// **'Open source licences'**
  String get licences;

  /// No description provided for @soundEffects.
  ///
  /// In en, this message translates to:
  /// **'Sound effects'**
  String get soundEffects;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @stampApproved.
  ///
  /// In en, this message translates to:
  /// **'APPROVED'**
  String get stampApproved;

  /// No description provided for @stampMore.
  ///
  /// In en, this message translates to:
  /// **'MORE'**
  String get stampMore;

  /// No description provided for @stampRejected.
  ///
  /// In en, this message translates to:
  /// **'REFUSED'**
  String get stampRejected;

  /// No description provided for @lookFacial.
  ///
  /// In en, this message translates to:
  /// **'Moustache / beard'**
  String get lookFacial;

  /// No description provided for @startStrain.
  ///
  /// In en, this message translates to:
  /// **'Starting strain'**
  String get startStrain;

  /// No description provided for @talkLater.
  ///
  /// In en, this message translates to:
  /// **'Deal with what is in front of you first.'**
  String get talkLater;

  /// No description provided for @lookBuild.
  ///
  /// In en, this message translates to:
  /// **'Build'**
  String get lookBuild;

  /// No description provided for @tutorialWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome!'**
  String get tutorialWelcome;

  /// No description provided for @tutorialWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'I am Nur. Your goal is five cities in three years. You do one thing a day; shall we take the first steps together?'**
  String get tutorialWelcomeBody;

  /// No description provided for @tutorialStart.
  ///
  /// In en, this message translates to:
  /// **'Let us start'**
  String get tutorialStart;

  /// No description provided for @tutorialPrepare.
  ///
  /// In en, this message translates to:
  /// **'First step: a document'**
  String get tutorialPrepare;

  /// No description provided for @tutorialPrepareBody.
  ///
  /// In en, this message translates to:
  /// **'Scroll down and tap the “Prepare documents” card, or use the Documents tab.'**
  String get tutorialPrepareBody;

  /// No description provided for @tutorialAdvance.
  ///
  /// In en, this message translates to:
  /// **'Time is yours'**
  String get tutorialAdvance;

  /// No description provided for @tutorialAdvanceBody.
  ///
  /// In en, this message translates to:
  /// **'That was today’s task. Tap “+1 day” below to move on.'**
  String get tutorialAdvanceBody;

  /// No description provided for @tutorialFiles.
  ///
  /// In en, this message translates to:
  /// **'Look at your file'**
  String get tutorialFiles;

  /// No description provided for @tutorialFilesBody.
  ///
  /// In en, this message translates to:
  /// **'Open the Documents tab to see what is missing and when each paper runs out.'**
  String get tutorialFilesBody;

  /// No description provided for @tutorialBook.
  ///
  /// In en, this message translates to:
  /// **'Appointment and interview'**
  String get tutorialBook;

  /// No description provided for @tutorialBookBody.
  ///
  /// In en, this message translates to:
  /// **'Book an appointment as your file grows. On the day, sit the interview and keep your answers true to your file.'**
  String get tutorialBookBody;

  /// No description provided for @tutorialDone.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get tutorialDone;

  /// No description provided for @tutorialSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get tutorialSkip;

  /// No description provided for @tutorialAgain.
  ///
  /// In en, this message translates to:
  /// **'Show the tutorial again'**
  String get tutorialAgain;

  /// No description provided for @music.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get music;

  /// No description provided for @papersNeeded.
  ///
  /// In en, this message translates to:
  /// **'Required documents'**
  String get papersNeeded;

  /// No description provided for @yourRecord.
  ///
  /// In en, this message translates to:
  /// **'Your record'**
  String get yourRecord;

  /// No description provided for @noApplications.
  ///
  /// In en, this message translates to:
  /// **'No interview result for this country yet.'**
  String get noApplications;

  /// No description provided for @visitedCity.
  ///
  /// In en, this message translates to:
  /// **'You have visited this city.'**
  String get visitedCity;

  /// No description provided for @feeTrend.
  ///
  /// In en, this message translates to:
  /// **'Appointment fee over time'**
  String get feeTrend;

  /// No description provided for @waitTrend.
  ///
  /// In en, this message translates to:
  /// **'Appointment wait over time (days)'**
  String get waitTrend;

  /// No description provided for @historyCharts.
  ///
  /// In en, this message translates to:
  /// **'History charts'**
  String get historyCharts;

  /// No description provided for @chartEmpty.
  ///
  /// In en, this message translates to:
  /// **'Let some time pass to draw this chart.'**
  String get chartEmpty;

  /// No description provided for @chartPoint.
  ///
  /// In en, this message translates to:
  /// **'Day {day}: {value}'**
  String chartPoint(int day, String value);

  /// No description provided for @stampReady.
  ///
  /// In en, this message translates to:
  /// **'FILED'**
  String get stampReady;

  /// No description provided for @stampMissing.
  ///
  /// In en, this message translates to:
  /// **'NONE'**
  String get stampMissing;

  /// No description provided for @stampExpired.
  ///
  /// In en, this message translates to:
  /// **'LAPSED'**
  String get stampExpired;

  /// No description provided for @stampDue.
  ///
  /// In en, this message translates to:
  /// **'CHECK'**
  String get stampDue;

  /// No description provided for @visaChance.
  ///
  /// In en, this message translates to:
  /// **'Visa chance'**
  String get visaChance;

  /// No description provided for @chanceNote.
  ///
  /// In en, this message translates to:
  /// **'A fictional game figure; it shows no real outcome.'**
  String get chanceNote;

  /// No description provided for @factorCountry.
  ///
  /// In en, this message translates to:
  /// **'Country conditions'**
  String get factorCountry;

  /// No description provided for @factorSavings.
  ///
  /// In en, this message translates to:
  /// **'Savings'**
  String get factorSavings;

  /// No description provided for @factorSurplus.
  ///
  /// In en, this message translates to:
  /// **'Money left each month'**
  String get factorSurplus;

  /// No description provided for @factorWork.
  ///
  /// In en, this message translates to:
  /// **'Work performance'**
  String get factorWork;

  /// No description provided for @factorRecord.
  ///
  /// In en, this message translates to:
  /// **'Application record'**
  String get factorRecord;

  /// No description provided for @chanceByCountry.
  ///
  /// In en, this message translates to:
  /// **'Your chance by country'**
  String get chanceByCountry;

  /// No description provided for @chanceByCountryNote.
  ///
  /// In en, this message translates to:
  /// **'With a complete file, as you stand today.'**
  String get chanceByCountryNote;

  /// No description provided for @withFullFile.
  ///
  /// In en, this message translates to:
  /// **'{value}% with a full file'**
  String withFullFile(int value);

  /// No description provided for @chancePercent.
  ///
  /// In en, this message translates to:
  /// **'{value}%'**
  String chancePercent(int value);

  /// No description provided for @factorCondition.
  ///
  /// In en, this message translates to:
  /// **'Route condition'**
  String get factorCondition;

  /// No description provided for @factorProfession.
  ///
  /// In en, this message translates to:
  /// **'Work situation'**
  String get factorProfession;

  /// No description provided for @factorSeniority.
  ///
  /// In en, this message translates to:
  /// **'Time in the job'**
  String get factorSeniority;

  /// No description provided for @routeCondition.
  ///
  /// In en, this message translates to:
  /// **'What this route looks for'**
  String get routeCondition;

  /// No description provided for @conditionMet.
  ///
  /// In en, this message translates to:
  /// **'Met'**
  String get conditionMet;

  /// No description provided for @conditionMissed.
  ///
  /// In en, this message translates to:
  /// **'Not met'**
  String get conditionMissed;

  /// No description provided for @conditionCushion.
  ///
  /// In en, this message translates to:
  /// **'Savings of at least five times the appointment fee.'**
  String get conditionCushion;

  /// No description provided for @conditionSteady.
  ///
  /// In en, this message translates to:
  /// **'At least 24 months in the same job; a student needs strong family support (60+).'**
  String get conditionSteady;

  /// No description provided for @conditionFreshBank.
  ///
  /// In en, this message translates to:
  /// **'An account statement issued in the last 14 days.'**
  String get conditionFreshBank;

  /// No description provided for @conditionCleanRecord.
  ///
  /// In en, this message translates to:
  /// **'No refusal on record and an orderly file (Organisation 2+).'**
  String get conditionCleanRecord;

  /// No description provided for @conditionHomeTies.
  ///
  /// In en, this message translates to:
  /// **'Strong family ties to come back to (60+).'**
  String get conditionHomeTies;

  /// No description provided for @employmentSalaried.
  ///
  /// In en, this message translates to:
  /// **'Salaried'**
  String get employmentSalaried;

  /// No description provided for @employmentOwner.
  ///
  /// In en, this message translates to:
  /// **'Own business'**
  String get employmentOwner;

  /// No description provided for @employmentStudent.
  ///
  /// In en, this message translates to:
  /// **'Student'**
  String get employmentStudent;

  /// No description provided for @tenureLine.
  ///
  /// In en, this message translates to:
  /// **'{kind} · {months} months'**
  String tenureLine(String kind, int months);

  /// No description provided for @professionSalaried.
  ///
  /// In en, this message translates to:
  /// **'Salaried: the longer in the job, the better.'**
  String get professionSalaried;

  /// No description provided for @professionOwner.
  ///
  /// In en, this message translates to:
  /// **'Own business: savings and the age of the business count.'**
  String get professionOwner;

  /// No description provided for @professionStudent.
  ///
  /// In en, this message translates to:
  /// **'Student: family support counts.'**
  String get professionStudent;

  /// No description provided for @conditionRested.
  ///
  /// In en, this message translates to:
  /// **'At least 6 days of annual leave unused.'**
  String get conditionRested;

  /// No description provided for @conditionTravelled.
  ///
  /// In en, this message translates to:
  /// **'At least one application approved before.'**
  String get conditionTravelled;

  /// No description provided for @fictionNotice.
  ///
  /// In en, this message translates to:
  /// **'This game is entirely fiction. It tells you nothing about real visa applications: the rules, fees and percentages are fictional and predict no real outcome.'**
  String get fictionNotice;

  /// No description provided for @fictionAccept.
  ///
  /// In en, this message translates to:
  /// **'Got it, start'**
  String get fictionAccept;

  /// No description provided for @careerLine.
  ///
  /// In en, this message translates to:
  /// **'{place} · day {day}'**
  String careerLine(String place, int day);

  /// No description provided for @openEnvelope.
  ///
  /// In en, this message translates to:
  /// **'Open the envelope'**
  String get openEnvelope;

  /// No description provided for @envelopeArrived.
  ///
  /// In en, this message translates to:
  /// **'Your passport is back.'**
  String get envelopeArrived;

  /// No description provided for @verdictApproved.
  ///
  /// In en, this message translates to:
  /// **'Visa approved!'**
  String get verdictApproved;

  /// No description provided for @verdictMore.
  ///
  /// In en, this message translates to:
  /// **'More documents needed'**
  String get verdictMore;

  /// No description provided for @verdictRejected.
  ///
  /// In en, this message translates to:
  /// **'Not this time'**
  String get verdictRejected;

  /// No description provided for @letterGreeting.
  ///
  /// In en, this message translates to:
  /// **'Dear {name},'**
  String letterGreeting(String name);

  /// No description provided for @letterApproved.
  ///
  /// In en, this message translates to:
  /// **'Your application is approved. The visa is in your passport. Safe travels.'**
  String get letterApproved;

  /// No description provided for @letterMore.
  ///
  /// In en, this message translates to:
  /// **'Your file was not enough to decide on. Complete what is missing and book again.'**
  String get letterMore;

  /// No description provided for @letterRejected.
  ///
  /// In en, this message translates to:
  /// **'Your application was not approved this time. You may apply again with a stronger file.'**
  String get letterRejected;

  /// No description provided for @chanceAtDecision.
  ///
  /// In en, this message translates to:
  /// **'Your chance at the decision: {value}%'**
  String chanceAtDecision(int value);

  /// No description provided for @toImprove.
  ///
  /// In en, this message translates to:
  /// **'To strengthen your file'**
  String get toImprove;

  /// No description provided for @noWeakness.
  ///
  /// In en, this message translates to:
  /// **'Your file had no clear weakness; luck was not with you this time.'**
  String get noWeakness;

  /// No description provided for @weakPapers.
  ///
  /// In en, this message translates to:
  /// **'Prepare the missing or expired papers.'**
  String get weakPapers;

  /// No description provided for @weakContradiction.
  ///
  /// In en, this message translates to:
  /// **'Answer clearly, and as your file supports.'**
  String get weakContradiction;

  /// No description provided for @weakSavings.
  ///
  /// In en, this message translates to:
  /// **'Save more: at least four appointment fees.'**
  String get weakSavings;

  /// No description provided for @weakWork.
  ///
  /// In en, this message translates to:
  /// **'Get your work performance back up.'**
  String get weakWork;

  /// No description provided for @stepPapers.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get stepPapers;

  /// No description provided for @stepBooked.
  ///
  /// In en, this message translates to:
  /// **'Booking'**
  String get stepBooked;

  /// No description provided for @stepInterview.
  ///
  /// In en, this message translates to:
  /// **'Interview'**
  String get stepInterview;

  /// No description provided for @stepDecision.
  ///
  /// In en, this message translates to:
  /// **'Decision'**
  String get stepDecision;

  /// No description provided for @stepTrip.
  ///
  /// In en, this message translates to:
  /// **'Trip'**
  String get stepTrip;

  /// No description provided for @visaType.
  ///
  /// In en, this message translates to:
  /// **'Visa type'**
  String get visaType;

  /// No description provided for @visaTourist.
  ///
  /// In en, this message translates to:
  /// **'Tourist'**
  String get visaTourist;

  /// No description provided for @visaBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get visaBusiness;

  /// No description provided for @visaFamily.
  ///
  /// In en, this message translates to:
  /// **'Family visit'**
  String get visaFamily;

  /// No description provided for @visaStudy.
  ///
  /// In en, this message translates to:
  /// **'Study'**
  String get visaStudy;

  /// No description provided for @visaTouristHint.
  ///
  /// In en, this message translates to:
  /// **'The route’s usual papers.'**
  String get visaTouristHint;

  /// No description provided for @visaBusinessHint.
  ///
  /// In en, this message translates to:
  /// **'Needs an invitation; work performance should be 60+.'**
  String get visaBusinessHint;

  /// No description provided for @visaFamilyHint.
  ///
  /// In en, this message translates to:
  /// **'An invitation instead of lodging; family ties should be 60+.'**
  String get visaFamilyHint;

  /// No description provided for @visaStudyHint.
  ///
  /// In en, this message translates to:
  /// **'Needs an acceptance (invitation); harder if you are not a student.'**
  String get visaStudyHint;

  /// No description provided for @visaLocked.
  ///
  /// In en, this message translates to:
  /// **'The type is fixed once an appointment is booked.'**
  String get visaLocked;

  /// No description provided for @factorPurpose.
  ///
  /// In en, this message translates to:
  /// **'Purpose'**
  String get factorPurpose;

  /// No description provided for @weakPurpose.
  ///
  /// In en, this message translates to:
  /// **'Your purpose is not supported: change the type or meet its demand.'**
  String get weakPurpose;

  /// No description provided for @crossroads.
  ///
  /// In en, this message translates to:
  /// **'A fork in the road'**
  String get crossroads;

  /// No description provided for @crossroadsBody.
  ///
  /// In en, this message translates to:
  /// **'Every decision opens a new path. Where from here?'**
  String get crossroadsBody;

  /// No description provided for @pathAppeal.
  ///
  /// In en, this message translates to:
  /// **'Appeal'**
  String get pathAppeal;

  /// No description provided for @pathAppealHint.
  ///
  /// In en, this message translates to:
  /// **'€{fee} · answer in {days} days · {chance}% chance'**
  String pathAppealHint(int fee, int days, int chance);

  /// No description provided for @pathRetry.
  ///
  /// In en, this message translates to:
  /// **'Strengthen the file'**
  String get pathRetry;

  /// No description provided for @pathRetryHint.
  ///
  /// In en, this message translates to:
  /// **'Go back to your papers, then book again.'**
  String get pathRetryHint;

  /// No description provided for @pathCountry.
  ///
  /// In en, this message translates to:
  /// **'Try another country'**
  String get pathCountry;

  /// No description provided for @pathCountryHint.
  ///
  /// In en, this message translates to:
  /// **'Your record comes with you; route papers start over.'**
  String get pathCountryHint;

  /// No description provided for @appealPending.
  ///
  /// In en, this message translates to:
  /// **'Your appeal is under review: answer on day {day}.'**
  String appealPending(int day);

  /// No description provided for @appealEvent.
  ///
  /// In en, this message translates to:
  /// **'Appeal sent'**
  String get appealEvent;

  /// No description provided for @appealLostEvent.
  ///
  /// In en, this message translates to:
  /// **'Appeal refused'**
  String get appealLostEvent;

  /// No description provided for @visaChosen.
  ///
  /// In en, this message translates to:
  /// **'Visa type chosen: {type}'**
  String visaChosen(String type);

  /// No description provided for @careerPath.
  ///
  /// In en, this message translates to:
  /// **'Your path'**
  String get careerPath;

  /// No description provided for @careerPathEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your first big decision will show here.'**
  String get careerPathEmpty;

  /// No description provided for @passportPages.
  ///
  /// In en, this message translates to:
  /// **'Passport stamps'**
  String get passportPages;

  /// No description provided for @passportEmpty.
  ///
  /// In en, this message translates to:
  /// **'No stamps yet. Your first visa lands here.'**
  String get passportEmpty;

  /// No description provided for @stampVisa.
  ///
  /// In en, this message translates to:
  /// **'VISA'**
  String get stampVisa;

  /// No description provided for @stampEntry.
  ///
  /// In en, this message translates to:
  /// **'ENTRY'**
  String get stampEntry;

  /// No description provided for @money.
  ///
  /// In en, this message translates to:
  /// **'€{amount}'**
  String money(String amount);

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Every decision opens a new path.'**
  String get splashTagline;

  /// No description provided for @reviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Your application is under review'**
  String get reviewTitle;

  /// No description provided for @reviewAppealTitle.
  ///
  /// In en, this message translates to:
  /// **'Your appeal is under review'**
  String get reviewAppealTitle;

  /// No description provided for @reviewStory.
  ///
  /// In en, this message translates to:
  /// **'Time in the story'**
  String get reviewStory;

  /// No description provided for @reviewStoryDays.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String reviewStoryDays(int days);

  /// No description provided for @reviewReal.
  ///
  /// In en, this message translates to:
  /// **'Real waiting time'**
  String get reviewReal;

  /// No description provided for @reviewNote.
  ///
  /// In en, this message translates to:
  /// **'Keep playing meanwhile; the clock runs even with the app closed. The video that shortens the wait is optional.'**
  String get reviewNote;

  /// No description provided for @reviewReady.
  ///
  /// In en, this message translates to:
  /// **'The decision is ready.'**
  String get reviewReady;

  /// No description provided for @boostAd.
  ///
  /// In en, this message translates to:
  /// **'Watch a video: −{time}'**
  String boostAd(String time);

  /// No description provided for @boostNote.
  ///
  /// In en, this message translates to:
  /// **'Shortens the wait only, never the result. Left: {left}.'**
  String boostNote(int left);

  /// No description provided for @remindMe.
  ///
  /// In en, this message translates to:
  /// **'Tell me when it is ready'**
  String get remindMe;

  /// No description provided for @reminderSet.
  ///
  /// In en, this message translates to:
  /// **'Reminder set'**
  String get reminderSet;

  /// No description provided for @reminderRefused.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off. You can allow them in Settings.'**
  String get reminderRefused;

  /// No description provided for @reminderTitle.
  ///
  /// In en, this message translates to:
  /// **'It is time'**
  String get reminderTitle;

  /// No description provided for @reminderBody.
  ///
  /// In en, this message translates to:
  /// **'Your decision is waiting for you.'**
  String get reminderBody;

  /// No description provided for @whatsNew.
  ///
  /// In en, this message translates to:
  /// **'What’s new'**
  String get whatsNew;

  /// No description provided for @whatsNewBody.
  ///
  /// In en, this message translates to:
  /// **'• Visa types: tourist, business, family visit, study\n• A fork after a refusal, with appeals\n• Passport stamps and your career path\n• Decisions now take real time\n• New opening, calmer design and euros'**
  String get whatsNewBody;

  /// No description provided for @offlineTitle.
  ///
  /// In en, this message translates to:
  /// **'An internet connection is needed'**
  String get offlineTitle;

  /// No description provided for @offlineBody.
  ///
  /// In en, this message translates to:
  /// **'Visa Quest Simulator is free thanks to adverts; connect to play. Your progress is saved.'**
  String get offlineBody;

  /// No description provided for @adviceReview.
  ///
  /// In en, this message translates to:
  /// **'Your decision is on its way. Meanwhile, get on with your life.'**
  String get adviceReview;

  /// No description provided for @splashPassport.
  ///
  /// In en, this message translates to:
  /// **'PASSPORT'**
  String get splashPassport;

  /// No description provided for @splashStamp.
  ///
  /// In en, this message translates to:
  /// **'APPROVED'**
  String get splashStamp;

  /// No description provided for @showAll.
  ///
  /// In en, this message translates to:
  /// **'Show all ({count})'**
  String showAll(int count);

  /// No description provided for @noteDay.
  ///
  /// In en, this message translates to:
  /// **'The calendar won’t wait.'**
  String get noteDay;

  /// No description provided for @noteMoneyLow.
  ///
  /// In en, this message translates to:
  /// **'Wallet on a diet.'**
  String get noteMoneyLow;

  /// No description provided for @noteMoneyMid.
  ///
  /// In en, this message translates to:
  /// **'Getting by.'**
  String get noteMoneyMid;

  /// No description provided for @noteMoneyHigh.
  ///
  /// In en, this message translates to:
  /// **'Wallet is smiling.'**
  String get noteMoneyHigh;

  /// No description provided for @noteEnergyLow.
  ///
  /// In en, this message translates to:
  /// **'Battery nearly flat.'**
  String get noteEnergyLow;

  /// No description provided for @noteEnergyMid.
  ///
  /// In en, this message translates to:
  /// **'Tea would help.'**
  String get noteEnergyMid;

  /// No description provided for @noteEnergyHigh.
  ///
  /// In en, this message translates to:
  /// **'Fresh as a daisy.'**
  String get noteEnergyHigh;

  /// No description provided for @noteStressHigh.
  ///
  /// In en, this message translates to:
  /// **'Dreaming of paperwork.'**
  String get noteStressHigh;

  /// No description provided for @noteStressMid.
  ///
  /// In en, this message translates to:
  /// **'A bit tense.'**
  String get noteStressMid;

  /// No description provided for @noteStressLow.
  ///
  /// In en, this message translates to:
  /// **'Calm as a pond.'**
  String get noteStressLow;

  /// No description provided for @noteLeaveNone.
  ///
  /// In en, this message translates to:
  /// **'The boss says no.'**
  String get noteLeaveNone;

  /// No description provided for @noteLeaveFew.
  ///
  /// In en, this message translates to:
  /// **'Spend them wisely.'**
  String get noteLeaveFew;

  /// No description provided for @noteLeaveMany.
  ///
  /// In en, this message translates to:
  /// **'Holiday in the air.'**
  String get noteLeaveMany;

  /// No description provided for @bagCalm.
  ///
  /// In en, this message translates to:
  /// **'I’m ready. Wheels oiled.'**
  String get bagCalm;

  /// No description provided for @bagHappy.
  ///
  /// In en, this message translates to:
  /// **'At this rate you’ll take me along!'**
  String get bagHappy;

  /// No description provided for @bagWorried.
  ///
  /// In en, this message translates to:
  /// **'Deep breath. Even my zip is tense.'**
  String get bagWorried;

  /// No description provided for @bagTired.
  ///
  /// In en, this message translates to:
  /// **'Sleep, I’ll guard the papers. I can’t, but still.'**
  String get bagTired;

  /// No description provided for @bagSurprised.
  ///
  /// In en, this message translates to:
  /// **'Uh-oh, something’s up!'**
  String get bagSurprised;

  /// No description provided for @premiumTitle.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get premiumTitle;

  /// No description provided for @premiumBody.
  ///
  /// In en, this message translates to:
  /// **'Bought once. No adverts at all, and you shorten a wait without watching a video. Results do not change.'**
  String get premiumBody;

  /// No description provided for @premiumBuy.
  ///
  /// In en, this message translates to:
  /// **'Get premium · {price}'**
  String premiumBuy(String price);

  /// No description provided for @premiumRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore purchase'**
  String get premiumRestore;

  /// No description provided for @premiumOn.
  ///
  /// In en, this message translates to:
  /// **'Premium is on. No adverts.'**
  String get premiumOn;

  /// No description provided for @premiumFailed.
  ///
  /// In en, this message translates to:
  /// **'The purchase did not go through.'**
  String get premiumFailed;

  /// No description provided for @premiumNothing.
  ///
  /// In en, this message translates to:
  /// **'There is no purchase to restore.'**
  String get premiumNothing;

  /// No description provided for @premiumLink.
  ///
  /// In en, this message translates to:
  /// **'Play without adverts'**
  String get premiumLink;

  /// No description provided for @boostPremium.
  ///
  /// In en, this message translates to:
  /// **'Speed up: −{time}'**
  String boostPremium(String time);

  /// No description provided for @adPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Ad privacy choices'**
  String get adPrivacy;

  /// No description provided for @securityTitle.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get securityTitle;

  /// No description provided for @securityBody.
  ///
  /// In en, this message translates to:
  /// **'The app asks for no account or password. We run no server for your saves; they stay on this device. Apple takes the premium payment, and your card details never reach the app.'**
  String get securityBody;

  /// No description provided for @supportTitle.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get supportTitle;

  /// No description provided for @supportBody.
  ///
  /// In en, this message translates to:
  /// **'A problem or an idea? Write to gulceduruko@gmail.com with your device model and what happened. If a purchase is missing, use “Restore purchase” on this screen.'**
  String get supportBody;

  /// No description provided for @openPrivacyPage.
  ///
  /// In en, this message translates to:
  /// **'Open the privacy and support page'**
  String get openPrivacyPage;

  /// No description provided for @pageFailed.
  ///
  /// In en, this message translates to:
  /// **'The page could not be opened.'**
  String get pageFailed;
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
