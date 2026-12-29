import 'package:flutter/material.dart';

import 'theme.dart';

enum Doodle {
  sun,
  coin,
  bolt,
  heart,
  parasol,
  folder,
  calendar,
  briefcase,
  target,
  cup,
  house,
  people,
  person,
  chat,
  bulb,
  news,
  paper,
  tick,
  alert,
  plane,
  hourglass,
  trophy,
  again,
  help,
}

/// One icon per idea, tinted to sit on a dark surface.
class DoodleIcon extends StatelessWidget {
  const DoodleIcon(
    this.kind, {
    super.key,
    this.size = 24,
    this.fill,
    this.color = ink,
  });
  final Doodle kind;
  final double size;

  /// The surface family the icon belongs to; lightened into its tint.
  final Color? fill;
  final Color color;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Icon(
      switch (kind) {
        Doodle.sun => Icons.wb_sunny,
        Doodle.coin => Icons.account_balance_wallet,
        Doodle.bolt => Icons.bolt,
        Doodle.heart => Icons.monitor_heart,
        Doodle.parasol => Icons.beach_access,
        Doodle.folder => Icons.folder_open,
        Doodle.calendar => Icons.event,
        Doodle.briefcase => Icons.work,
        Doodle.target => Icons.track_changes,
        Doodle.cup => Icons.local_cafe,
        Doodle.house => Icons.home,
        Doodle.people => Icons.groups,
        Doodle.person => Icons.person,
        Doodle.chat => Icons.forum,
        Doodle.bulb => Icons.lightbulb,
        Doodle.news => Icons.newspaper,
        Doodle.paper => Icons.description,
        Doodle.tick => Icons.check_circle,
        Doodle.alert => Icons.warning_amber,
        Doodle.plane => Icons.flight_takeoff,
        Doodle.hourglass => Icons.hourglass_bottom,
        Doodle.trophy => Icons.emoji_events,
        Doodle.again => Icons.refresh,
        Doodle.help => Icons.help_outline,
      },
      size: size,
      color: color != ink || fill == null || fill == panel
          ? color
          : Color.lerp(fill, Colors.white, .6),
    ),
  );
}
