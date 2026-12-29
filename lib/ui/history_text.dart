import '../engine/documents.dart';
import '../engine/events.dart';
import '../engine/game.dart';
import '../engine/interview.dart';
import '../engine/routes.dart';
import '../l10n/app_localizations.dart';
import 'event_card.dart';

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
  'income' => '${l.income}: ${e.amount >= 0 ? '+' : ''}${e.amount}',
  'support' => '${l.supportEvent}: +${e.amount}',
  'raise' => '${l.raiseEvent}: +${e.amount}',
  'warning' => l.warningEvent,
  'approved' => '${l.approved} (${l.fileScore(e.amount)})',
  'moreDocuments' => '${l.moreDocuments} (${l.fileScore(e.amount)})',
  'rejected' => '${l.rejected} (${l.fileScore(e.amount)})',
  _ => switch (e.key.split(':')) {
    ['journey', final id] =>
      '${l.journeyEvent}: ${routes.find(id).name(turkish)}',
    ['answer', final question, final id] =>
      '${l.interviewEvent}: “${InterviewQuestion.find(question)!.answer(id)!.text.of(turkish)}” (−${e.amount})',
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
