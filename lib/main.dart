import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'audio/music.dart';
import 'audio/sound.dart';
import 'ads.dart';
import 'network.dart';
import 'purchases.dart';
import 'ui/online_gate.dart';
import 'admob_ads.dart';
import 'engine/waits.dart';
import 'reminders.dart';
import 'ui/waiting_card.dart';
import 'ui/splash.dart';
import 'ui/about.dart';
import 'ui/country_screen.dart';
import 'ui/chance.dart';

import 'l10n/app_localizations.dart';
import 'engine/game.dart';
import 'engine/characters.dart';
import 'engine/events.dart';
import 'engine/routes.dart';
import 'storage/key_value_store.dart';
import 'storage/platform_store.dart';
import 'storage/save_repository.dart';
import 'ui/event_card.dart';
import 'ui/calendar_tab.dart';
import 'ui/creator.dart';
import 'ui/files_tab.dart';
import 'ui/interview_card.dart';
import 'ui/character_cards.dart';
import 'ui/tutorial.dart';
import 'ui/doodle_icon.dart';
import 'ui/game/world_map.dart';
import 'ui/people_tab.dart';
import 'engine/people.dart';
import 'ui/trip_card.dart';
import 'engine/trip.dart';
import 'ui/life_tab.dart';
import 'ui/logo.dart';
import 'ui/overview_tab.dart';
import 'ui/paths.dart';
import 'ui/route_flag.dart';
import 'ui/theme.dart';
import 'ui/verdict.dart';
import 'ui/view_context.dart';
import 'ui/money.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    VisaQuest(
      intro: true,
      ads: platformAds(),
      purchases: const SystemPurchases(),
    ),
  );
}

class VisaQuest extends StatefulWidget {
  const VisaQuest({
    super.key,
    this.store,
    this.catalog,
    this.characters,
    this.events,
    this.sound,
    this.music,
    this.intro = false,
    this.waits = Waits.standard,
    this.clock = DateTime.now,
    this.ads = const NoAds(),
    this.reminders = const SystemReminders(),
    this.network = const SystemNetwork(),
    this.purchases = const NoPurchases(),
  });
  final Network network;
  final Purchases purchases;
  final Waits waits;
  final DateTime Function() clock;
  final Ads ads;
  final Reminders reminders;
  final SoundPlayer? sound;
  final MusicPlayer? music;

  /// Whether to open on the title page.
  final bool intro;
  final EventCatalog? events;
  final KeyValueStore? store;
  final RouteCatalog? catalog;
  final CharacterCatalog? characters;
  @override
  State<VisaQuest> createState() => _VisaQuestState();
}

class _VisaQuestState extends State<VisaQuest> {
  Locale locale = const Locale('tr');
  late bool intro = widget.intro;

  /// Null until the store answers, or where nothing is sold.
  PremiumOffer? premium;

  @override
  void initState() {
    super.initState();
    askStore();
  }

  Future<void> askStore() async {
    final offer = await widget.purchases.offer();
    if (mounted && offer != null) setState(() => premium = offer);
  }

  Future<PremiumOffer?> buy() async {
    if (await widget.purchases.buy()) await askStore();
    return premium;
  }

