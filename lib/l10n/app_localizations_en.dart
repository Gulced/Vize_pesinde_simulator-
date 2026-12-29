// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get title => 'Visa Quest Simulator';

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
  String get documents => 'File strength';

  @override
  String get relationship => 'Manager relationship';

  @override
  String get leave => 'Leave days';

  @override
  String get prepare => 'Prepare documents';

  @override
  String get overtime => 'Work overtime';

  @override
  String overtimeDetail(int pay) {
    return '+€$pay · −15 energy · +8 stress · +3 performance';
  }

  @override
  String get rest => 'Take a break';

  @override
  String restDetail(int energy) {
    return '+$energy energy · −10 stress';
  }

  @override
  String get appointment => 'Book an earlier appointment';

  @override
  String get appointmentDetail => '−€250 · −1 leave · appointment in 14 days';

  @override
  String get actions => 'YOUR CHOICES';

  @override
  String get history => 'Recent history';

  @override
  String get none => 'No decisions yet.';

  @override
  String get submit => 'Go to the interview';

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
    return '−€$fee · −1 leave · appointment in $days days';
  }

  @override
  String get nextJourney => 'Choose a new route';

  @override
  String get journeyEvent => 'New journey destination';

  @override
  String get characterSelect => 'Choose a character';

  @override
  String get incomeLabel => 'Monthly income';

  @override
  String get expensesLabel => 'Monthly expenses';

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

  @override
  String get focusEvent => 'Focused on work';

  @override
  String get familyEvent => 'Spent time with family';

  @override
  String get friendsEvent => 'Met friends';

  @override
  String get supportEvent => 'Your family sent support';

  @override
  String get raiseEvent => 'You got a raise';

  @override
  String get warningEvent => 'You received a performance warning';

  @override
  String get paperEvent => 'Document prepared';

  @override
  String get rejected => 'Fictional result: refused';

  @override
  String fileScore(int score) {
    return 'file $score/100';
  }

  @override
  String get howToPlay =>
      'You do one thing a day. Complete your file, book an appointment and attend on the day. Move time with the buttons below.';

  @override
  String get adviceEvent => 'Something happened: choose an option above.';

  @override
  String get adviceAttend => 'Your appointment is today. Attend!';

  @override
  String get advicePlan => 'This application is closed. Choose a new route.';

  @override
  String get adviceRest => 'You are running on empty. Take a break.';

  @override
  String get adviceEarn => 'Money is short. Work overtime or wait for payday.';

  @override
  String advicePrepare(String paper) {
    return 'Next document: $paper.';
  }

  @override
  String get adviceTomorrow =>
      'That is today\'s work done. Move to the next day.';

  @override
  String get adviceBook => 'Your file is strong. Book an appointment now.';

  @override
  String get adviceWait => 'All set. Move on to your appointment.';

  @override
  String get nothingToPrepare => 'No document can be prepared right now';

  @override
  String get focus => 'Focus on work';

  @override
  String get focusDetail => '−10 energy · +7 performance · +2 manager';

  @override
  String get familyTime => 'Spend time with family';

  @override
  String get familyDetail => '−€30 · −8 stress · stronger family tie';

  @override
  String get friendTime => 'Meet friends';

  @override
  String get friendDetail => '−€40 · −10 stress · stronger friendship';

  @override
  String get fileStrength => 'File strength';

  @override
  String thresholds(int approve, int retry) {
    return '$approve+ strong file · $retry+ can ask for more · below risks refusal';
  }

  @override
  String fileNote(int value) {
    return 'Effect of events: $value';
  }

  @override
  String onAppointmentDay(int value) {
    return 'Expected strength on appointment day: $value/100';
  }

  @override
  String get paperMissing => 'Missing';

  @override
  String get paperExpired => 'Expired';

  @override
  String paperValid(int day) {
    return 'Ready · valid until day $day';
  }

  @override
  String paperLapses(int day) {
    return 'Expires before the appointment (day $day)';
  }

  @override
  String validFor(int days) {
    return 'valid $days days';
  }

  @override
  String get prepareShort => 'Prepare';

  @override
  String get actedToday => 'You have used today. Move time forward.';

  @override
  String get payday => 'Payday';

  @override
  String get reviewDay => 'Work review';

  @override
  String get appointmentShort => 'Application appointment';

  @override
  String expiresEntry(String paper) {
    return 'Expires: $paper';
  }

  @override
  String get managerPending => 'Your manager will raise the leave';

  @override
  String choicePending(String choice) {
    return 'Result of “$choice”';
  }

  @override
  String get nextFourWeeks => 'The next four weeks';

  @override
  String get upcoming => 'Coming up';

  @override
  String get approvalsCount => 'Approved journeys';

  @override
  String get skills => 'Skills';

  @override
  String get workAndTies => 'Work and ties';

  @override
  String get performance => 'Work performance';

  @override
  String get performanceHint =>
      '70+ with a good manager tie brings a raise every 60 days.';

  @override
  String get relationshipHint => 'A raise needs at least 60.';

  @override
  String get familyTie => 'Family';

  @override
  String get familyHint => 'At 75+ they help out on payday.';

  @override
  String get friendTie => 'Friends';

  @override
  String get friendHint => 'At 75+ your booking costs half.';

  @override
  String get milestones => 'Milestones';

  @override
  String get goalFirstPaper => 'Prepare your first document';

  @override
  String get goalFullFile => 'Reach a file strength of 100';

  @override
  String get goalFirstApproval => 'Get your first approval';

  @override
  String get goalRaise => 'Earn a raise';

  @override
  String get goalTies => 'Family and friends both 80+';

  @override
  String goalTraveller(int count) {
    return '$count approved journeys';
  }

  @override
  String get createCharacter => 'Make your character';

  @override
  String get startCareer => 'Start career';

  @override
  String get characterName => 'Name';

  @override
  String get appearance => 'Appearance';

  @override
  String get lookSkin => 'Skin';

  @override
  String get lookHair => 'Hair';

  @override
  String get lookHairColor => 'Hair colour';

  @override
  String get lookEyes => 'Eye colour';

  @override
  String get lookGlasses => 'Glasses';

  @override
  String get lookOutfit => 'Outfit';

  @override
  String pointsLeft(int count) {
    return '$count points left';
  }

  @override
  String get organisation => 'Organisation';

  @override
  String get organisationHint => 'Documents take less energy.';

  @override
  String get communication => 'Communication';

  @override
  String get communicationHint =>
      'Ties grow faster and leave upsets your manager less.';

  @override
  String get stamina => 'Stamina';

  @override
  String get staminaHint => 'Breaks restore more energy.';

  @override
  String get tabOverview => 'Overview';

  @override
  String get tabFiles => 'Documents';

  @override
  String get tabCalendar => 'Calendar';

  @override
  String get tabLife => 'Character';

  @override
  String get skip => 'Next key day';

  @override
  String get dayShort => '+1 day';

  @override
  String get weekShort => '+1 week';

  @override
  String get familyEffect => 'Family';

  @override
  String get friendEffect => 'Friendship';

  @override
  String costLine(int cost, int energy) {
    return '−€$cost · −$energy energy';
  }

  @override
  String get difficulty => 'Difficulty';

  @override
  String get relaxed => 'Relaxed';

  @override
  String get balanced => 'Balanced';

  @override
  String get realistic => 'Realistic';

  @override
  String get relaxedHint =>
      'A file with one gap can still pass. Full savings, plenty of leave, earlier appointments, longer-lasting documents.';

  @override
  String get balancedHint =>
      'A high chance needs an almost complete file. Less savings and slightly costlier living.';

  @override
  String get realisticHint =>
      'A flawless file, thin savings, a close appointment, short-lived documents and frequent events. A fictional game challenge only; it does not predict real visa outcomes.';

  @override
  String get officer => 'Officer';

  @override
  String questionNumber(int current, int total) {
    return 'Question $current/$total';
  }

  @override
  String get contradicts => 'Your file contradicts this';

  @override
  String get interviewNote =>
      'A fictional interview. Keep your answers consistent with your file and history.';

  @override
  String resultBreakdown(int file, int lost) {
    return 'File $file · interview −$lost';
  }

  @override
  String get continueLabel => 'Continue';

  @override
  String get interviewEvent => 'Interview';

  @override
  String planTrip(String city) {
    return 'Plan your trip: $city';
  }

  @override
  String get departure => 'Departure';

  @override
  String inDays(int days) {
    return 'In $days days';
  }

  @override
  String get tripLength => 'Length';

  @override
  String dayCount(int days) {
    return '$days days';
  }

  @override
  String get flight => 'Flight';

  @override
  String get direct => 'Direct';

  @override
  String get connecting => 'With a stopover';

  @override
  String get stay => 'Accommodation';

  @override
  String get hostel => 'Hostel';

  @override
  String get hotel => 'Hotel';

  @override
  String get friendsHome => 'A friend\'s home';

  @override
  String tripCost(int price, int days) {
    return 'Total €$price · $days days of leave';
  }

  @override
  String needLeave(int days) {
    return 'You need $days days of leave.';
  }

  @override
  String get needFriend => 'Your friendship tie must be at least 75.';

  @override
  String get needMoney => 'Not enough budget. You could work overtime.';

  @override
  String get book => 'Book flight and bed';

  @override
  String get tripNote =>
      'Prices are fictional. The trip is optional; choosing a new route leaves this approval unused.';

  @override
  String tripBooked(int day) {
    return 'Booked: you leave on day $day.';
  }

  @override
  String momentNumber(int current, int total) {
    return 'Moment $current/$total';
  }

  @override
  String get tripDone => 'Trip completed';

  @override
  String get bookingEvent => 'Flight and accommodation booked';

  @override
  String get adviceTravel => 'You are away. Live the moment above.';

  @override
  String get firstTrip => 'Complete your first trip';

  @override
  String get adviceTrip =>
      'You are approved. Plan your trip or choose a new route.';

  @override
  String get tabPeople => 'People';

  @override
  String get people => 'People around you';

  @override
  String get wantsToTalk => 'Would like a word';

  @override
  String talkAgain(int days) {
    return 'You can talk again in $days days.';
  }

  @override
  String get news => 'News';

  @override
  String newsDay(int day) {
    return 'Day $day';
  }

  @override
  String get inEffect => 'in effect';

  @override
  String get newsNote => 'The news is fictional and only affects the game.';

  @override
  String get talkEvent => 'Talk';

  @override
  String adviceNoLeave(int day) {
    return 'You are out of leave. It renews on day $day; until then you cannot book.';
  }

  @override
  String newYearEvent(int days) {
    return 'New year: $days days of annual leave';
  }

  @override
  String get leaveRenews => 'Annual leave renews';

  @override
  String career(int year) {
    return 'Career · year $year';
  }

  @override
  String cityGoal(int done, int target) {
    return 'Goal by year end: $done/$target cities';
  }

  @override
  String get careerNote =>
      'See five different cities within three years. Trips use annual leave, so plan where and when to go.';

  @override
  String get careerWon => 'Career complete: you saw five different cities.';

  @override
  String careerEnded(int done) {
    return 'Three years are up: $done/5 cities. Keep playing or start a new career.';
  }

  @override
  String get visited => 'Visited';

  @override
  String get helpTitle => 'Settings, help and privacy';

  @override
  String get howTitle => 'How to play';

  @override
  String get howBody =>
      'The aim is the visa. You do one thing a day, and each move raises or lowers your chance. Prepare the route’s papers before they lapse, book, and answer consistently with your file. The decision is drawn from the chance you see. After an approval, plan your trip. Try to see five cities in three years; each trip uses annual leave.';

  @override
  String get aboutTitle => 'About';

  @override
  String get aboutBody =>
      'Visa Quest Simulator is a fictional life and application game. The fees, waiting times, questions and results used for each country are invented; they do not describe real visa rules, statistics or outcomes. For a real application, check official sources.';

  @override
  String get privacyTitle => 'Privacy';

  @override
  String get privacyBody =>
      'There is no account. What you enter, your character\'s name and your saves stay on this device; deleting the app or the site\'s data deletes them. On iPhone and iPad, Google\'s ad service is used for small banners and for rewarded videos you may choose to watch; it can collect device and usage information. Personalised ads are not requested. If you buy premium, Apple handles the payment and no adverts are shown.';

  @override
  String get licences => 'Open source licences';

  @override
  String get soundEffects => 'Sound effects';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get stampApproved => 'APPROVED';

  @override
  String get stampMore => 'MORE';

  @override
  String get stampRejected => 'REFUSED';

  @override
  String get lookFacial => 'Moustache / beard';

  @override
  String get startStrain => 'Starting strain';

  @override
  String get talkLater => 'Deal with what is in front of you first.';

  @override
  String get lookBuild => 'Build';

  @override
  String get tutorialWelcome => 'Welcome!';

  @override
  String get tutorialWelcomeBody =>
      'I am Nur. Your goal is five cities in three years. You do one thing a day; shall we take the first steps together?';

  @override
  String get tutorialStart => 'Let us start';

  @override
  String get tutorialPrepare => 'First step: a document';

  @override
  String get tutorialPrepareBody =>
      'Scroll down and tap the “Prepare documents” card, or use the Documents tab.';

  @override
  String get tutorialAdvance => 'Time is yours';

  @override
  String get tutorialAdvanceBody =>
      'That was today’s task. Tap “+1 day” below to move on.';

  @override
  String get tutorialFiles => 'Look at your file';

  @override
  String get tutorialFilesBody =>
      'Open the Documents tab to see what is missing and when each paper runs out.';

  @override
  String get tutorialBook => 'Appointment and interview';

  @override
  String get tutorialBookBody =>
      'Book an appointment as your file grows. On the day, sit the interview and keep your answers true to your file.';

  @override
  String get tutorialDone => 'Got it';

  @override
  String get tutorialSkip => 'Skip';

  @override
  String get tutorialAgain => 'Show the tutorial again';

  @override
  String get music => 'Music';

  @override
  String get papersNeeded => 'Required documents';

  @override
  String get yourRecord => 'Your record';

  @override
  String get noApplications => 'No interview result for this country yet.';

  @override
  String get visitedCity => 'You have visited this city.';

  @override
  String get feeTrend => 'Appointment fee over time';

  @override
  String get waitTrend => 'Appointment wait over time (days)';

  @override
  String get historyCharts => 'History charts';

  @override
  String get chartEmpty => 'Let some time pass to draw this chart.';

  @override
  String chartPoint(int day, String value) {
    return 'Day $day: $value';
  }

  @override
  String get stampReady => 'FILED';

  @override
  String get stampMissing => 'NONE';

  @override
  String get stampExpired => 'LAPSED';

  @override
  String get stampDue => 'CHECK';

  @override
  String get visaChance => 'Visa chance';

  @override
  String get chanceNote => 'A fictional game figure; it shows no real outcome.';

  @override
  String get factorCountry => 'Country conditions';

  @override
  String get factorSavings => 'Savings';

  @override
  String get factorSurplus => 'Money left each month';

  @override
  String get factorWork => 'Work performance';

  @override
  String get factorRecord => 'Application record';

  @override
  String get chanceByCountry => 'Your chance by country';

  @override
  String get chanceByCountryNote => 'With a complete file, as you stand today.';

  @override
  String withFullFile(int value) {
    return '$value% with a full file';
  }

  @override
  String chancePercent(int value) {
    return '$value%';
  }

  @override
  String get factorCondition => 'Route condition';

  @override
  String get factorProfession => 'Work situation';

  @override
  String get factorSeniority => 'Time in the job';

  @override
  String get routeCondition => 'What this route looks for';

  @override
  String get conditionMet => 'Met';

  @override
  String get conditionMissed => 'Not met';

  @override
  String get conditionCushion =>
      'Savings of at least five times the appointment fee.';

  @override
  String get conditionSteady =>
      'At least 24 months in the same job; a student needs strong family support (60+).';

  @override
  String get conditionFreshBank =>
      'An account statement issued in the last 14 days.';

  @override
  String get conditionCleanRecord =>
      'No refusal on record and an orderly file (Organisation 2+).';

  @override
  String get conditionHomeTies => 'Strong family ties to come back to (60+).';

  @override
  String get employmentSalaried => 'Salaried';

  @override
  String get employmentOwner => 'Own business';

  @override
  String get employmentStudent => 'Student';

  @override
  String tenureLine(String kind, int months) {
    return '$kind · $months months';
  }

  @override
  String get professionSalaried =>
      'Salaried: the longer in the job, the better.';

  @override
  String get professionOwner =>
      'Own business: savings and the age of the business count.';

  @override
  String get professionStudent => 'Student: family support counts.';

  @override
  String get conditionRested => 'At least 6 days of annual leave unused.';

  @override
  String get conditionTravelled => 'At least one application approved before.';

  @override
  String get fictionNotice =>
      'This game is entirely fiction. It tells you nothing about real visa applications: the rules, fees and percentages are fictional and predict no real outcome.';

  @override
  String get fictionAccept => 'Got it, start';

  @override
  String careerLine(String place, int day) {
    return '$place · day $day';
  }

  @override
  String get openEnvelope => 'Open the envelope';

  @override
  String get envelopeArrived => 'Your passport is back.';

  @override
  String get verdictApproved => 'Visa approved!';

  @override
  String get verdictMore => 'More documents needed';

  @override
  String get verdictRejected => 'Not this time';

  @override
  String letterGreeting(String name) {
    return 'Dear $name,';
  }

  @override
  String get letterApproved =>
      'Your application is approved. The visa is in your passport. Safe travels.';

  @override
  String get letterMore =>
      'Your file was not enough to decide on. Complete what is missing and book again.';

  @override
  String get letterRejected =>
      'Your application was not approved this time. You may apply again with a stronger file.';

  @override
  String chanceAtDecision(int value) {
    return 'Your chance at the decision: $value%';
  }

  @override
  String get toImprove => 'To strengthen your file';

  @override
  String get noWeakness =>
      'Your file had no clear weakness; luck was not with you this time.';

  @override
  String get weakPapers => 'Prepare the missing or expired papers.';

  @override
  String get weakContradiction => 'Answer clearly, and as your file supports.';

  @override
  String get weakSavings => 'Save more: at least four appointment fees.';

  @override
  String get weakWork => 'Get your work performance back up.';

  @override
  String get stepPapers => 'File';

  @override
  String get stepBooked => 'Booking';

  @override
  String get stepInterview => 'Interview';

  @override
  String get stepDecision => 'Decision';

  @override
  String get stepTrip => 'Trip';

  @override
  String get visaType => 'Visa type';

  @override
  String get visaTourist => 'Tourist';

  @override
  String get visaBusiness => 'Business';

  @override
  String get visaFamily => 'Family visit';

  @override
  String get visaStudy => 'Study';

  @override
  String get visaTouristHint => 'The route’s usual papers.';

  @override
  String get visaBusinessHint =>
      'Needs an invitation; work performance should be 60+.';

  @override
  String get visaFamilyHint =>
      'An invitation instead of lodging; family ties should be 60+.';

  @override
  String get visaStudyHint =>
      'Needs an acceptance (invitation); harder if you are not a student.';

  @override
  String get visaLocked => 'The type is fixed once an appointment is booked.';

  @override
  String get factorPurpose => 'Purpose';

  @override
  String get weakPurpose =>
      'Your purpose is not supported: change the type or meet its demand.';

  @override
  String get crossroads => 'A fork in the road';

  @override
  String get crossroadsBody =>
      'Every decision opens a new path. Where from here?';

  @override
  String get pathAppeal => 'Appeal';

  @override
  String pathAppealHint(int fee, int days, int chance) {
    return '€$fee · answer in $days days · $chance% chance';
  }

  @override
  String get pathRetry => 'Strengthen the file';

  @override
  String get pathRetryHint => 'Go back to your papers, then book again.';

  @override
  String get pathCountry => 'Try another country';

  @override
  String get pathCountryHint =>
      'Your record comes with you; route papers start over.';

  @override
  String appealPending(int day) {
    return 'Your appeal is under review: answer on day $day.';
  }

  @override
  String get appealEvent => 'Appeal sent';

  @override
  String get appealLostEvent => 'Appeal refused';

  @override
  String visaChosen(String type) {
    return 'Visa type chosen: $type';
  }

  @override
  String get careerPath => 'Your path';

  @override
  String get careerPathEmpty => 'Your first big decision will show here.';

  @override
  String get passportPages => 'Passport stamps';

  @override
  String get passportEmpty => 'No stamps yet. Your first visa lands here.';

  @override
  String get stampVisa => 'VISA';

  @override
  String get stampEntry => 'ENTRY';

  @override
  String money(String amount) {
    return '€$amount';
  }

  @override
  String get splashTagline => 'Every decision opens a new path.';

  @override
  String get reviewTitle => 'Your application is under review';

  @override
  String get reviewAppealTitle => 'Your appeal is under review';

  @override
  String get reviewStory => 'Time in the story';

  @override
  String reviewStoryDays(int days) {
    return '$days days';
  }

  @override
  String get reviewReal => 'Real waiting time';

  @override
  String get reviewNote =>
      'Keep playing meanwhile; the clock runs even with the app closed. The video that shortens the wait is optional.';

  @override
  String get reviewReady => 'The decision is ready.';

  @override
  String boostAd(String time) {
    return 'Watch a video: −$time';
  }

  @override
  String boostNote(int left) {
    return 'Shortens the wait only, never the result. Left: $left.';
  }

  @override
  String get remindMe => 'Tell me when it is ready';

  @override
  String get reminderSet => 'Reminder set';

  @override
  String get reminderRefused =>
      'Notifications are off. You can allow them in Settings.';

  @override
  String get reminderTitle => 'It is time';

  @override
  String get reminderBody => 'Your decision is waiting for you.';

  @override
  String get whatsNew => 'What’s new';

  @override
  String get whatsNewBody =>
      '• Visa types: tourist, business, family visit, study\n• A fork after a refusal, with appeals\n• Passport stamps and your career path\n• Decisions now take real time\n• New opening, calmer design and euros';

  @override
  String get offlineTitle => 'An internet connection is needed';

  @override
  String get offlineBody =>
      'Visa Quest Simulator is free thanks to adverts; connect to play. Your progress is saved.';

  @override
  String get adviceReview =>
      'Your decision is on its way. Meanwhile, get on with your life.';

  @override
  String get splashPassport => 'PASSPORT';

  @override
  String get splashStamp => 'APPROVED';

  @override
  String showAll(int count) {
    return 'Show all ($count)';
  }

  @override
  String get noteDay => 'The calendar won’t wait.';

  @override
  String get noteMoneyLow => 'Wallet on a diet.';

  @override
  String get noteMoneyMid => 'Getting by.';

  @override
  String get noteMoneyHigh => 'Wallet is smiling.';

  @override
  String get noteEnergyLow => 'Battery nearly flat.';

  @override
  String get noteEnergyMid => 'Tea would help.';

  @override
  String get noteEnergyHigh => 'Fresh as a daisy.';

  @override
  String get noteStressHigh => 'Dreaming of paperwork.';

  @override
  String get noteStressMid => 'A bit tense.';

  @override
  String get noteStressLow => 'Calm as a pond.';

  @override
  String get noteLeaveNone => 'The boss says no.';

  @override
  String get noteLeaveFew => 'Spend them wisely.';

  @override
  String get noteLeaveMany => 'Holiday in the air.';

  @override
  String get bagCalm => 'I’m ready. Wheels oiled.';

  @override
  String get bagHappy => 'At this rate you’ll take me along!';

  @override
  String get bagWorried => 'Deep breath. Even my zip is tense.';

  @override
  String get bagTired => 'Sleep, I’ll guard the papers. I can’t, but still.';

  @override
  String get bagSurprised => 'Uh-oh, something’s up!';

  @override
  String get premiumTitle => 'Premium';

  @override
  String get premiumBody =>
      'Bought once. No adverts at all, and you shorten a wait without watching a video. Results do not change.';

  @override
  String premiumBuy(String price) {
    return 'Get premium · $price';
  }

  @override
  String get premiumRestore => 'Restore purchase';

  @override
  String get premiumOn => 'Premium is on. No adverts.';

  @override
  String get premiumFailed => 'The purchase did not go through.';

  @override
  String get premiumNothing => 'There is no purchase to restore.';

  @override
  String get premiumLink => 'Play without adverts';

  @override
  String boostPremium(String time) {
    return 'Speed up: −$time';
  }

  @override
  String get adPrivacy => 'Ad privacy choices';

  @override
  String get securityTitle => 'Security';

  @override
  String get securityBody =>
      'The app asks for no account or password. We run no server for your saves; they stay on this device. Apple takes the premium payment, and your card details never reach the app.';

  @override
  String get supportTitle => 'Support';

  @override
  String get supportBody =>
      'A problem or an idea? Write to gulceduruko@gmail.com with your device model and what happened. If a purchase is missing, use “Restore purchase” on this screen.';

  @override
  String get openPrivacyPage => 'Open the privacy and support page';

  @override
  String get pageFailed => 'The page could not be opened.';
}
