import 'paths.dart';
import '../engine/documents.dart';
import '../engine/events.dart';
import '../engine/game.dart';
import '../engine/interview.dart';
import '../engine/people.dart';
import '../engine/trip.dart';
import '../engine/routes.dart';
import '../l10n/app_localizations.dart';
import 'event_card.dart';
import 'money.dart';

/// Turns a logged fact into a sentence in the active language.
String historyText(
  AppLocalizations l,
  HistoryEntry e, {
  required EventCatalog events,
  required RouteCatalog routes,
  required bool turkish,
}) => switch (e.key) {
  'prepare' => l.prepareEvent,
  'overtime' => l.overtimeEvent,
  'focus' => l.focusEvent,
  'rest' => l.restEvent,
  'family' => l.familyEvent,
  'friends' => l.friendsEvent,
  'earlyAppointment' => l.appointmentEvent,
  'manager' => '${l.manager} ${e.amount}',
  'income' => '${l.income}: ${euro(l, e.amount, signed: true)}',
  'support' => '${l.supportEvent}: +${e.amount}',
  'raise' => '${l.raiseEvent}: +${e.amount}',
  'warning' => l.warningEvent,
  'approved' => '${l.approved} (${l.fileScore(e.amount)})',
  'newYear' => l.newYearEvent(e.amount),
  'appeal' => '${l.appealEvent} (${euro(l, -e.amount)})',
  'appealLost' => l.appealLostEvent,
  'moreDocuments' => '${l.moreDocuments} (${l.fileScore(e.amount)})',
  'rejected' => '${l.rejected} (${l.fileScore(e.amount)})',
  _ => switch (e.key.split(':')) {
    ['visa', final type] => l.visaChosen(
      visaName(l, VisaType.values.byName(type)),
    ),
    ['journey', final id, ...] =>
      '${l.journeyEvent}: ${routes.find(id).name(turkish)}',
    ['answer', final question, final id] =>
      '${l.interviewEvent}: “${InterviewQuestion.find(question)!.answer(id)!.text.of(turkish)}” (${euro(l, -e.amount)})',
    ['talk', final who, final lineId, final replyId] => () {
      final person = Person.values.byName(who);
      final reply = person.lines
          .firstWhere((line) => line.id == lineId)
          .replies
          .firstWhere((r) => r.id == replyId);
      return '${l.talkEvent}: ${person.firstName} · ${reply.text.of(turkish)}';
    }(),
    ['booking'] => '${l.bookingEvent} (${euro(l, -e.amount)})',
    ['trip', final id] => '${l.tripDone}: ${routes.find(id).city(turkish)}',
    ['moment', final id, final choiceId] => () {
      final moment = TripMoment.find(id)!;
      final choice = moment.choices.firstWhere((c) => c.id == choiceId);
      return '${moment.text.of(turkish)} ${choice.text.of(turkish)}';
    }(),
    ['paper', final id] =>
      '${l.paperEvent}: ${DocumentDefinition.find(id)!.name.of(turkish)}',
    ['event' || 'followup', final id, final choiceId] => () {
      final definition = events.find(id);
      final choice = definition.choice(choiceId)!;
      if (e.key.startsWith('event:')) {
        return '${definition.title.of(turkish)}: ${choice.label.of(turkish)}';
      }
      final outcome = choice.later!;
      return '${outcome.text.of(turkish)} ${l.because(e.amount, choice.label.of(turkish))} (${EventCard.describe(l, outcome.effects)})';
    }(),
    _ => e.key,
  },
};