  Future<PremiumOffer?> restore() async {
    if (await widget.purchases.restore()) await askStore();
    return premium;
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    locale: locale,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    theme: printTheme(),
    builder: (context, child) => OnlineGate(
      network: widget.network,
      // Only the adverts need a connection.
      required: !(premium?.owned ?? false),
      child: Stack(
        children: [
          child!,
          if (intro)
            Positioned.fill(
              child: Splash(
                key: const Key('intro'),
                onDone: () => setState(() => intro = false),
              ),
            ),
        ],
      ),
    ),
    home: Dashboard(
      music: widget.music,
      store: widget.store,
      catalog: widget.catalog,
      characters: widget.characters,
      events: widget.events,
      sound: widget.sound,
      waits: widget.waits,
      clock: widget.clock,
      ads: widget.ads,
      reminders: widget.reminders,
      premium: premium,
      onBuy: buy,
      onRestore: restore,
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
    this.sound,
    this.music,
    this.waits = Waits.standard,
    this.clock = DateTime.now,
    this.ads = const NoAds(),
    this.reminders = const SystemReminders(),
    this.premium,
    this.onBuy,
    this.onRestore,
  });
  final PremiumOffer? premium;
  final Future<PremiumOffer?> Function()? onBuy, onRestore;
  final Waits waits;
  final DateTime Function() clock;
  final Ads ads;
  final Reminders reminders;
  final SoundPlayer? sound;
  final MusicPlayer? music;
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
  int tab = 0;

  bool get premium => widget.premium?.owned ?? false;
  Ads get ads => premium ? const PremiumAds() : widget.ads;

