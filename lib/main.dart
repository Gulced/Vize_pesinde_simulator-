import 'package:flutter/material.dart';

import 'l10n/app_localizations.dart';
import 'engine/game.dart';

void main() => runApp(const VisaQuest());

class VisaQuest extends StatefulWidget {
  const VisaQuest({super.key});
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
      onLanguage: () => setState(
        () => locale = Locale(locale.languageCode == 'tr' ? 'en' : 'tr'),
      ),
    ),
  );
}

class Dashboard extends StatefulWidget {
  const Dashboard({super.key, required this.onLanguage});
  final VoidCallback onLanguage;
  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  GameEngine game = GameEngine();
  int serial = 0;
  void choose(ActionId action) => setState(() {
    game.decide(action, '${game.state.day}-${serial++}');
  });
  void advance(int count) => setState(() {
    for (var i = 0; i < count; i++) {
      if (!game.advance()) break;
    }
  });
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final s = game.state;
    String event(HistoryEntry e) => switch (e.key) {
      'prepare' => l.prepareEvent,
      'overtime' => l.overtimeEvent,
      'rest' => l.restEvent,
      'earlyAppointment' => l.appointmentEvent,
      'manager' => '${l.manager} ${e.amount}',
      'income' => '${l.income}: +${e.amount}',
      'approved' => l.approved,
      'moreDocuments' => l.moreDocuments,
      _ => e.key,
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
            tooltip: l.newGame,
            onPressed: () => setState(() {
              game = GameEngine();
              serial = 0;
            }),
            icon: const Icon(Icons.restart_alt),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 950),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
              children: [
                Text(
                  l.subtitle.toUpperCase(),
                  style: const TextStyle(
                    color: Color(0xff41b9ad),
                    letterSpacing: 2,
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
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
                      Text(
                        l.destinationName,
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        l.goal,
                        style: const TextStyle(color: Color(0xffcbd5dd)),
                      ),
                      const SizedBox(height: 20),
                      LinearProgressIndicator(
                        value: s.documents / 100,
                        minHeight: 7,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      const SizedBox(height: 8),
                      Text('${l.documents} · ${s.documents}%'),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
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
                if (s.appointmentDay == s.day && !s.applied) ...[
                  const SizedBox(height: 12),
                  Text(l.ready),
                  FilledButton(
                    onPressed: () => setState(() {
                      game.submit();
                    }),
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
                  l.appointmentDetail,
                  Icons.event_available_outlined,
                  ActionId.earlyAppointment,
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    FilledButton.icon(
                      onPressed: () => advance(1),
                      icon: const Icon(Icons.arrow_forward),
                      label: Text(l.advance),
                    ),
                    OutlinedButton(
                      onPressed: () => advance(7),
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
                  Text(l.none, style: const TextStyle(color: Color(0xffa5b1c2)))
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
          enabled: game.canDo(id),
          onTap: game.canDo(id) ? () => choose(id) : null,
        ),
      );
}
