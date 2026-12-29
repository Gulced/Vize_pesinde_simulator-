import 'dart:convert';

/// Data-driven, fictional world events. No Flutter imports.
class LocalizedText {
  const LocalizedText(this.tr, this.en);
  final String tr, en;
  String of(bool turkish) => turkish ? tr : en;

  factory LocalizedText.fromJson(Object? data) {
    if (data case {'tr': String tr, 'en': String en}
        when tr.isNotEmpty && en.isNotEmpty) {
      return LocalizedText(tr, en);
    }
    throw const FormatException('Invalid localized text');
  }
}

/// Stat changes. `appointment` moves a pending appointment by days.
typedef Effects = Map<String, int>;

const effectKeys = {
  'balance',
  'energy',
  'stress',
  'documents',
  'relationship',
  'leave',
  'appointment',
  'family',
  'friend',
  'performance',
};

const _conditionKeys = {
  'minDay',
  'minBalance',
  'maxBalance',
  'minStress',
  'maxEnergy',
  'minDocuments',
  'maxDocuments',
  'minRelationship',
  'maxRelationship',
  'minFamily',
  'maxFamily',
  'minFriend',
  'maxFriend',
  'minPerformance',
  'appointment',
  'route',
  'after',
};

Effects _effects(Object? data) {
  if (data is! Map<String, dynamic> ||
      data.entries.any((e) => !effectKeys.contains(e.key) || e.value is! int)) {
    throw const FormatException('Invalid effects');
  }
  return Map.unmodifiable(data.cast<String, int>());
}

int _positive(Object? value) {
  if (value is! int || value < 1) throw const FormatException('Invalid number');
  return value;
}

String _id(Object? value) {
  // Ids are embedded in history keys, so ':' is reserved.
  if (value is! String || value.isEmpty || value.contains(':')) {
    throw const FormatException('Invalid id');
  }
  return value;
}

class DelayedOutcome {
  const DelayedOutcome(this.days, this.effects, this.text);
  final int days;
  final Effects effects;
  final LocalizedText text;
}

class EventChoice {
  const EventChoice(this.id, this.label, this.effects, this.later);
  final String id;
  final LocalizedText label;
  final Effects effects;
  final DelayedOutcome? later;

  /// Costs neither money nor leave, so it is always selectable.
  bool get isFree =>
      (effects['balance'] ?? 0) >= 0 && (effects['leave'] ?? 0) >= 0;

  factory EventChoice.fromJson(Object? data) {
    if (data is! Map<String, dynamic>) {
      throw const FormatException('Invalid choice');
    }
    final later = data['later'];
    return EventChoice(
      _id(data['id']),
      LocalizedText.fromJson(data['label']),
      _effects(data['effects']),
      later == null
          ? null
          : DelayedOutcome(
              _positive((later as Map)['days']),
              _effects(later['effects']),
              LocalizedText.fromJson(later['text']),
            ),
    );
  }
}

class EventDefinition {
  const EventDefinition({
    required this.id,
    required this.title,
    required this.text,
    required this.choices,
    required this.when,
    required this.weight,
    required this.cooldown,
    required this.max,
  });
  final String id;
  final LocalizedText title, text;
  final List<EventChoice> choices;
  final Map<String, Object> when;
  final int weight, cooldown, max;

  EventChoice? choice(String id) {
    for (final c in choices) {
      if (c.id == id) return c;
    }
    return null;
  }

  factory EventDefinition.fromJson(Object? data) {
    if (data is! Map<String, dynamic>) {
      throw const FormatException('Invalid event');
    }
    final when = data['when'];
    if (when is! Map<String, dynamic> ||
        when.entries.any(
          (e) =>
              !_conditionKeys.contains(e.key) ||
              switch (e.key) {
                'appointment' => e.value is! bool,
                'route' || 'after' => e.value is! String,
                _ => e.value is! int,
              },
        )) {
      throw const FormatException('Invalid conditions');
    }
    final choices = [
      for (final c in data['choices'] as List) EventChoice.fromJson(c),
    ];
    if (choices.map((c) => c.id).toSet().length != choices.length ||
        !choices.any((c) => c.isFree)) {
      throw const FormatException('Choices must be unique with a free option');
    }
    return EventDefinition(
      id: _id(data['id']),
      title: LocalizedText.fromJson(data['title']),
      text: LocalizedText.fromJson(data['text']),
      choices: List.unmodifiable(choices),
      when: Map.unmodifiable(when.cast<String, Object>()),
      weight: _positive(data['weight']),
      cooldown: _positive(data['cooldown']),
      max: _positive(data['max']),
    );
  }
}

class EventCatalog {
  const EventCatalog(this.events);
  static const empty = EventCatalog([]);
  final List<EventDefinition> events;

  factory EventCatalog.fromJson(String source) {
    final data = jsonDecode(source);
    if (data is! List) throw const FormatException('Invalid event catalog');
    final events = [for (final e in data) EventDefinition.fromJson(e)];
    if (events.map((e) => e.id).toSet().length != events.length) {
      throw const FormatException('Duplicate event');
    }
    return EventCatalog(List.unmodifiable(events));
  }

  EventDefinition find(String id) => events.firstWhere(
    (e) => e.id == id,
    orElse: () => throw FormatException('Unknown event: $id'),
  );
}