  /// Null when no tutorial is running.
  TutorialStep? coach;
  bool sawFiles = false;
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
    loadSettings();
  }

  static const settingsKey = 'visa_quest.settings';
  late final SoundPlayer player = widget.sound ?? createPlatformSound();
  late final KeyValueStore settings = widget.store ?? createPlatformStore();
  bool soundOn = true;

  static const musicKey = 'visa_quest.music';
  late final MusicPlayer music = widget.music ?? createPlatformMusic();
  bool musicOn = true;

  Future<void> loadSettings() async {
    try {
      final off = await settings.read(settingsKey) == 'sound:off';
      if (mounted) setState(() => soundOn = !off);
    } catch (_) {
      // Without stored settings the defaults apply.
    }
    try {
      final quiet = await settings.read(musicKey) == 'off';
      if (!mounted) return;
      setState(() => musicOn = !quiet);
    } catch (_) {
      // As above.
    }
    if (mounted && musicOn) music.start();
  }

  void setMusic(bool on) {
    setState(() => musicOn = on);
    on ? music.start() : music.stop();
    settings.write(musicKey, on ? 'on' : 'off').catchError((Object _) {});
  }

  @override
  void dispose() {
    music.stop();
    super.dispose();
  }

  void setSound(bool on) {
    setState(() => soundOn = on);
    settings
        .write(settingsKey, on ? 'sound:on' : 'sound:off')
        .catchError((Object _) {});
  }

  void cue(Cue kind) {
    // A browser only lets music begin once the player has done something.
    if (musicOn) music.start();
    if (soundOn) player.play(kind);
  }

  void openHelp() => Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => AboutScreen(
        soundOn: soundOn,
        onSound: setSound,
        musicOn: musicOn,
        onMusic: setMusic,
        onTutorial: replayTutorial,
        premium: widget.premium,
        onBuy: widget.onBuy,
        onRestore: widget.onRestore,
        ads: ads,
      ),
    ),
  );

  static const tutorialKey = 'visa_quest.tutorial';

  /// Offered to a career that has hardly begun, until finished or skipped.
  Future<bool> tutorialWanted(GameState state) async {
    if (state.day > 3 || state.history.any((e) => e.key == 'approved')) {
      return false;
    }
    try {
      return await settings.read(tutorialKey) != 'done';
    } catch (_) {
      return false;
    }
  }

  void endTutorial() {
    setState(() => coach = null);
    settings.write(tutorialKey, 'done').catchError((Object _) {});
  }

  void replayTutorial() {
    setState(() {
      tab = 0;
      sawFiles = false;
      coach = TutorialStep.welcome;
    });
    settings.write(tutorialKey, 'again').catchError((Object _) {});
  }

  void nextTutorial() {
    // The step on screen, which may be ahead of the stored one.
    final step = coachStep!;
    if (step == TutorialStep.book) return endTutorial();
    setState(() => coach = TutorialStep.values[step.index + 1]);
  }

  /// The step to show now, if any. Cards that stop time come first.
  TutorialStep? get coachStep {
    final s = game.state;
    if (coach == null || s.activeEvent != null || s.interview != null) {
      return null;
    }
    return pendingStep(coach!, s, sawFiles: sawFiles);
  }

  void openTab(int i) => setState(() {
    tab = i;
    if (i == 1) sawFiles = true;
  });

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
      if (result.state == null) {
        state.balance = state.difficulty.startingBalance(state.balance);
        state.leave = state.difficulty.startingLeave;
      }
      final route = routes.find(state.routeId);
      people.find(state.characterId);
      if (state.activeEvent != null) world.find(state.activeEvent!);
      for (final effect in state.pending) {
        if (effect.eventId != null) world.find(effect.eventId!);
      }
      final teach = await tutorialWanted(state);
      if (!mounted) return;
      setState(() {
        coach = teach ? TutorialStep.welcome : null;
        sawFiles = false;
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
      cue(Cue.tap);
      setState(() {});
      persist();
    }
  }

  void advance(int count) {
    if (busy || dirty) return;
    var changed = false;
    final appeal = pendingAppeal();
    for (var i = 0; i < count; i++) {
      if (!game.advance()) break;
      changed = true;
    }
    if (changed) afterAdvance();
    openAppealAnswer(appeal);
  }

  void skip() {
    if (busy || dirty) return;
    final appeal = pendingAppeal();
    if (!game.advanceToNext()) return;
    afterAdvance();
    openAppealAnswer(appeal);
  }

  /// What an appeal will be judged on, read before time moves.
  (int, int, List<Weakness>)? pendingAppeal() => game.state.appealDay == null
      ? null
      : (
          game.state.appealScore,
          game.chanceFor(score: game.state.appealScore),
          game.weaknesses(penalty: 0),
        );

  void openAppealAnswer((int, int, List<Weakness>)? appeal) {
    if (appeal == null || game.state.appealDay != null) return;
    final (file, chance, weak) = appeal;
    showResult(
      game.state.applied ? 'approved' : 'rejected',
      file,
      0,
      chance,
      weak,
      appealed: true,
    );
  }

  void afterAdvance() {
    // A new list starts at the top, where the event card is. Jumping an
    // existing list does not: inserting the card shifts its offset.
    setState(() {
      if (game.state.activeEvent != null) {
        eventViews++;
        tab = 0;
      }
    });
    persist();
  }

  void prepare(String paperId) {
    if (busy || dirty) return;
    if (!game.prepare(paperId, 'day-${game.state.day}')) return;
    cue(Cue.tap);
    setState(() {});
    persist();
  }

  void chooseVisa(VisaType type) {
    if (busy || dirty || !game.chooseVisa(type)) return;
    cue(Cue.tap);
    setState(() {});
    persist();
  }

  String get reminderId => 'review$slot';

  void appeal() {
    if (busy ||
        dirty ||
        !game.appeal(wait: widget.waits.appeal, now: widget.clock())) {
      return;
    }
    cue(Cue.tap);
    setState(() {});
    persist();
  }

  Future<void> boostWait() async {
    if (busy || dirty || game.state.review == null) return;
    final running = game;
    if (!await ads.show()) return;
    if (!mounted || running != game || !game.boost(widget.clock())) return;
    final review = game.state.review!;
    if (review.remind) await remind(review.remaining(widget.clock()));
    setState(() {});
    persist();
  }

  Future<bool> remind(Duration after) {
    final l = AppLocalizations.of(context)!;
    return widget.reminders.schedule(
      reminderId,
      l.reminderTitle,
      l.reminderBody,
      after,
    );
  }

  Future<void> askReminder() async {
    final review = game.state.review;
    if (busy || dirty || review == null) return;
    final refused = AppLocalizations.of(context)!.reminderRefused;
    final messenger = ScaffoldMessenger.of(context);
    final set = await remind(review.remaining(widget.clock()));
    if (!mounted) return;
    if (!set) {
      messenger.showSnackBar(SnackBar(content: Text(refused)));
      return;
    }
    setState(() => review.remind = true);
    persist();
  }

  Future<void> openReview() async {
    if (busy || dirty) return;
    final review = game.collect(widget.clock());
    if (review == null) return;
    widget.reminders.cancel(reminderId);
    setState(() {});
    persist();
    await showResult(
      review.appeal && review.result != 'approved' ? 'rejected' : review.result,
      review.file,
      review.lost,
      review.chance,
      [for (final w in review.weaknesses) Weakness.values.byName(w)],
      appealed: review.appeal,
    );
  }

  void startInterview() {
    if (busy || dirty || !game.startInterview()) return;
    // Start the list at the top, where the counter is.
    setState(() => eventViews++);
    persist();
  }

  Future<void> answerInterview(String answerId) async {
    if (busy || dirty) return;
    final file = game.readiness;
    final penalty = game.interviewPenalty;
    final chosen = game.question!.answer(answerId)!;
    final lost = penalty + game.penaltyFor(chosen);
    // What the decision will be drawn from, read before it changes anything.
    final chance = game.chanceFor(score: file - lost);
    final weak = game.weaknesses(penalty: lost);
    final result = game.answer(
      answerId,
      wait: widget.waits.decision,
      now: widget.clock(),
    );
    setState(() {
      // The waiting card takes the counter's place at the top.
      if (game.state.review != null) eventViews++;
    });
    persist();
    if (result == null || game.state.review != null) return cue(Cue.tap);
    await showResult(result, file, lost, chance, weak);
  }

  Future<void> showResult(
    String result,
    int file,
    int lost,
    int chance,
    List<Weakness> weak, {
    bool appealed = false,
  }) async {
    final l = AppLocalizations.of(context)!;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      useSafeArea: false,
      builder: (context) => VerdictScreen(
        result: result,
        name: careerName(game.state),
        chance: chance,
        weaknesses: weak,
        condition: game.route.condition == null
            ? ''
            : conditionText(l, game.route.condition!),
        breakdown: appealed
            ? ''
            : '${l.resultBreakdown(file, lost)}\n${l.thresholds(game.rules.approvedAt, game.rules.retryAt)}',
        onOpen: () => cue(result == 'approved' ? Cue.good : Cue.bad),
      ),
    );
  }

  void resolveEvent(String choiceId) {
    if (busy || dirty || !game.resolve(choiceId)) return;
    cue(Cue.tap);
    setState(() {});
    persist();
  }

  String careerName(GameState state) => state.characterName.isNotEmpty
      ? state.characterName
      : characters?.find(state.characterId).name ?? '';

  Future<void> slotsDialog() async {
    final l = AppLocalizations.of(context)!;
    final turkish = Localizations.localeOf(context).languageCode == 'tr';
    final careers = <int, GameState?>{};
    for (var i = 1; i <= 3; i++) {
      try {
        careers[i] = i == slot && ready
            ? game.state
            : (await repository.load(i)).state;
      } catch (_) {
        careers[i] = null;
      }
    }
    if (!mounted) return;
    final selected = await showDialog<int>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.slots),
        content: SizedBox(
          width: 420,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final MapEntry(key: i, value: state) in careers.entries)
                  Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: card(i == slot ? butter : panel),
                    child: Material(
                      type: MaterialType.transparency,
                      child: ListTile(
                        leading: state == null
                            ? const Icon(Icons.add, color: muted)
                            : RouteFlag(state.routeId),
                        title: Text(
                          state == null ? l.emptySlot : careerName(state),
                        ),
                        subtitle: state == null || catalog == null
                            ? null
                            : Text(() {
                                final route = catalog!.find(state.routeId);
                                return l.careerLine(
                                  '${route.name(turkish)} · ${route.city(turkish)}',
                                  state.day,
                                );
                              }()),
                        trailing: i == slot ? const Icon(Icons.check) : null,
                        onTap: () => Navigator.pop(context, i),
                      ),
                    ),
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
    final selected = await selectRoute(newCareer: true);
    if (selected == null || !mounted) return;
    final person = await selectCharacter(selected);
    if (person == null || !mounted) return;
    final defaults = GameState();
    final custom = await Navigator.of(context).push<CreatorResult>(
      MaterialPageRoute(
        builder: (_) => CharacterCreator(
          name: person.name,
          look: {...defaults.look, ...person.look},
          traits: defaults.traits,
        ),
      ),
    );
    if (custom != null && mounted) {
      final state = GameState()
        ..seed = newSeed()
        ..routeId = selected.id
        ..characterId = person.id
        ..characterName = custom.name
        ..difficulty = custom.difficulty
        ..balance = custom.difficulty.startingBalance(person.balance)
        ..leave = custom.difficulty.startingLeave
        ..monthlyIncome = person.income
        ..monthlyExpenses = person.expenses
        ..employment = person.employment
        ..startJob(person.years * 12);
      state.look.addAll(custom.look);
      state.traits.addAll(custom.traits);
      setState(() {
        tab = 0;
        eventViews++;
        game = GameEngine(state, selected, events);
      });
      await persist();
    }
  }

  Future<CharacterDefinition?> selectCharacter(RouteDefinition route) =>
      showDialog<CharacterDefinition>(
        context: context,
        builder: (context) => CharacterPicker(
          characters!.characters,
          turkish: Localizations.localeOf(context).languageCode == 'tr',
          route: route,
        ),
      );

  /// For a new career no one is chosen yet, so each route shows what it looks
  /// for instead of a percentage.
  Future<RouteDefinition?> selectRoute({bool newCareer = false}) async {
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
                WorldMap(
                  routes: [for (final r in catalog!.routes) r.id],
                  visited: game.cities,
                  label: (id) => catalog!
                      .find(id)
                      .city(
                        Localizations.localeOf(context).languageCode == 'tr',
                      ),
                  onPick: (id) => Navigator.pop(context, catalog!.find(id)),
                ),
                const SizedBox(height: 8),
                for (final route in catalog!.routes)
                  Card(
                    color: panel,
                    child: ListTile(
                      title: Row(
                        children: [
                          RouteFlag(route.id),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              '${route.name(Localizations.localeOf(context).languageCode == 'tr')} · ${route.city(Localizations.localeOf(context).languageCode == 'tr')}',
                            ),
                          ),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (game.cities.contains(route.id)) Text(l.visited),
                          IconButton(
                            tooltip: l.routeDetails,
                            onPressed: () => routeDetails(route),
                            icon: const DoodleIcon(Doodle.help, fill: panel),
                          ),
                        ],
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${l.fee}: ${euro(l, route.fee)} · ${l.wait}: ${route.waitDays} ${l.days}',
                          ),
                          if (newCareer && route.condition != null)
                            Text(conditionText(l, route.condition!))
                          else if (!newCareer)
                            () {
                              final percent = game
                                  .toward(route)
                                  .chanceFor(score: 100);
                              return Text(
                                l.withFullFile(percent),
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: chanceColor(percent),
                                ),
                              );
                            }(),
                        ],
                      ),
                      onTap: () => Navigator.pop(context, route),
                    ),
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

  void bookTrip(TripPlan plan) {
    if (busy || dirty || !game.bookTrip(plan)) return;
    cue(Cue.tap);
    setState(() {});
    persist();
  }

  void takeMoment(String choiceId) {
    if (busy || dirty || !game.take(choiceId)) return;
    final home = game.state.trip == null;
    cue(home ? Cue.good : Cue.tap);
    setState(() => eventViews++);
    persist();
    if (home) {
      final l = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l.tripDone)));
    }
  }

  void reply(Person person, String replyId) {
    if (busy || dirty || !game.talk(person, replyId)) return;
    cue(Cue.tap);
    setState(() {});
    persist();
  }

  Future<void> nextJourney() async {
    final next = await selectRoute();
    if (next != null && mounted && game.beginJourney(next)) {
      setState(() {});
      await persist();
    }
  }

  void routeDetails([RouteDefinition? route]) => Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => CountryScreen(game: game, route: route ?? game.route),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final turkish = Localizations.localeOf(context).languageCode == 'tr';
    final wide = MediaQuery.sizeOf(context).width >= 700;
    final tabs = [
      (const DoodleIcon(Doodle.house, fill: coral), l.tabOverview),
      (const DoodleIcon(Doodle.folder, fill: sky), l.tabFiles),
      (const DoodleIcon(Doodle.calendar, fill: lime), l.tabCalendar),
      (const DoodleIcon(Doodle.person, fill: lilac), l.tabLife),
      (const DoodleIcon(Doodle.chat, fill: mint), l.tabPeople),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: paper,
        titleSpacing: 12,
        title: const BrandLogo(),
        actions: [
          TextButton(onPressed: widget.onLanguage, child: Text(l.language)),
          IconButton(
            tooltip: l.slots,
            onPressed: busy || dirty || !ready ? null : slotsDialog,
            icon: const DoodleIcon(Doodle.folder, fill: butter),
          ),
          IconButton(
            tooltip: l.startNew,
            onPressed: busy || dirty || !ready ? null : newCareer,
            icon: const DoodleIcon(Doodle.again),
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
              child: Row(
                children: [
                  if (wide)
                    NavigationRail(
                      selectedIndex: tab,
                      labelType: NavigationRailLabelType.all,
                      onDestinationSelected: openTab,
                      destinations: [
                        for (final (icon, label) in tabs)
                          NavigationRailDestination(
                            icon: icon,
                            label: Text(label),
                          ),
                      ],
                    ),
                  Expanded(
                    child: Column(
                      children: [
                        saveStatus(l),
                        // Only where there is little to press by mistake.
                        if (tab >= 2)
                          if (ads.banner() case final banner?)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: SizedBox(height: 50, child: banner),
                            ),
                        Expanded(child: page(viewContext(l, turkish))),
                        if (coachStep case final step?)
                          CoachCard(
                            step,
                            onNext: nextTutorial,
                            onSkip: endTutorial,
                          ),
                        timeBar(l),
                      ],
                    ),
                  ),
                ],
              ),
            ),
      bottomNavigationBar: ready && !wide
          ? NavigationBar(
              height: 64,
              selectedIndex: tab,
              onDestinationSelected: openTab,
              destinations: [
                for (final (icon, label) in tabs)
                  NavigationDestination(icon: icon, label: label),
              ],
            )
          : null,
    );
  }

  ViewContext viewContext(AppLocalizations l, bool turkish) => ViewContext(
    l: l,
    turkish: turkish,
    game: game,
    events: events,
    routes: catalog!,
    characters: characters!,
    locked: busy || dirty,
    decide: choose,
    prepare: prepare,
    chooseVisa: chooseVisa,
    help: openHelp,
  );

  Widget saveStatus(AppLocalizations l) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Column(
      children: [
        Text(
          '${careerName(game.state)} · ${busy
              ? l.saving
              : dirty
              ? l.storageError
              : hasSaved
              ? l.saved
              : l.emptySlot}',
          style: const TextStyle(color: muted, fontSize: 12),
        ),
        if (dirty)
          TextButton(onPressed: busy ? null : persist, child: Text(l.retry)),
        if (loadError)
          Text(
            loadCorrupt ? l.corruptSave : l.storageError,
            style: const TextStyle(color: warn),
          ),
        if (recovered) Text(l.recovered, style: const TextStyle(color: warn)),
      ],
    ),
  );

  Widget page(ViewContext v) {
    final s = game.state;
    return switch (tab) {
      1 => FilesTab(v),
      2 => CalendarTab(v),
      3 => LifeTab(v),
      4 => PeopleTab(v, onReply: reply),
      _ => TabList(
        key: ValueKey(eventViews),
        children: [
          if (s.activeEvent != null) ...[
            EventCard(
              event: events.find(s.activeEvent!),
              canChoose: (id) => !v.locked && game.canChoose(id),
              onChoose: resolveEvent,
            ),
            const SizedBox(height: 12),
          ],
          if (s.interview != null) ...[
            InterviewCard(v, onAnswer: answerInterview),
            const SizedBox(height: 12),
          ] else if (s.appointmentDay == s.day && !s.applied) ...[
            Text(v.l.ready),
            FilledButton(
              onPressed: v.locked ? null : startInterview,
              child: Text(v.l.submit),
            ),
            const SizedBox(height: 12),
          ],
          if (s.review != null) ...[
            WaitingCard(
              s.review!,
              clock: widget.clock,
              ads: ads,
              onPremium: !premium && widget.premium?.price != null
                  ? openHelp
                  : null,
              onBoost: v.locked ? null : boostWait,
              onRemind: v.locked ? null : askReminder,
              onOpen: v.locked ? null : openReview,
            ),
            const SizedBox(height: 12),
          ],
          if (game.refused) ...[
            CrossroadsCard(
              game,
              onAppeal: v.locked ? null : appeal,
              onRetry: v.locked ? null : () => openTab(1),
              onCountry: v.locked ? null : nextJourney,
            ),
            const SizedBox(height: 12),
          ],
          if (s.appealDay != null) ...[
            Text(v.l.appealPending(s.appealDay!)),
            const SizedBox(height: 12),
          ],
          if (game.careerOver) ...[
            Card(
              color: panel,
              child: ListTile(
                leading: const DoodleIcon(
                  Doodle.trophy,
                  size: 32,
                  fill: butter,
                ),
                title: Text(
                  game.careerWon
                      ? v.l.careerWon
                      : v.l.careerEnded(game.cities.length),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
          if (game.travelling) ...[
            TripCard(v, onTake: takeMoment),
            const SizedBox(height: 12),
          ] else if (s.trip != null) ...[
            Text(v.l.tripBooked(s.trip!.departDay)),
            const SizedBox(height: 12),
          ],
          if (game.canPlanTrip) ...[
            TripPlanner(v, onBook: bookTrip),
            const SizedBox(height: 12),
          ],
          if (s.applied && s.trip == null) ...[
            FilledButton.icon(
              onPressed: v.locked ? null : nextJourney,
              icon: const DoodleIcon(Doodle.plane, color: paper),
              label: Text(v.l.nextJourney),
            ),
            const SizedBox(height: 12),
          ],
          ...OverviewContent.build(v, routeInfo: routeDetails),
        ],
      ),
    };
  }

  /// Time controls stay on screen in every tab.
  Widget timeBar(AppLocalizations l) {
    final blocked =
        busy ||
        dirty ||
        game.state.activeEvent != null ||
        game.travelling ||
        (game.state.appointmentDay == game.state.day && !game.state.applied);
    Widget button(Widget child) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: child,
    );
    const tight = ButtonStyle(
      padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 10)),
    );
    return Container(
      color: panelDark,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          button(
            OutlinedButton(
              style: tight,
              onPressed: blocked ? null : () => advance(1),
              child: Text(l.dayShort),
            ),
          ),
          button(
            OutlinedButton(
              style: tight,
              onPressed: blocked ? null : () => advance(7),
              child: Text(l.weekShort),
            ),
          ),
          Flexible(
            child: button(
              FilledButton(
                style: tight,
                onPressed: blocked ? null : skip,
                child: Text(l.skip, overflow: TextOverflow.ellipsis),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
