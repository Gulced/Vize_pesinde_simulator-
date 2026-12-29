import 'package:flutter/material.dart';

import '../engine/characters.dart';
import '../engine/events.dart';
import '../engine/game.dart';
import '../engine/routes.dart';
import '../l10n/app_localizations.dart';
import 'history_text.dart';
import 'portrait.dart';

/// What every tab needs to draw and to act on the running career.
class ViewContext {
  const ViewContext({
    required this.l,
    required this.turkish,
    required this.game,
    required this.events,
    required this.routes,
    required this.characters,
    required this.locked,
    required this.decide,
    required this.prepare,
    required this.chooseVisa,
    required this.help,
  });
  final AppLocalizations l;
  final bool turkish, locked;
  final GameEngine game;
  final EventCatalog events;
  final RouteCatalog routes;
  final CharacterCatalog characters;
  final void Function(ActionId action) decide;
  final void Function(String paperId) prepare;
  final ValueChanged<VisaType> chooseVisa;
  final VoidCallback help;

  String history(HistoryEntry e) =>
      historyText(l, e, events: events, routes: routes, turkish: turkish);

  Mood get mood {
    final s = game.state;
    if (s.energy < 25) return Mood.tired;
    if (s.stress > 55) return Mood.worried;
    if (s.activeEvent != null) return Mood.surprised;
    final recent = s.history.reversed.take(4);
    return recent.any((e) => e.key == 'approved' || e.key == 'raise')
        ? Mood.happy
        : Mood.calm;
  }
}

/// A centred, scrollable column shared by all tabs.
class TabList extends StatelessWidget {
  const TabList({super.key, required this.children});
  final List<Widget> children;
  @override
  Widget build(BuildContext context) => Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 950),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: children,
      ),
    ),
  );
}
