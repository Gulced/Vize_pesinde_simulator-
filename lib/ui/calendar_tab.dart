import 'package:flutter/material.dart';

import 'theme.dart';
import 'view_context.dart';

typedef _Entry = ({int day, IconData icon, Color color, String text});

/// Everything already scheduled: nothing here is a surprise.
class CalendarTab extends StatelessWidget {
  const CalendarTab(this.v, {super.key});
  final ViewContext v;

  List<_Entry> _upcoming() {
    final l = v.l;
    final s = v.game.state;
    final entries = <_Entry>[
      (
        day: (s.day ~/ 30 + 1) * 30,
        icon: Icons.payments_outlined,
        color: good,
        text: l.payday,
      ),
      (
        day: (s.day ~/ 60 + 1) * 60,
        icon: Icons.work_history_outlined,
        color: teal,
        text: l.reviewDay,
      ),
      if (s.appointmentDay != null && !s.applied)
        (
          day: s.appointmentDay!,
          icon: Icons.event_available,
          color: gold,
          text: l.appointmentShort,
        ),
      (
        day: v.game.nextLeaveDay,
        icon: Icons.beach_access_outlined,
        color: good,
        text: l.leaveRenews,
      ),
      if (s.trip != null)
        (
          day: s.trip!.departDay,
          icon: Icons.flight_takeoff,
          color: gold,
          text: l.departure,
        ),
      for (final paper in v.game.requiredPapers)
        if (v.game.isValid(paper.id))
          (
            day: v.game.expiresOn(paper.id)!,
            icon: Icons.hourglass_bottom,
            color: warn,
            text: l.expiresEntry(paper.name.of(v.turkish)),
          ),
      for (final effect in s.pending)
        (
          day: effect.day,
          icon: Icons.history_toggle_off,
          color: muted,
          text: effect.eventId == null
              ? l.managerPending
              : l.choicePending(
                  v.events
                      .find(effect.eventId!)
                      .choice(effect.choiceId!)!
                      .label
                      .of(v.turkish),
                ),
        ),
    ];
    entries.sort((a, b) => a.day.compareTo(b.day));
    return entries;
  }

  @override
  Widget build(BuildContext context) {
    final l = v.l;
    final today = v.game.state.day;
    final entries = _upcoming();
    final first = today - (today - 1) % 7;
    return TabList(
      children: [
        sectionTitle(l.nextFourWeeks),
        for (var week = 0; week < 4; week++)
          Row(
            children: [
              for (var i = 0; i < 7; i++)
                Expanded(
                  child: () {
                    final day = first + week * 7 + i;
                    final marks = entries.where((e) => e.day == day);
                    return Container(
                      height: 46,
                      margin: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: day < today ? panelDark : panel,
                        borderRadius: BorderRadius.circular(8),
                        border: day == today
                            ? Border.all(color: teal, width: 2)
                            : null,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '$day',
                            style: TextStyle(
                              color: day < today ? muted : null,
                              fontSize: 12,
                            ),
                          ),
                          if (marks.isNotEmpty)
                            Icon(
                              marks.first.icon,
                              size: 14,
                              color: marks.first.color,
                            ),
                        ],
                      ),
                    );
                  }(),
                ),
            ],
          ),
        sectionTitle(l.upcoming),
        for (final e in entries)
          ListTile(
            dense: true,
            leading: Icon(e.icon, color: e.color),
            title: Text(e.text),
            trailing: Text('${l.day} ${e.day}'),
          ),
      ],
    );
  }
}
