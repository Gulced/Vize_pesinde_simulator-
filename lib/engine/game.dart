import 'routes.dart';

/// Pure simulation. All amounts and routes are fictional.
enum ActionId { prepare, overtime, rest, earlyAppointment }

class HistoryEntry {
  const HistoryEntry(this.day, this.key, this.amount);
  final int day;
  final String key;
  final int amount;
}

class PendingEffect {
  const PendingEffect(this.day, this.sourceDay);
  final int day;
  final int sourceDay;
}

class GameState {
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
  GameEngine([GameState? state, RouteDefinition? route])
    : state = state ?? GameState(),
      route = route ?? RouteDefinition.defaultItaly;
  final GameState state;
  RouteDefinition route;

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

  /// Advance one day at a time; stop at the appointment until resolved.
  bool advance() {
    if (state.appointmentDay == state.day && !state.applied) return false;
    state.day++;
    state.actedToday = false;
    if (state.day % 30 == 0) {
      final net = state.monthlyIncome - state.monthlyExpenses;
      state.balance += net;
      state.history.add(HistoryEntry(state.day, 'income', net));
    }
    final due = state.pending.where((e) => e.day <= state.day).toList();
    for (final effect in due) {
      state.relationship = (state.relationship - 8).clamp(0, 100);
      state.history.add(HistoryEntry(state.day, 'manager', effect.sourceDay));
      state.pending.remove(effect);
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
