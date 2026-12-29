import 'events.dart';
import 'routes.dart';

/// Pure simulation. All amounts and routes are fictional.
enum ActionId { prepare, overtime, rest, earlyAppointment }

class HistoryEntry {
  const HistoryEntry(this.day, this.key, this.amount);
  final int day;
  final String key;
  final int amount;
}

/// A consequence waiting for its day. Without an event it is the manager's
/// reaction to leave; otherwise it is the named choice's delayed outcome.
class PendingEffect {
  const PendingEffect(this.day, this.sourceDay, [this.eventId, this.choiceId]);
  final int day;
  final int sourceDay;
  final String? eventId, choiceId;
}

class GameState {
  int seed = 1;
  String? activeEvent;
  String routeId = 'italy';
  String characterId = 'deniz';
  String characterName = 'Deniz';
  int monthlyIncome = 1000;
  int monthlyExpenses = 650;
  int day = 1;
  int balance = 1800;
  int stress = 20;
  int energy = 80;
  int documents = 0;
  int relationship = 70;
  int leave = 8;
  int? appointmentDay;
  bool applied = false;
  bool actedToday = false;
  final List<HistoryEntry> history = [];
  final List<PendingEffect> pending = [];
  final Set<String> appliedDecisions = {};
}

class GameEngine {
  GameEngine([
    GameState? state,
    RouteDefinition? route,
    this.events = EventCatalog.empty,
  ]) : state = state ?? GameState(),
       route = route ?? RouteDefinition.defaultItaly;
  final GameState state;
  final EventCatalog events;
  RouteDefinition route;

  static const _firstEventDay = 3;
  static const _eventChancePercent = 28;
  static const _minDaysBetweenEvents = 3;

  bool canDo(ActionId action) =>
      !state.actedToday &&
      switch (action) {
        ActionId.prepare =>
          state.documents < 100 && state.balance >= 100 && state.energy >= 10,
        ActionId.overtime => state.energy >= 15,
        ActionId.rest => state.energy < 100 || state.stress > 0,
        ActionId.earlyAppointment =>
          state.appointmentDay == null &&
              state.balance >= route.fee &&
              state.leave > 0,
      };

  /// The caller supplies a unique decision ID; a duplicate is never applied.
  bool decide(ActionId action, String decisionId) {
    if (state.appliedDecisions.contains(decisionId) || !canDo(action)) {
      return false;
    }
    state.appliedDecisions.add(decisionId);
    state.actedToday = true;
    switch (action) {
      case ActionId.prepare:
        state.balance -= 100;
        state.energy -= 10;
        state.documents = (state.documents + 25).clamp(0, 100);
      case ActionId.overtime:
        state.balance += 180;
        state.energy -= 15;
        state.stress = (state.stress + 8).clamp(0, 100);
      case ActionId.rest:
        state.energy = (state.energy + 20).clamp(0, 100);
        state.stress = (state.stress - 10).clamp(0, 100);
      case ActionId.earlyAppointment:
        state.balance -= route.fee;
        state.leave--;
        state.appointmentDay = state.day + route.waitDays;
        state.stress = (state.stress + 10).clamp(0, 100);
        state.pending.add(PendingEffect(state.day + 7, state.day));
    }
    state.history.add(HistoryEntry(state.day, action.name, 0));
    return true;
  }

  /// Advance one day at a time; stop for appointments and open events.
  bool advance() {
    if (state.appointmentDay == state.day && !state.applied) return false;
    if (state.activeEvent != null) return false;
    state.day++;
    state.actedToday = false;
    if (state.day % 30 == 0) {
      final net = state.monthlyIncome - state.monthlyExpenses;
      state.balance += net;
      state.history.add(HistoryEntry(state.day, 'income', net));
    }
    final due = state.pending.where((e) => e.day <= state.day).toList();
    for (final effect in due) {
      _applyDue(effect);
      state.pending.remove(effect);
    }
    _drawEvent();
    return true;
  }

  void _applyDue(PendingEffect effect) {
    final eventId = effect.eventId;
    if (eventId == null) {
      state.relationship = (state.relationship - 8).clamp(0, 100);
      state.history.add(HistoryEntry(state.day, 'manager', effect.sourceDay));
      return;
    }
    final outcome = events.find(eventId).choice(effect.choiceId!)?.later;
    if (outcome == null) return;
    _apply(outcome.effects);
    state.history.add(
      HistoryEntry(
        state.day,
        'followup:$eventId:${effect.choiceId}',
        effect.sourceDay,
      ),
    );
  }

