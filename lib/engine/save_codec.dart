import 'waits.dart';

import 'dart:convert';

import 'characters.dart';
import 'difficulty.dart';
import 'documents.dart';
import 'game.dart';
import 'interview.dart';
import 'routes.dart';
import 'trip.dart';

/// Versioned simulation state encoding; storage is managed by SaveRepository.
class SaveCodec {
  static String encode(GameState s) => jsonEncode({
    'version': 12,
    'trip': s.trip == null
        ? null
        : {
            'departDay': s.trip!.departDay,
            'departure': s.trip!.plan.departure.name,
            'length': s.trip!.plan.length,
            'flight': s.trip!.plan.flight.name,
            'stay': s.trip!.plan.stay.name,
            'moment': s.trip!.moment,
          },
    'interview': s.interview == null
        ? null
        : {
            'questions': s.interview!.questions,
            'answers': s.interview!.answers,
          },
    'difficulty': s.difficulty.name,
    'papers': s.papers,
    'fileNote': s.fileNote,
    'performance': s.performance,
    'family': s.family,
    'friend': s.friend,
    'traits': s.traits,
    'look': s.look,
    'seed': s.seed,
    'activeEvent': s.activeEvent,
    'characterId': s.characterId,
    'characterName': s.characterName,
    'monthlyIncome': s.monthlyIncome,
    'employment': s.employment.name,
    'jobStart': s.jobStart,
    'visaType': s.visaType.name,
    'appealDay': s.appealDay,
    'appealScore': s.appealScore,
    'review': s.review == null
        ? null
        : {
            'appeal': s.review!.appeal,
            'result': s.review!.result,
            'file': s.review!.file,
            'lost': s.review!.lost,
            'chance': s.review!.chance,
            'weaknesses': s.review!.weaknesses,
            'startedAt': s.review!.startedAt,
            'readyAt': s.review!.readyAt,
            'boosts': s.review!.boosts,
            'remind': s.review!.remind,
          },
    'monthlyExpenses': s.monthlyExpenses,
    'routeId': s.routeId,
    'day': s.day,
    'balance': s.balance,
    'stress': s.stress,
    'energy': s.energy,
    'relationship': s.relationship,
    'leave': s.leave,
    'appointmentDay': s.appointmentDay,
    'applied': s.applied,
    'actedToday': s.actedToday,
    'decisions': s.appliedDecisions.toList(),
    'history': [
      for (final e in s.history)
        {'day': e.day, 'key': e.key, 'amount': e.amount},
    ],
    'samples': [
      for (final e in s.samples) [e.day, e.balance, e.stress, e.readiness],
    ],
    'pending': [
      for (final e in s.pending)
        {
          'day': e.day,
          'sourceDay': e.sourceDay,
          if (e.eventId != null) 'eventId': e.eventId,
          if (e.choiceId != null) 'choiceId': e.choiceId,
        },
    ],
  });

