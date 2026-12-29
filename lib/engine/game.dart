import 'waits.dart';

import 'dart:math';

import 'characters.dart';
import 'difficulty.dart';
import 'documents.dart';
import 'events.dart';
import 'interview.dart';
import 'news.dart';
import 'people.dart';
import 'trip.dart';
import 'routes.dart';

/// Pure simulation. All amounts and routes are fictional.
enum ActionId {
  prepare,
  overtime,
  focus,
  rest,
  family,
  friends,
  earlyAppointment,
}

/// The single most useful thing to do now; the UI turns it into a hint.
enum Advice {
  review,
  noLeave,
  travel,
  event,
  attend,
  plan,
  rest,
  earn,
  prepare,
  book,
  wait,
}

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
  InterviewState? interview;
  TripState? trip;
  Difficulty difficulty = Difficulty.balanced;
  int seed = 1;
  String? activeEvent;
  String routeId = 'italy';
  String characterId = 'deniz';
  String characterName = 'Deniz';
  int monthlyIncome = 1000;
  Employment employment = Employment.salaried;

  /// The day the current job or business began; before day 1 for old ones.
  int jobStart = 1 - 2 * yearDays;

  /// Sets the job to have begun [months] before today.
  void startJob(int months) => jobStart = day - months * 30;
  int monthlyExpenses = 650;
  int day = 1;
  int balance = 1800;
  int stress = 20;
  int energy = 80;

  /// Document id to the day it was prepared.
  final Map<String, int> papers = {};

  /// Strength added or lost through events, on top of the papers.
  int fileNote = 0;
  int performance = 50;
  int family = 60;
  int friend = 60;

  /// Six points across three skills, each 0 to 4.
  final Map<String, int> traits = {
    'organisation': 2,
    'communication': 2,
    'stamina': 2,
  };

  /// Portrait choices only. The simulation never reads them.
  final Map<String, int> look = {
    'skin': 2,
    'hair': 1,
    'hairColor': 1,
    'facial': 0,
    'eyes': 0,
    'glasses': 0,
    'outfit': 0,
    'build': 1,
  };
  int relationship = 70;
  int leave = 8;
  int? appointmentDay;
  bool applied = false;
  VisaType visaType = VisaType.tourist;

  /// When an appeal is answered, and the file it argues from.
  int? appealDay;
  int appealScore = 0;

  /// A decision still waiting out its real time.
  Review? review;
  bool actedToday = false;
  final List<HistoryEntry> history = [];
  final List<Sample> samples = [];
  final List<PendingEffect> pending = [];
  final Set<String> appliedDecisions = {};
}

/// How the career stood on one day, for the history charts.
class Sample {
  const Sample(this.day, this.balance, this.stress, this.readiness);
  final int day, balance, stress, readiness;
}

/// One a week; this many cover the three career years and a little more.
const maxSamples = 200;

/// What a visa chance is made of. The file sets the base; the rest nudges it.
/// Nothing about looks, names or nationality is ever a factor.
/// Why the applicant is going. Each asks for its own papers and proof.
enum VisaType { tourist, business, family, study }

enum Factor {
  purpose,
  file,
  country,
  condition,
  profession,
  seniority,
  savings,
  surplus,
  work,
  record,
}

/// No application is a sure thing.
const maxChance = 97;

/// What visibly held an application back.
enum Weakness { papers, contradiction, savings, condition, work, purpose }