  void _apply(Effects effects) {
    int change(String key) => effects[key] ?? 0;
    final balance = state.balance + change('balance');
    state.balance = balance < 0 ? 0 : balance;
    final leave = state.leave + change('leave');
    state.leave = leave < 0 ? 0 : leave;
    state.energy = (state.energy + change('energy')).clamp(0, 100);
    state.stress = (state.stress + change('stress')).clamp(0, 100);
    state.documents = (state.documents + change('documents')).clamp(0, 100);
    state.relationship = (state.relationship + change('relationship')).clamp(
      0,
      100,
    );
    final appointment = state.appointmentDay;
    final shift = change('appointment');
    if (shift != 0 && appointment != null && appointment > state.day) {
      final moved = appointment + shift;
      state.appointmentDay = moved > state.day ? moved : state.day + 1;
    }
  }

  /// Deterministic draw that depends only on the seed and the day, so a
  /// reloaded save follows the same timeline. Stays exact on the web, where
  /// integers above 2^53 lose precision.
  int _roll(int salt) {
    const modulus = 2147483647;
    var value =
        (state.seed % 1000003 * 2029 + state.day * 7919 + salt * 104729) %
            (modulus - 1) +
        1;
    for (var i = 0; i < 4; i++) {
      value = value * 48271 % modulus;
      value ^= value >> 13;
    }
    return value;
  }

  bool _eligible(EventDefinition event) {
    final appointment = state.appointmentDay != null && !state.applied;
    for (final MapEntry(:key, :value) in event.when.entries) {
      final met = switch (key) {
        'appointment' => appointment == value,
        'minDay' => state.day >= (value as int),
        'minBalance' => state.balance >= (value as int),
        'maxBalance' => state.balance <= (value as int),
        'minStress' => state.stress >= (value as int),
        'maxEnergy' => state.energy <= (value as int),
        'minDocuments' => state.documents >= (value as int),
        'maxDocuments' => state.documents <= (value as int),
        'minRelationship' => state.relationship >= (value as int),
        'maxRelationship' => state.relationship <= (value as int),
        _ => false,
      };
      if (!met) return false;
    }
    final prefix = 'event:${event.id}:';
    final past = state.history.where((e) => e.key.startsWith(prefix));
    return past.length < event.max &&
        past.every((e) => state.day - e.day >= event.cooldown);
  }

  void _drawEvent() {
    if (state.day < _firstEventDay || state.appointmentDay == state.day) return;
    final tooSoon = state.history.any(
      (e) =>
          e.key.startsWith('event:') &&
          state.day - e.day < _minDaysBetweenEvents,
    );
    if (tooSoon) return;
    if (_roll(0) % 100 >= _eventChancePercent) return;
    final pool = events.events.where(_eligible).toList();
    if (pool.isEmpty) return;
    var ticket = _roll(1) % pool.fold(0, (sum, e) => sum + e.weight);
    for (final event in pool) {
      ticket -= event.weight;
      if (ticket < 0) {
        state.activeEvent = event.id;
        return;
      }
    }
  }

  bool affordable(EventChoice choice) =>
      state.balance + (choice.effects['balance'] ?? 0) >= 0 &&
      state.leave + (choice.effects['leave'] ?? 0) >= 0;

  bool canChoose(String choiceId) {
    final active = state.activeEvent;
    if (active == null) return false;
    final choice = events.find(active).choice(choiceId);
    return choice != null && affordable(choice);
  }

  /// Applies one choice of the open event and closes it.
  bool resolve(String choiceId) {
    if (!canChoose(choiceId)) return false;
    final id = state.activeEvent!;
    final choice = events.find(id).choice(choiceId)!;
    state.activeEvent = null;
    _apply(choice.effects);
    state.history.add(HistoryEntry(state.day, 'event:$id:$choiceId', 0));
    final later = choice.later;
    if (later != null) {
      state.pending.add(
        PendingEffect(state.day + later.days, state.day, id, choiceId),
      );
    }
    return true;
  }

  /// Continue the same career after a completed application.
  bool beginJourney(RouteDefinition next) {
    if (!state.applied) return false;
    state.routeId = next.id;
    route = next;
    state.appointmentDay = null;
    state.applied = false;
    state.documents = 0;
    state.history.add(HistoryEntry(state.day, 'journey:${next.id}', 0));
    return true;
  }

  String? submit() {
    if (state.appointmentDay != state.day || state.applied) return null;
    state.applied = true;
    final result = state.documents >= 75 ? 'approved' : 'moreDocuments';
    state.history.add(HistoryEntry(state.day, result, state.documents));
    return result;
  }
}