  static GameState decode(String json) {
    final data = jsonDecode(json);
    if (data is! Map<String, dynamic> ||
        !const [
          1,
          2,
          3,
          4,
          5,
          6,
          7,
          8,
          9,
          10,
          11,
          12,
        ].contains(data['version'])) {
      throw const FormatException('Unsupported save version');
    }
    int number(String key, {int? min, int? max}) {
      final value = data[key];
      if (value is! int ||
          (min != null && value < min) ||
          (max != null && value > max)) {
        throw FormatException('Invalid $key');
      }
      return value;
    }

    bool flag(String key) {
      final value = data[key];
      if (value is! bool) throw FormatException('Invalid $key');
      return value;
    }

    final s = GameState()
      ..day = number('day', min: 1)
      ..balance = number('balance')
      ..stress = number('stress', min: 0, max: 100)
      ..energy = number('energy', min: 0, max: 100)
      ..relationship = number('relationship', min: 0, max: 100)
      ..leave = number('leave', min: 0)
      ..applied = flag('applied')
      ..actedToday = flag('actedToday');
    if (data['version'] >= 2) {
      final routeId = data['routeId'];
      if (routeId is! String || routeId.isEmpty) {
        throw const FormatException('Invalid route');
      }
      s.routeId = routeId;
    }
    if (data['version'] >= 6) {
      final difficulty = Difficulty.values.asNameMap()[data['difficulty']];
      if (difficulty == null) throw const FormatException('Invalid difficulty');
      s.difficulty = difficulty;
    }
    if (data['version'] >= 5) {
      s.fileNote = number('fileNote', min: -30, max: 20);
      s.performance = number('performance', min: 0, max: 100);
      s.family = number('family', min: 0, max: 100);
      s.friend = number('friend', min: 0, max: 100);
      final papers = data['papers'];
      if (papers is! Map ||
          papers.entries.any(
            (e) =>
                DocumentDefinition.find(e.key as String) == null ||
                e.value is! int ||
                e.value < 1 ||
                e.value > s.day,
          )) {
        throw const FormatException('Invalid papers');
      }
      s.papers.addAll(papers.cast<String, int>());
      void merge(String key, Map<String, int> target) {
        final values = data[key];
        if (values is! Map ||
            values.entries.any(
              (e) =>
                  !target.containsKey(e.key) ||
                  e.value is! int ||
                  e.value < 0 ||
                  e.value > 9,
            )) {
          throw FormatException('Invalid $key');
        }
        target.addAll(values.cast<String, int>());
      }

      merge('traits', s.traits);
      merge('look', s.look);
    } else {
      // Older saves stored one readiness number; turn it into whole papers.
      final percent = number('documents', min: 0, max: 100);
      final required = RouteDefinition.basicPapers;
      for (final id in required.take(percent * required.length ~/ 100)) {
        s.papers[id] = s.day;
      }
    }
    if (data['version'] >= 4) {
      s.seed = number('seed', min: 1, max: 2147483646);
      final active = data['activeEvent'];
      if (active != null && (active is! String || active.isEmpty)) {
        throw const FormatException('Invalid active event');
      }
      s.activeEvent = active as String?;
    }
    if (data['version'] >= 3) {
      final characterId = data['characterId'];
      final characterName = data['characterName'];
      if (characterId is! String ||
          characterId.isEmpty ||
          characterName is! String ||
          characterName.trim().isEmpty ||
          characterName.length > 40) {
        throw const FormatException('Invalid character');
      }
      s.characterId = characterId;
      s.characterName = characterName;
      s.monthlyIncome = number('monthlyIncome', min: 0, max: 1000000);
      s.monthlyExpenses = number('monthlyExpenses', min: 0, max: 1000000);
    }
    // Older careers keep the default: a salaried job two years old.
    if (data['version'] >= 10) {
      final employment = Employment.values.asNameMap()[data['employment']];
      if (employment == null) {
        throw const FormatException('Invalid employment');
      }
      s.employment = employment;
      s.jobStart = number('jobStart', max: s.day);
    } else {
      s.startJob(24);
    }
    if (data['version'] >= 11) {
      final type = VisaType.values.asNameMap()[data['visaType']];
      if (type == null) throw const FormatException('Invalid visaType');
      s.visaType = type;
      s.appealScore = number('appealScore', max: 100);
      if (data['appealDay'] != null) {
        s.appealDay = number('appealDay', min: 1, max: 100000);
      }
    }
    final review = data['version'] >= 12 ? data['review'] : null;
    if (review != null) {
      if (review is! Map ||
          review['appeal'] is! bool ||
          review['remind'] is! bool ||
          !const {
            'approved',
            'moreDocuments',
            'rejected',
            'appealLost',
          }.contains(review['result']) ||
          review['weaknesses'] is! List ||
          (review['weaknesses'] as List).any(
            (w) => !Weakness.values.asNameMap().containsKey(w),
          ) ||
          [
            'file',
            'lost',
            'chance',
            'startedAt',
            'readyAt',
            'boosts',
          ].any((key) => review[key] is! int)) {
        throw const FormatException('Invalid review');
      }
      s.review = Review(
        appeal: review['appeal'],
        result: review['result'],
        file: review['file'],
        lost: review['lost'],
        chance: review['chance'],
        weaknesses: (review['weaknesses'] as List).cast<String>(),
        startedAt: review['startedAt'],
        readyAt: review['readyAt'],
        boosts: review['boosts'],
        remind: review['remind'],
      );
    }
    if (data['appointmentDay'] != null) {
      s.appointmentDay = number('appointmentDay', min: 1);
    }
    if (s.applied && s.appointmentDay == null) {
      throw const FormatException('Missing appointment');
    }
    final interview = data['interview'];
    if (interview != null) {
      s.interview = _interview(interview);
      if (s.applied || s.appointmentDay != s.day) {
        throw const FormatException('Interview outside its appointment');
      }
    }
    final trip = data['trip'];
    if (trip != null) {
      s.trip = _trip(trip);
      final away = s.day - s.trip!.departDay;
      if (!s.applied || (s.trip!.moment == 0 ? away > 0 : away < 0)) {
        throw const FormatException('Trip out of step');
      }
    }
    final decisions = data['decisions'];
    final history = data['history'];
    final pending = data['pending'];
    if (decisions is! List ||
        decisions.any((v) => v is! String) ||
        history is! List ||
        pending is! List) {
      throw const FormatException('Invalid collections');
    }
    s.appliedDecisions.addAll(decisions.cast<String>());
    for (final item in history) {
      if (item is! Map ||
          item['day'] is! int ||
          item['key'] is! String ||
          item['amount'] is! int ||
          item['day'] < 1 ||
          item['day'] > s.day) {
        throw const FormatException('Invalid history');
      }
      s.history.add(HistoryEntry(item['day'], item['key'], item['amount']));
    }
    if (data['version'] >= 9) {
      final samples = data['samples'];
      if (samples is! List || samples.length > maxSamples) {
        throw const FormatException('Invalid samples');
      }
      for (final item in samples) {
        if (item case [int day, int balance, int stress, int readiness]
            when day >= 1 && day <= s.day) {
          s.samples.add(Sample(day, balance, stress, readiness));
        } else {
          throw const FormatException('Invalid sample');
        }
      }
    }
    for (final item in pending) {
      if (item is! Map ||
          item['day'] is! int ||
          item['sourceDay'] is! int ||
          item['day'] <= s.day ||
          item['sourceDay'] < 1 ||
          item['sourceDay'] > s.day ||
          item['eventId'] is! String? ||
          item['choiceId'] is! String? ||
          (item['eventId'] == null) != (item['choiceId'] == null)) {
        throw const FormatException('Invalid pending effect');
      }
      s.pending.add(
        PendingEffect(
          item['day'],
          item['sourceDay'],
          item['eventId'],
          item['choiceId'],
        ),
      );
    }
    return s;
  }

  static TripState _trip(Object? data) {
    if (data
        case {
          'departDay': int departDay,
          'departure': String departure,
          'length': int length,
          'flight': String flight,
          'stay': String stay,
          'moment': int moment,
        }
        when tripLengths.contains(length) && moment >= 0 && moment < 3) {
      final when = Departure.values.asNameMap()[departure];
      final by = Flight.values.asNameMap()[flight];
      final at = Stay.values.asNameMap()[stay];
      if (when != null && by != null && at != null) {
        return TripState(
          TripPlan(departure: when, length: length, flight: by, stay: at),
          departDay,
          moment,
        );
      }
    }
    throw const FormatException('Invalid trip');
  }

  static InterviewState _interview(Object? data) {
    if (data case {'questions': List questions, 'answers': List answers}
        when questions.isNotEmpty && answers.length < questions.length) {
      for (var i = 0; i < questions.length; i++) {
        final question = InterviewQuestion.find(questions[i] as String);
        if (question == null ||
            (i < answers.length &&
                question.answer(answers[i] as String) == null)) {
          throw const FormatException('Invalid interview');
        }
      }
      return InterviewState(questions.cast(), [...answers.cast<String>()]);
    }
    throw const FormatException('Invalid interview');
  }
}