const yearDays = 360;
const careerDays = 3 * yearDays;
const carriedLeave = 3;
const chapterCities = [1, 3, 5];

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

  /// The same career looking at another destination.
  GameEngine toward(RouteDefinition other) => GameEngine(state, other, events);

  Difficulty get rules => state.difficulty;
  int _scaledCost(int base) => base * rules.costPercent ~/ 100;
  int _feeFor(RouteDefinition of, NewsItem item) =>
      _scaledCost(of.fee) * item.feePercent ~/ 100;
  int _waitFor(RouteDefinition of, NewsItem item) =>
      (of.waitDays + item.waitDelta) * rules.waitPercent ~/ 100;
  int get fee => _feeFor(route, news);
  int get waitDays => _waitFor(route, news);
  int get overtimePay => rules.overtimePay * news.payPercent ~/ 100;
  int get expenses => state.monthlyExpenses * rules.expensePercent ~/ 100;
  int validDays(DocumentDefinition paper) =>
      paper.validDays * rules.validityPercent ~/ 100;

  int _trait(String key) => state.traits[key] ?? 0;

  /// What this route asks for, for this kind of visa.
  List<String> get papers {
    final (drop, add) = switch (state.visaType) {
      VisaType.tourist => (const <String>[], const <String>[]),
      VisaType.business => (const <String>[], const ['invitation']),
      VisaType.family => (const ['reservation'], const ['invitation']),
      VisaType.study => (
        const ['reservation', 'itinerary'],
        const ['invitation'],
      ),
    };
    return [
      for (final id in route.papers)
        if (!drop.contains(id)) id,
      for (final id in add)
        if (!route.papers.contains(id)) id,
    ];
  }

  /// The kind of visa is fixed once an appointment is taken.
  bool chooseVisa(VisaType type) {
    if (state.appointmentDay != null ||
        state.applied ||
        state.review != null ||
        state.appealDay != null) {
      return false;
    }
    if (type == state.visaType) return true;
    state.visaType = type;
    state.history.add(HistoryEntry(state.day, 'visa:${type.name}', 0));
    return true;
  }

  int get _purposePoints => switch (state.visaType) {
    VisaType.tourist => 0,
    VisaType.business => state.performance >= 60 ? 4 : -4,
    VisaType.family => state.family >= 60 ? 4 : -4,
    VisaType.study => state.employment == Employment.student ? 4 : -6,
  };

  List<DocumentDefinition> get requiredPapers => [
    for (final id in papers) DocumentDefinition.find(id)!,
  ];

  /// First day on which the prepared paper no longer counts.
  int? expiresOn(String id) {
    final prepared = state.papers[id];
    return prepared == null
        ? null
        : prepared + validDays(DocumentDefinition.find(id)!);
  }

  bool isValid(String id, [int? day]) {
    final expiry = expiresOn(id);
    return expiry != null && (day ?? state.day) < expiry;
  }

  /// 0 to 100: share of required papers still valid, plus event strength.
  int get readiness => readinessOn(state.day);

  int readinessOn(int day) {
    final valid = papers.where((id) => isValid(id, day)).length;
    return ((valid * 100 / papers.length).round() + state.fileNote).clamp(
      0,
      100,
    );
  }

  int approvalsIn(Iterable<HistoryEntry> history) =>
      history.where((e) => e.key == 'approved').length;
  int get approvals => approvalsIn(state.history);

  int paperCost(DocumentDefinition paper) {
    final cost = _scaledCost(paper.cost) * news.paperPercent ~/ 100;
    return paper.id == 'reservation' && state.friend >= 75 ? cost ~/ 2 : cost;
  }

  /// Missing, expired, or running out before a booked appointment.
  bool needsPaper(String id) {
    final appointment = state.applied ? null : state.appointmentDay;
    return !isValid(id) ||
        (appointment != null &&
            !isValid(id, appointment) &&
            state.day > state.papers[id]!);
  }

  int paperEnergy(DocumentDefinition paper) {
    final cost = paper.energy - _trait('organisation');
    return cost < 2 ? 2 : cost;
  }

  int get restGain => 20 + _trait('stamina') * 3;

  bool canPrepare(String id) {
    final paper = DocumentDefinition.find(id);
    return paper != null &&
        state.interview == null &&
        !travelling &&
        !state.actedToday &&
        needsPaper(id) &&
        state.balance >= paperCost(paper) &&
        state.energy >= paperEnergy(paper);
  }

  /// Preparing a document uses the day, like any other action.
  bool prepare(String id, String decisionId) {
    if (state.appliedDecisions.contains(decisionId) || !canPrepare(id)) {
      return false;
    }
    final paper = DocumentDefinition.find(id)!;
    state.appliedDecisions.add(decisionId);
    state.actedToday = true;
    state.balance -= paperCost(paper);
    state.energy -= paperEnergy(paper);
    state.papers[id] = state.day;
    state.history.add(HistoryEntry(state.day, 'paper:$id', 0));
    return true;
  }

  /// The next required paper that is missing or expired and affordable.
  String? get nextPaper {
    for (final id in papers) {
      if (needsPaper(id) &&
          state.balance >= paperCost(DocumentDefinition.find(id)!) &&
          state.energy >= paperEnergy(DocumentDefinition.find(id)!)) {
        return id;
      }
    }
    return null;
  }

  bool canDo(ActionId action) =>
      state.interview == null &&
      !travelling &&
      !state.actedToday &&
      switch (action) {
        ActionId.prepare => nextPaper != null,
        ActionId.overtime => state.energy >= 15,
        ActionId.focus => state.energy >= 10,
        ActionId.rest => state.energy < 100 || state.stress > 0,
        ActionId.family => state.balance >= 30,
        ActionId.friends => state.balance >= 40,
        ActionId.earlyAppointment =>
          state.appointmentDay == null &&
              state.review == null &&
              state.appealDay == null &&
              state.balance >= fee &&
              state.leave > 0,
      };

  /// The caller supplies a unique decision ID; a duplicate is never applied.
  bool decide(ActionId action, String decisionId) {
    if (state.appliedDecisions.contains(decisionId) || !canDo(action)) {
      return false;
    }
    if (action == ActionId.prepare) return prepare(nextPaper!, decisionId);
    state.appliedDecisions.add(decisionId);
    state.actedToday = true;
    switch (action) {
      case ActionId.prepare:
        break;
      case ActionId.overtime:
        _apply({
          'balance': overtimePay,
          'energy': -15,
          'stress': 8,
          'performance': 3,
        });
      case ActionId.focus:
        _apply({'energy': -10, 'performance': 7, 'relationship': 2});
      case ActionId.rest:
        _apply({'energy': restGain, 'stress': -10});
      case ActionId.family:
        _apply({
          'balance': -30,
          'energy': 5,
          'stress': -8,
          'family': 8 + _trait('communication'),
        });
      case ActionId.friends:
        _apply({
          'balance': -40,
          'stress': -10,
          'friend': 8 + _trait('communication'),
        });
      case ActionId.earlyAppointment:
        state.balance -= fee;
        state.leave--;
        state.appointmentDay = state.day + waitDays;
        state.stress = (state.stress + 10).clamp(0, 100);
        state.pending.add(PendingEffect(state.day + 7, state.day));
    }
    state.history.add(HistoryEntry(state.day, action.name, 0));
    return true;
  }

  /// Advance one day at a time; stop for appointments and open events.
  bool advance() {
    if (state.appointmentDay == state.day && !state.applied) return false;
    if (state.activeEvent != null || travelling) return false;
    _passDay();
    _drawEvent();
    return true;
  }

  Sample get today => Sample(state.day, state.balance, state.stress, readiness);

  void _keepSample() {
    state.samples.add(today);
    if (state.samples.length > maxSamples) state.samples.removeAt(0);
  }

  void _passDay() {
    if (state.samples.isEmpty) _keepSample();
    state.day++;
    state.actedToday = false;
    if (state.appealDay != null && state.day >= state.appealDay!) {
      _answerAppeal();
    }
    if (state.day % yearDays == 1) {
      final carried = state.leave < carriedLeave ? state.leave : carriedLeave;
      state.leave = rules.annualLeave + carried;
      state.history.add(HistoryEntry(state.day, 'newYear', rules.annualLeave));
    }
    if (state.day % 30 == 0) {
      final net = state.monthlyIncome - expenses;
      state.balance += net;
      state.history.add(HistoryEntry(state.day, 'income', net));
      if (state.family >= 75) {
        state.balance += 60;
        state.history.add(HistoryEntry(state.day, 'support', 60));
      }
    }
    if (state.day % 10 == 0) {
      _apply({'family': -3, 'friend': -3, 'performance': -2});
    }
    if (state.day % 60 == 0) _review();
    final due = state.pending.where((e) => e.day <= state.day).toList();
    for (final effect in due) {
      _applyDue(effect);
      state.pending.remove(effect);
    }
    if (state.day % 7 == 1) _keepSample();
  }

  static const raise = 80;
  static const maxRaises = 5;

  void _review() {
    final raises = state.history.where((e) => e.key == 'raise').length;
    if (state.performance >= 70 &&
        state.relationship >= 60 &&
        raises < maxRaises) {
      state.monthlyIncome += raise;
      state.history.add(HistoryEntry(state.day, 'raise', raise));
    } else if (state.performance < 30) {
      _apply({'relationship': -8});
      state.history.add(HistoryEntry(state.day, 'warning', 8));
    }
  }

  void _applyDue(PendingEffect effect) {
    final eventId = effect.eventId;
    if (eventId == null) {
      _apply({'relationship': -(8 - _trait('communication'))});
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
    state.fileNote = (state.fileNote + change('documents')).clamp(-30, 20);
    state.family = (state.family + change('family')).clamp(0, 100);
    state.friend = (state.friend + change('friend')).clamp(0, 100);
    state.performance = (state.performance + change('performance')).clamp(
      0,
      100,
    );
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
        'route' => state.routeId == value,
        'after' => state.history.any((e) => e.key == 'event:$value'),
        'minFamily' => state.family >= (value as int),
        'maxFamily' => state.family <= (value as int),
        'minFriend' => state.friend >= (value as int),
        'maxFriend' => state.friend <= (value as int),
        'minPerformance' => state.performance >= (value as int),
        'minDay' => state.day >= (value as int),
        'minBalance' => state.balance >= (value as int),
        'maxBalance' => state.balance <= (value as int),
        'minStress' => state.stress >= (value as int),
        'maxEnergy' => state.energy <= (value as int),
        'minDocuments' => readiness >= (value as int),
        'maxDocuments' => readiness <= (value as int),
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
      (e) => e.key.startsWith('event:') && state.day - e.day < rules.eventGap,
    );
    if (tooSoon) return;
    if (_roll(0) % 100 >= rules.eventChance) return;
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
    // A new job is a new start, whatever it pays.
    if (id == 'job_offer' && choiceId == 'move') state.startJob(0);
    state.history.add(HistoryEntry(state.day, 'event:$id:$choiceId', 0));
    final later = choice.later;
    if (later != null) {
      state.pending.add(
        PendingEffect(state.day + later.days, state.day, id, choiceId),
      );
    }
    return true;
  }

  /// Skips quiet days, stopping at an event, appointment, payday, any logged
  /// consequence or a required paper running out.
  bool advanceToNext() {
    var moved = false;
    for (var i = 0; i < 60; i++) {
      final logged = state.history.length;
      final valid = papers.where(isValid).length;
      if (!advance()) break;
      moved = true;
      if (state.activeEvent != null ||
          state.history.length != logged ||
          (state.appointmentDay == state.day && !state.applied) ||
          travelling ||
          papers.where(isValid).length < valid) {
        break;
      }
    }
    return moved;
  }

  Advice get advice {
    if (state.activeEvent != null) return Advice.event;
    if (travelling) return Advice.travel;
    if (state.applied) return Advice.plan;
    if (state.review != null) return Advice.review;
    final appointment = state.appointmentDay;
    if (appointment == state.day) return Advice.attend;
    if (state.energy < 20) return Advice.rest;
    // Judge the file as it will be on the day it is examined.
    final ready = readinessOn(appointment ?? state.day) >= rules.approvedAt;
    if (!ready) {
      return nextPaper != null || state.actedToday
          ? Advice.prepare
          : Advice.earn;
    }
    if (appointment != null) return Advice.wait;
    if (state.leave == 0) return Advice.noLeave;
    return state.balance >= fee ? Advice.book : Advice.earn;
  }

  /// Continue the same career after a completed application.
  static const appealDays = 14;
  int get appealFee => fee ~/ 2;

  /// The last answer to this application, if nothing has replaced it.
  HistoryEntry? get _answer {
    for (final e in state.history.reversed) {
      if (e.key.startsWith('journey:')) return null;
      if (const {
        'approved',
        'moreDocuments',
        'rejected',
        'appeal',
        'appealLost',
      }.contains(e.key)) {
        return e;
      }
    }
    return null;
  }

  /// Standing at the fork a refusal leaves.
  bool get refused =>
      !state.applied &&
      state.review == null &&
      state.appointmentDay == null &&
      state.appealDay == null &&
      state.interview == null &&
      const {'rejected', 'appealLost'}.contains(_answer?.key);

  bool get canAppeal =>
      refused && _answer!.key == 'rejected' && state.balance >= appealFee;

  bool appeal({Duration? wait, DateTime? now}) {
    if (!canAppeal) return false;
    state.appealScore = _answer!.amount.clamp(0, 100);
    state.balance -= appealFee;
    if (wait != null) {
      final won = _roll(13) % 100 < chanceFor(score: state.appealScore);
      _seal(
        wait,
        now!,
        appeal: true,
        result: won ? 'approved' : 'appealLost',
        file: state.appealScore,
        lost: 0,
      );
    } else {
      state.appealDay = state.day + appealDays;
    }
    state.history.add(HistoryEntry(state.day, 'appeal', appealFee));
    return true;
  }

  void _answerAppeal() {
    final won = _roll(13) % 100 < chanceFor(score: state.appealScore);
    state.appealDay = null;
    _settleAppeal(won, state.appealScore);
  }

  void _settleAppeal(bool won, int score) {
    state.applied = won;
    state.history.add(
      HistoryEntry(state.day, won ? 'approved' : 'appealLost', score),
    );
  }

  /// A stamp for every visa granted and every border crossed, oldest first,
  /// as (route, day, entry).
  List<(String, int, bool)> get stamps {
    final ids = {
      state.routeId,
      for (final e in state.history)
        if (e.key.startsWith('journey:')) ...e.key.split(':').skip(1),
      for (final e in state.history)
        if (e.key.startsWith('trip:')) e.key.split(':')[1],
    };
    return [
      for (final id in ids)
        for (final e in applicationsTo(id))
          if (e.key == 'approved') (id, e.day, false),
      for (final e in state.history)
        if (e.key.startsWith('trip:')) (e.key.split(':')[1], e.day, true),
    ]..sort((a, b) => a.$2.compareTo(b.$2));
  }

  bool beginJourney(RouteDefinition next) {
    if (!(state.applied || refused) || state.trip != null) return false;
    final left = state.routeId;
    state.routeId = next.id;
    route = next;
    state.appointmentDay = null;
    state.applied = false;
    state.fileNote = 0;
    state.papers.removeWhere(
      (id, _) => DocumentDefinition.find(id)!.perJourney,
    );
    state.history.add(HistoryEntry(state.day, 'journey:${next.id}:$left', 0));
    return true;
  }

  int get trips => state.history.where((e) => e.key.startsWith('trip:')).length;

  int get year {
    final passed = (state.day - 1) ~/ yearDays;
    return passed < 2 ? passed + 1 : 3;
  }

  int get nextLeaveDay => ((state.day - 1) ~/ yearDays + 1) * yearDays + 1;

  /// Different cities the player should have seen by the end of this year.
  int get cityTarget => chapterCities[year - 1];

  /// Cities actually visited before the three years ran out.
  Set<String> get cities => {
    for (final e in state.history)
      if (e.key.startsWith('trip:') && e.day <= careerDays) e.key.substring(5),
  };

  bool get careerWon =>
      state.day > yearDays && cities.length >= chapterCities.last;

  bool get careerOver => careerWon || state.day > careerDays;

  /// True from departure day until the last moment is lived.
  bool get travelling =>
      state.trip != null && state.day >= state.trip!.departDay;

  /// An approval buys one trip, on the route it was given for.
  bool get canPlanTrip {
    if (!state.applied || state.trip != null) return false;
    final approved = state.history.lastIndexWhere((e) => e.key == 'approved');
    return approved >= 0 &&
        !state.history.skip(approved).any((e) => e.key.startsWith('trip:'));
  }

  int tripPrice(TripPlan plan) {
    final flight =
        plan.flight.price * route.fee ~/ 250 * plan.departure.pricePercent;
    return _scaledCost(
      flight ~/ 100 + (plan.stay.nightly + dailySpending) * plan.length,
    );
  }

  bool canBook(TripPlan plan) =>
      canPlanTrip &&
      tripLengths.contains(plan.length) &&
      state.balance >= tripPrice(plan) &&
      state.leave >= plan.length &&
      (plan.stay != Stay.friend || state.friend >= 75);

  bool bookTrip(TripPlan plan) {
    if (!canBook(plan)) return false;
    final price = tripPrice(plan);
    state.balance -= price;
    state.leave -= plan.length;
    state.trip = TripState(plan, state.day + plan.departure.inDays);
    state.history.add(HistoryEntry(state.day, 'booking', price));
    return true;
  }

  TripMoment? get moment {
    if (!travelling) return null;
    final trip = state.trip!;
    final options = TripMoment.phases[trip.moment];
    // Fixed by the departure day, so a reload shows the same moment.
    return options[(state.seed + trip.departDay + trip.moment) %
        options.length];
  }

  TripChoice? _tripChoice(String id) {
    for (final choice in moment?.choices ?? const <TripChoice>[]) {
      if (choice.id == id) return choice;
    }
    return null;
  }

  bool canTake(String choiceId) {
    final choice = _tripChoice(choiceId);
    return choice != null &&
        state.activeEvent == null &&
        state.balance + (choice.effects['balance'] ?? 0) >= 0;
  }

  /// Lives one moment, then moves to the next one or home.
  bool take(String choiceId) {
    if (!canTake(choiceId)) return false;
    final current = moment!;
    final choice = _tripChoice(choiceId)!;
    final trip = state.trip!;
    _apply(choice.effects);
    state.history.add(
      HistoryEntry(state.day, 'moment:${current.id}:$choiceId', 0),
    );
    trip.moment++;
    final next = trip.departDay + trip.schedule[trip.moment];
    while (state.day < next) {
      _passDay();
    }
    if (trip.moment == TripMoment.phases.length) {
      _apply(trip.plan.flight.effects);
      _apply(trip.plan.stay.effects);
      _apply({'stress': -20});
      state.trip = null;
      state.history.add(HistoryEntry(state.day, 'trip:${state.routeId}', 0));
    }
    state.actedToday = false;
    return true;
  }

  /// The headline for a two-week period, fixed by the seed.
  NewsItem _newsIn(int period) {
    if (period == 0) return NewsItem.quiet;
    const modulus = 2147483647;
    var value =
        (state.seed % 1000003 * 3301 + period * 15485) % (modulus - 1) + 1;
    for (var i = 0; i < 4; i++) {
      value = value * 16807 % modulus;
    }
    return NewsItem.values[value % NewsItem.values.length];
  }

  NewsItem get news => _newsIn((state.day - 1) ~/ newsPeriod);

  /// Interview results for one country, oldest first. A journey entry names
  /// the country left behind; a trip names the one just visited.
  List<HistoryEntry> applicationsTo(String routeId) {
    String? at = state.routeId;
    final found = <HistoryEntry>[];
    for (final e in state.history.reversed) {
      final parts = e.key.split(':');
      if (parts.first == 'journey') {
        at = parts.length > 2 ? parts[2] : null;
      } else if (parts.first == 'trip') {
        at = parts[1];
      } else if (at == routeId &&
          const {'approved', 'moreDocuments', 'rejected'}.contains(e.key)) {
        found.add(e);
      }
    }
    return found.reversed.toList();
  }

  /// First day, appointment fee and wait for a country in the latest news
  /// periods, oldest first.
  List<(int, int, int)> quoteTrend(RouteDefinition of, {int periods = 8}) {
    final now = (state.day - 1) ~/ newsPeriod;
    return [
      for (var p = max(0, now - periods + 1); p <= now; p++)
        (p * newsPeriod + 1, _feeFor(of, _newsIn(p)), _waitFor(of, _newsIn(p))),
    ];
  }

  /// First day and headline of each period so far, newest first.
  List<(int, NewsItem)> get newsFeed => [
    for (var p = (state.day - 1) ~/ newsPeriod; p >= 0; p--)
      (p * newsPeriod + 1, _newsIn(p)),
  ];

  Line lineFor(Person person) =>
      person.lines.firstWhere((line) => line.when?.call(this) ?? true);

  bool canTalk(Person person) =>
      state.activeEvent == null &&
      state.interview == null &&
      !travelling &&
      !state.history.any(
        (e) =>
            e.key.startsWith('talk:${person.name}:') &&
            state.day - e.day < talkCooldown,
      );

  bool canReply(Reply reply) =>
      state.balance + (reply.effects['balance'] ?? 0) >= 0;

  bool talk(Person person, String replyId) {
    if (!canTalk(person)) return false;
    final line = lineFor(person);
    for (final reply in line.replies) {
      if (reply.id == replyId && canReply(reply)) {
        _apply(reply.effects);
        state.history.add(
          HistoryEntry(state.day, 'talk:${person.name}:${line.id}:$replyId', 0),
        );
        return true;
      }
    }
    return false;
  }

  /// Opens the interview on the appointment day. History questions come first
  /// after the purpose; the rest rotate with the seed and day.
  bool startInterview() {
    if (state.appointmentDay != state.day ||
        state.applied ||
        state.interview != null) {
      return false;
    }
    final raised = <String>[];
    final general = <String>[];
    for (final q in InterviewQuestion.all.skip(1)) {
      if (q.when == null) {
        general.add(q.id);
      } else if (q.when!(this)) {
        raised.add(q.id);
      }
    }
    final turn = _roll(2) % general.length;
    state.interview = InterviewState(
      [
        InterviewQuestion.all.first.id,
        ...raised,
        ...general.skip(turn),
        ...general.take(turn),
      ].take(rules.questions).toList(),
    );
    return true;
  }

  int _fileChance(int score) {
    final high = rules.approvedAt, low = rules.retryAt;
    if (score >= high) return 68 + (score - high);
    if (score >= low) return 30 + (score - low) * 35 ~/ (high - low);
    return score * 25 ~/ low;
  }

  /// The parts of the chance for a file of this [score]; they add up to it.
  /// This is a fictional game figure and predicts no real decision.
  List<(Factor, int)> factors({required int score}) {
    if (score <= 0) return const [(Factor.file, 0)];
    int count(String key) => state.history.where((e) => e.key == key).length;
    int metric(String key) => route.metrics[key] ?? 50;
    final surplus = state.monthlyIncome - state.monthlyExpenses;
    // A thin file cannot be carried, or sunk, by the rest of one's life.
    int weighed(int points) =>
        points * min(score, rules.retryAt) ~/ rules.retryAt;
    final parts = <(Factor, int)>[
      (Factor.file, min(maxChance, _fileChance(score))),
      // Where the route is predictable and has room, the same file goes
      // further; weighted by the file, so it cannot carry an empty one.
      (
        Factor.country,
        (metric('predictability') +
                metric('capacity') -
                metric('complexity') -
                metric('density')) *
            score ~/
            200,
      ),
      (
        Factor.condition,
        route.condition == null ? 0 : weighed(conditionMet ? 5 : -5),
      ),
      (Factor.purpose, weighed(_purposePoints)),
      (Factor.profession, weighed(_professionPoints)),
      (Factor.seniority, weighed(_seniorityPoints)),
      (
        Factor.savings,
        state.balance >= fee * 4
            ? 5
            : state.balance < fee
            ? -5
            : 0,
      ),
      (
        Factor.surplus,
        surplus >= 400
            ? 3
            : surplus <= 150
            ? -3
            : 0,
      ),
      (
        Factor.work,
        state.performance >= 70
            ? 4
            : state.performance < 35
            ? -4
            : 0,
      ),
      (
        Factor.record,
        min(9, count('approved') * 3) - min(12, count('rejected') * 6),
      ),
    ];
    // Trim or lift the last parts so the list still adds up within 0..97.
    final total = parts.fold(0, (sum, p) => sum + p.$2);
    final excess = total - total.clamp(0, maxChance);
    if (excess != 0) parts[0] = (Factor.file, parts[0].$2 - excess);
    return [
      for (final (i, part) in parts.indexed)
        if (i == 0 || part.$2 != 0) part,
    ];
  }

  /// Whole months in the current job or business.
  int get tenureMonths => (state.day - state.jobStart) ~/ 30;

  /// Whether this route's own condition holds today.
  bool get conditionMet {
    int refusals() => state.history.where((e) => e.key == 'rejected').length;
    final bank = state.papers['bank'];
    return switch (route.condition) {
      null => false,
      RouteCondition.cushion => state.balance >= fee * 5,
      RouteCondition.steady =>
        state.employment == Employment.student
            ? state.family >= 60
            : tenureMonths >= 24,
      RouteCondition.freshBank =>
        bank != null && state.day - bank <= 14 && isValid('bank'),
      RouteCondition.cleanRecord =>
        refusals() == 0 && _trait('organisation') >= 2,
      RouteCondition.homeTies => state.family >= 60,
      RouteCondition.rested => state.leave >= 6,
      RouteCondition.travelled => state.history.any((e) => e.key == 'approved'),
    };
  }

  /// What the way someone earns says about a settled life.
  int get _professionPoints => switch (state.employment) {
    Employment.salaried => 0,
    Employment.owner => state.balance >= fee * 6 ? 5 : -2,
    Employment.student => state.family >= 60 ? 4 : -3,
  };

  int get _seniorityPoints => state.employment == Employment.student
      ? 0
      : tenureMonths >= 36
      ? 4
      : tenureMonths < 12
      ? -5
      : 0;

  List<Weakness> weaknesses({required int penalty}) => [
    if (papers.any((id) => !isValid(id))) Weakness.papers,
    if (penalty > 0) Weakness.contradiction,
    if (state.balance < fee * 4) Weakness.savings,
    if (route.condition != null && !conditionMet) Weakness.condition,
    if (_purposePoints < 0) Weakness.purpose,
    if (state.performance < 40) Weakness.work,
  ];

  int chanceFor({required int score}) =>
      factors(score: score).fold(0, (sum, part) => sum + part.$2);

  /// The chance if the interview were decided now.
  int get chance => chanceFor(score: interviewScore);

  int get interviewScore => (readiness - interviewPenalty).clamp(0, 100);

  InterviewQuestion? get question {
    final interview = state.interview;
    return interview == null
        ? null
        : InterviewQuestion.find(interview.questions[interview.answers.length]);
  }

  /// Answers in an order that does not give the best one away.
  List<InterviewAnswer> get offeredAnswers {
    final answers = question!.answers;
    final turn = _roll(3 + state.interview!.answers.length) % answers.length;
    return [...answers.skip(turn), ...answers.take(turn)];
  }

  int penaltyFor(InterviewAnswer answer) {
    final holds = answer.holds;
    if (holds == null) return InterviewQuestion.vaguePenalty;
    // Honestly admitting a gap costs nothing extra: the gap already counts.
    return holds(this) ? 0 : InterviewQuestion.falsePenalty;
  }

  /// Records one answer; returns the result once the last one is given.
  /// With a [wait] the decision is sealed until [collect] finds it ready.
  String? answer(String answerId, {Duration? wait, DateTime? now}) {
    final current = question;
    final chosen = current?.answer(answerId);
    if (chosen == null) return null;
    final penalty = penaltyFor(chosen);
    if (penalty > 0) {
      state.history.add(
        HistoryEntry(state.day, 'answer:${current!.id}:$answerId', penalty),
      );
    }
    final interview = state.interview!..answers.add(answerId);
    if (interview.answers.length < interview.questions.length) return null;
    return _decide(wait, now);
  }

  /// Opens a sealed decision once its time is up.
  Review? collect(DateTime now) {
    final review = state.review;
    if (review == null || !review.ready(now)) return null;
    state.review = null;
    if (review.appeal) {
      _settleAppeal(review.result == 'approved', review.file);
    } else {
      _settle(review.result, review.file);
    }
    return review;
  }

  /// Takes a share off the wait. The sealed result is never touched.
  bool boost(DateTime now) {
    final review = state.review;
    if (review == null || !review.canBoost(now)) return false;
    review.readyAt -= review.saving(now).inMilliseconds;
    review.boosts++;
    return true;
  }

  void _seal(
    Duration wait,
    DateTime now, {
    required bool appeal,
    required String result,
    required int file,
    required int lost,
  }) {
    state.review = Review(
      appeal: appeal,
      result: result,
      file: file,
      lost: lost,
      chance: chanceFor(score: file - lost),
      weaknesses: [for (final w in weaknesses(penalty: lost)) w.name],
      startedAt: now.millisecondsSinceEpoch,
      readyAt: now.add(wait).millisecondsSinceEpoch,
    );
  }

  /// Total points lost so far in the open interview.
  int get interviewPenalty {
    final interview = state.interview;
    if (interview == null) return 0;
    var total = 0;
    for (var i = 0; i < interview.answers.length; i++) {
      final q = InterviewQuestion.find(interview.questions[i])!;
      total += penaltyFor(q.answer(interview.answers[i])!);
    }
    return total;
  }

  /// The officer decides by the chance, drawn from the career's seed and the
  /// day, so reloading cannot change it. A file short of strong that is not
  /// approved is asked for more; a weak one is refused.
  String _decide(Duration? wait, DateTime? now) {
    final score = interviewScore;
    final result = _roll(11) % 100 < chanceFor(score: score)
        ? 'approved'
        : score >= rules.retryAt
        ? 'moreDocuments'
        : 'rejected';
    if (wait != null) {
      _seal(
        wait,
        now!,
        appeal: false,
        result: result,
        file: readiness,
        lost: readiness - score,
      );
      state.interview = null;
      state.appointmentDay = null;
    } else {
      _settle(result, score);
    }
    return result;
  }

  void _settle(String result, int score) {
    if (result == 'moreDocuments') {
      state.appointmentDay = state.day + rules.retryDays;
      // The request says what was wrong, so the next file no longer carries it.
      if (state.fileNote < 0) state.fileNote = 0;
    } else {
      // A refusal is not the end of the application: it leaves a choice.
      state.applied = result == 'approved';
      if (!state.applied) state.appointmentDay = null;
    }
    state.interview = null;
    state.history.add(HistoryEntry(state.day, result, score));
  }
}
