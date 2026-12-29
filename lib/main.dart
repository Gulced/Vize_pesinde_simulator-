import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'l10n/app_localizations.dart';
import 'engine/game.dart';
import 'engine/characters.dart';
import 'engine/events.dart';
import 'engine/routes.dart';
import 'storage/key_value_store.dart';
import 'storage/platform_store.dart';
import 'storage/save_repository.dart';
import 'ui/event_card.dart';
import 'ui/route_flag.dart';

void main() => runApp(const VisaQuest());

class VisaQuest extends StatefulWidget {
  const VisaQuest({
    super.key,
    this.store,
    this.catalog,
    this.characters,
    this.events,
  });
  final EventCatalog? events;
  final KeyValueStore? store;
  final RouteCatalog? catalog;
  final CharacterCatalog? characters;
  @override
  State<VisaQuest> createState() => _VisaQuestState();
}

class _VisaQuestState extends State<VisaQuest> {
  Locale locale = const Locale('tr');
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    locale: locale,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    theme: ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xff0b111b),
      colorScheme: const ColorScheme.dark(
        primary: Color(0xff41b9ad),
        surface: Color(0xff182638),
      ),
      useMaterial3: true,
    ),
    home: Dashboard(
      store: widget.store,
      catalog: widget.catalog,
      characters: widget.characters,
      events: widget.events,
      onLanguage: () => setState(
        () => locale = Locale(locale.languageCode == 'tr' ? 'en' : 'tr'),
      ),
    ),
  );
}

class Dashboard extends StatefulWidget {
  const Dashboard({
    super.key,
    required this.onLanguage,
    this.store,
    this.catalog,
    this.characters,
    this.events,
  });
  final EventCatalog? events;
  final VoidCallback onLanguage;
  final KeyValueStore? store;
  final RouteCatalog? catalog;
  final CharacterCatalog? characters;
  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  GameEngine game = GameEngine();
  late final SaveRepository repository;
  RouteCatalog? catalog;
  CharacterCatalog? characters;
  EventCatalog events = EventCatalog.empty;
  int eventViews = 0;
  int slot = 1;
  bool busy = true;
  bool ready = false;
  bool dirty = false;
  bool recovered = false;
  bool loadError = false;
  bool loadCorrupt = false;
  bool hasSaved = false;

  @override
  void initState() {
    super.initState();
    repository = SaveRepository(widget.store ?? createPlatformStore());
    catalog = widget.catalog;
    characters = widget.characters;
    load(1);
  }

  static int newSeed() => Random().nextInt(2147483645) + 1;

  Future<void> load(int target) async {
    setState(() {
      busy = true;
      loadError = false;
    });
    try {
      final routes =
          catalog ??
          RouteCatalog.fromJson(
            await rootBundle.loadString('assets/data/routes.json'),
          );
      final people =
          characters ??
          CharacterCatalog.fromJson(
            await rootBundle.loadString('assets/data/characters.json'),
          );
      // Uncached: a cached future from one widget test never completes in the
      // next test's fake-async zone.
      final world =
          widget.events ??
          EventCatalog.fromJson(
            await rootBundle.loadString(
              'assets/data/events.json',
              cache: false,
            ),
          );
      final result = await repository.load(target);
      final state = result.state ?? (GameState()..seed = newSeed());
      final route = routes.find(state.routeId);
      people.find(state.characterId);
      if (state.activeEvent != null) world.find(state.activeEvent!);
      for (final effect in state.pending) {
        if (effect.eventId != null) world.find(effect.eventId!);
      }
      if (!mounted) return;
      setState(() {
        catalog = routes;
        characters = people;
        events = world;
        game = GameEngine(state, route, world);
        slot = target;
        recovered = result.recovered;
        ready = true;
        hasSaved = result.state != null;
        dirty = false;
        busy = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        busy = false;
        loadError = true;
        loadCorrupt = error is FormatException;
      });
    }
  }

  Future<void> persist() async {
    setState(() {
      busy = true;
      dirty = true;
    });
    try {
      await repository.save(slot, game.state);
      if (!mounted) return;
      setState(() {
        busy = false;
        dirty = false;
        hasSaved = true;
        recovered = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        busy = false;
        dirty = true;
      });
    }
  }

