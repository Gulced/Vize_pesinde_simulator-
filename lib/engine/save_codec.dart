import 'dart:convert';

import 'game.dart';

/// Versioned simulation state encoding; storage is managed by SaveRepository.
class SaveCodec {
  static String encode(GameState s) => jsonEncode({
    'version': 4,
    'seed': s.seed,
    'activeEvent': s.activeEvent,
    'characterId': s.characterId,
    'characterName': s.characterName,
    'monthlyIncome': s.monthlyIncome,
    'monthlyExpenses': s.monthlyExpenses,
    'routeId': s.routeId,
    'day': s.day,
    'balance': s.balance,
    'stress': s.stress,
    'energy': s.energy,
    'documents': s.documents,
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
        !const [1, 2, 3, 4].contains(data['version'])) {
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
      ..documents = number('documents', min: 0, max: 100)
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
    if (data['appointmentDay'] != null) {
      s.appointmentDay = number('appointmentDay', min: 1);
    }
    if (s.applied && s.appointmentDay == null) {
      throw const FormatException('Missing appointment');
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
}