  void choose(ActionId action) {
    if (busy || dirty) return;
    final changed = game.decide(action, 'day-${game.state.day}');
    if (changed) {
      setState(() {});
      persist();
    }
  }

  void advance(int count) {
    if (busy || dirty) return;
    var changed = false;
    for (var i = 0; i < count; i++) {
      if (!game.advance()) break;
      changed = true;
    }
    if (changed) {
      // A new list starts at the top, where the event card is. Jumping an
      // existing list does not: inserting the card shifts its offset.
      setState(() {
        if (game.state.activeEvent != null) eventViews++;
      });
      persist();
    }
  }

  void resolveEvent(String choiceId) {
    if (busy || dirty || !game.resolve(choiceId)) return;
    setState(() {});
    persist();
  }

  Future<void> slotsDialog() async {
    final l = AppLocalizations.of(context)!;
    final selected = await showDialog<int>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.slots),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 1; i <= 3; i++)
              ListTile(
                title: Text('${l.slot} $i'),
                trailing: i == slot ? const Icon(Icons.check) : null,
                onTap: () => Navigator.pop(context, i),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l.cancel),
          ),
        ],
      ),
    );
    if (selected != null && (selected != slot || !ready) && mounted) {
      await load(selected);
    }
  }

  Future<void> newCareer() async {
    final l = AppLocalizations.of(context)!;
    final yes = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.startNew),
        content: Text(l.confirmNew),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l.replace),
          ),
        ],
      ),
    );
    if (yes != true || !mounted) return;
    final selected = await selectRoute();
    if (selected == null || !mounted) return;
    final person = await selectCharacter();
    if (person != null && mounted) {
      final state = GameState()
        ..seed = newSeed()
        ..routeId = selected.id
        ..characterId = person.id
        ..characterName = person.name
        ..balance = person.balance
        ..monthlyIncome = person.income
        ..monthlyExpenses = person.expenses;
      setState(() {
        game = GameEngine(state, selected, events);
      });
      await persist();
    }
  }

  Future<CharacterDefinition?> selectCharacter() async {
    final l = AppLocalizations.of(context)!;
    return showDialog<CharacterDefinition>(
      context: context,
      builder: (context) {
        final turkish = Localizations.localeOf(context).languageCode == 'tr';
        return AlertDialog(
          title: Text(l.characterSelect),
          content: SizedBox(
            width: 420,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final person in characters!.characters)
                    ListTile(
                      title: Text(person.name),
                      subtitle: Text(
                        '${person.profession(turkish)} · ${person.home(turkish)}\n${l.incomeLabel}: ${person.income} · ${l.expensesLabel}: ${person.expenses}',
                      ),
                      isThreeLine: true,
                      onTap: () => Navigator.pop(context, person),
                    ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l.cancel),
            ),
          ],
        );
      },
    );
  }

  Future<RouteDefinition?> selectRoute() async {
    final l = AppLocalizations.of(context)!;
    return showDialog<RouteDefinition>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.routeSelect),
        content: SizedBox(
          width: 420,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final route in catalog!.routes)
                  ListTile(
                    leading: RouteFlag(route.id),
                    title: Text(
                      '${route.name(Localizations.localeOf(context).languageCode == 'tr')} · ${route.city(Localizations.localeOf(context).languageCode == 'tr')}',
                    ),
                    subtitle: Text(
                      '${l.fee}: ${route.fee} · ${l.wait}: ${route.waitDays} ${l.days}',
                    ),
                    onTap: () => Navigator.pop(context, route),
                  ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l.cancel),
          ),
        ],
      ),
    );
  }

  Future<void> nextJourney() async {
    final next = await selectRoute();
    if (next != null && mounted && game.beginJourney(next)) {
      setState(() {});
      await persist();
    }
  }

  Future<void> routeDetails() async {
    final l = AppLocalizations.of(context)!;
    final route = game.route;
    final labels = [
      l.density,
      l.complexity,
      l.costPressure,
      l.access,
      l.predictability,
      l.variability,
      l.capacity,
      l.options,
      l.seasonality,
      l.stability,
    ];
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.routeDetails),
        content: SizedBox(
          width: 420,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l.routeInfo),
                const SizedBox(height: 8),
                for (var i = 0; i < RouteDefinition.keys.length; i++)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Row(
                      children: [
                        Expanded(child: Text(labels[i])),
                        Text('${route.metrics[RouteDefinition.keys[i]]}/100'),
                      ],
                    ),
                  ),
                const SizedBox(height: 14),
                Text(l.routeNotice),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l.cancel),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final s = game.state;
    final turkish = Localizations.localeOf(context).languageCode == 'tr';
    String event(HistoryEntry e) => switch (e.key) {
      'prepare' => l.prepareEvent,
      'overtime' => l.overtimeEvent,
      'rest' => l.restEvent,
      'earlyAppointment' => l.appointmentEvent,
      'manager' => '${l.manager} ${e.amount}',
      'income' => '${l.income}: ${e.amount >= 0 ? '+' : ''}${e.amount}',
      'approved' => l.approved,
      'moreDocuments' => l.moreDocuments,
      _ => switch (e.key.split(':')) {
        ['journey', final id] =>
          '${l.journeyEvent}: ${catalog!.find(id).name(turkish)}',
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
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          l.title,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          TextButton(onPressed: widget.onLanguage, child: Text(l.language)),
          IconButton(
            tooltip: l.slots,
            onPressed: busy || dirty || !ready ? null : slotsDialog,
            icon: const Icon(Icons.folder_open),
          ),
          IconButton(
            tooltip: l.startNew,
            onPressed: busy || dirty || !ready ? null : newCareer,
            icon: const Icon(Icons.restart_alt),
          ),
        ],
      ),
      body: !ready
          ? Center(
              child: busy
                  ? const CircularProgressIndicator()
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          loadCorrupt ? l.corruptSave : l.storageError,
                          textAlign: TextAlign.center,
                        ),
                        TextButton(
                          onPressed: () => load(1),
                          child: Text(l.retry),
                        ),
                        TextButton(
                          onPressed: slotsDialog,
                          child: Text(l.slots),
                        ),
                      ],
                    ),
            )
          : SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 950),
                  child: ListView(
                    key: ValueKey(eventViews),
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                    children: [
                      Text(
                        '${l.slot} $slot · ${busy
                            ? l.saving
                            : dirty
                            ? l.storageError
                            : hasSaved
                            ? l.saved
                            : l.emptySlot}',
                        style: const TextStyle(
                          color: Color(0xffa5b1c2),
                          fontSize: 12,
                        ),
                      ),
                      if (dirty)
                        TextButton(
                          onPressed: busy ? null : persist,
                          child: Text(l.retry),
                        ),
                      if (loadError)
                        Text(
                          loadCorrupt ? l.corruptSave : l.storageError,
                          style: const TextStyle(color: Color(0xffe5a24a)),
                        ),
                      if (recovered)
                        Text(
                          l.recovered,
                          style: const TextStyle(color: Color(0xffe5a24a)),
                        ),
                      const SizedBox(height: 12),
                      Text(
                        l.subtitle.toUpperCase(),
                        style: const TextStyle(
                          color: Color(0xff41b9ad),
                          letterSpacing: 2,
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                        ),
                      ),
                      if (s.activeEvent != null) ...[
                        const SizedBox(height: 12),
                        EventCard(
                          event: events.find(s.activeEvent!),
                          canChoose: (id) =>
                              !busy && !dirty && game.canChoose(id),
                          onChoose: resolveEvent,
                        ),
                      ],
                      const SizedBox(height: 8),
                      Text(
                        l.intro,
                        style: const TextStyle(
                          fontSize: 20,
                          height: 1.3,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: Image.asset(
                          'assets/art/travel_desk.png',
                          height: 150,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          excludeFromSemantics: true,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xff254b55),
                              Color(0xff182638),
                              Color(0xff473d36),
                            ],
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l.destination,
                              style: const TextStyle(
                                color: Color(0xffa9dcd5),
                                letterSpacing: 2,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                RouteFlag(game.route.id),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    '${game.route.name(Localizations.localeOf(context).languageCode == 'tr')} · ${game.route.city(Localizations.localeOf(context).languageCode == 'tr')}',
                                    style: const TextStyle(
                                      fontSize: 30,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              l.goal,
                              style: const TextStyle(color: Color(0xffcbd5dd)),
                            ),
                            TextButton(
                              onPressed: routeDetails,
                              child: Text(l.routeDetails),
                            ),
                            const SizedBox(height: 12),
                            LinearProgressIndicator(
                              value: s.documents / 100,
                              backgroundColor: const Color(0xff273c4a),
                              color: const Color(0xff41b9ad),
                              minHeight: 7,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            const SizedBox(height: 8),
                            Text('${l.documents} · ${s.documents}%'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        '${s.characterName} · ${characters!.find(s.characterId).profession(Localizations.localeOf(context).languageCode == 'tr')}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          metric(l.day, '${s.day}'),
                          metric(l.balance, '${s.balance}'),
                          metric(l.energy, '${s.energy}'),
                          metric(l.stress, '${s.stress}'),
                          metric(l.relationship, '${s.relationship}'),
                          metric(l.leave, '${s.leave}'),
                          metric(l.incomeLabel, '${s.monthlyIncome}'),
                          metric(l.expensesLabel, '${s.monthlyExpenses}'),
                        ],
                      ),
                      if (s.appointmentDay != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 16),
                          child: Text(
                            '${l.appointmentOn} ${s.appointmentDay}',
                            style: const TextStyle(
                              color: Color(0xffd6ac62),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      if (s.applied)
                        Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: FilledButton.icon(
                            onPressed: busy || dirty ? null : nextJourney,
                            icon: const Icon(Icons.explore_outlined),
                            label: Text(l.nextJourney),
                          ),
                        ),
                      if (s.appointmentDay == s.day && !s.applied) ...[
                        const SizedBox(height: 12),
                        Text(l.ready),
                        FilledButton(
                          onPressed: busy || dirty
                              ? null
                              : () {
                                  if (game.submit() != null) {
                                    setState(() {});
                                    persist();
                                  }
                                },
                          child: Text(l.submit),
                        ),
                      ],
                      const SizedBox(height: 26),
                      Text(
                        l.actions,
                        style: const TextStyle(
                          letterSpacing: 2,
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                          color: Color(0xffa5b1c2),
                        ),
                      ),
                      const SizedBox(height: 8),
                      action(
                        l.prepare,
                        l.prepareDetail,
                        Icons.folder_copy_outlined,
                        ActionId.prepare,
                      ),
                      action(
                        l.overtime,
                        l.overtimeDetail,
                        Icons.work_outline,
                        ActionId.overtime,
                      ),
                      action(
                        l.rest,
                        l.restDetail,
                        Icons.coffee_outlined,
                        ActionId.rest,
                      ),
                      action(
                        l.appointment,
                        l.appointmentDynamic(
                          game.route.fee,
                          game.route.waitDays,
                        ),
                        Icons.event_available_outlined,
                        ActionId.earlyAppointment,
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 10,
                        runSpacing: 8,
                        children: [
                          FilledButton.icon(
                            onPressed: busy || dirty || s.activeEvent != null
                                ? null
                                : () => advance(1),
                            icon: const Icon(Icons.arrow_forward),
                            label: Text(l.advance),
                          ),
                          OutlinedButton(
                            onPressed: busy || dirty || s.activeEvent != null
                                ? null
                                : () => advance(7),
                            child: Text(l.week),
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),
                      Text(
                        l.history,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (s.history.isEmpty)
                        Text(
                          l.none,
                          style: const TextStyle(color: Color(0xffa5b1c2)),
                        )
                      else
                        for (final e in s.history.reversed.take(8))
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 5),
                            child: Text('${l.day} ${e.day}  ·  ${event(e)}'),
                          ),
                      const SizedBox(height: 28),
                      Text(
                        l.fiction,
                        style: const TextStyle(
                          color: Color(0xffa5b1c2),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Widget metric(String label, String value) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    decoration: BoxDecoration(
      color: const Color(0xff182638),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: Color(0xffa5b1c2)),
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
        ),
      ],
    ),
  );
  Widget action(String title, String detail, IconData icon, ActionId id) =>
      Card(
        color: const Color(0xff182638),
        child: ListTile(
          leading: Icon(icon, color: const Color(0xff41b9ad)),
          title: Text(title),
          subtitle: Text(detail),
          trailing: const Icon(Icons.chevron_right),
          enabled: !busy && !dirty && game.canDo(id),
          onTap: !busy && !dirty && game.canDo(id) ? () => choose(id) : null,
        ),
      );
}
