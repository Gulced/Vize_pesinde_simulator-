import 'package:flutter/material.dart';

import 'doodle_icon.dart';
import 'paper.dart';
import 'theme.dart';
import 'view_context.dart';

typedef _Entry = ({int day, Doodle icon, Color color, String text});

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
        icon: Doodle.coin,
        color: mint,
        text: l.payday,
      ),
      (
        day: (s.day ~/ 60 + 1) * 60,
        icon: Doodle.briefcase,
        color: lilac,
        text: l.reviewDay,
      ),
      if (s.appointmentDay != null && !s.applied)
        (
          day: s.appointmentDay!,
          icon: Doodle.calendar,
          color: butter,
          text: l.appointmentShort,
        ),
      (
        day: v.game.nextLeaveDay,
        icon: Doodle.parasol,
        color: mint,
        text: l.leaveRenews,
      ),
      if (s.trip != null)
        (
          day: s.trip!.departDay,
          icon: Doodle.plane,
          color: butter,
          text: l.departure,
        ),
      for (final paper in v.game.requiredPapers)
        if (v.game.isValid(paper.id))
          (
            day: v.game.expiresOn(paper.id)!,
            icon: Doodle.hourglass,
            color: peach,
            text: l.expiresEntry(paper.name.of(v.turkish)),
          ),
      for (final effect in s.pending)
        (
          day: effect.day,
          icon: Doodle.again,
          color: sky,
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
        PageBanner(title: l.tabCalendar),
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
                      // Grows with the player's text size.
                      height: MediaQuery.textScalerOf(context).scale(56),
                      margin: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: day < today ? panelDark : panel,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: day < today ? null : lift(2),
                        // Today is ringed in red pencil.
                        border: day == today
                            ? Border.all(color: bad, width: 2.5)
                            : null,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '$day',
                            style: TextStyle(
                              fontFamily: numberFont,
                              color: day < today ? muted : null,
                              fontSize: 15,
                            ),
                          ),
                          if (marks.isNotEmpty)
                            DoodleIcon(
                              marks.first.icon,
                              size: 16,
                              fill: marks.first.color,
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
          Card(
            color: panel,
            child: ListTile(
              // A tear-off leaf with the day on it.
              leading: Container(
                width: 56,
                padding: const EdgeInsets.symmetric(vertical: 4),
                decoration: card(e.color, radius: 8, by: 1),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(l.day, style: const TextStyle(fontSize: 10)),
                    FittedBox(
                      child: Text(
                        '${e.day}',
                        style: const TextStyle(
                          fontFamily: numberFont,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          height: 1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              title: Text(e.text),
              trailing: DoodleIcon(e.icon, fill: e.color),
            ),
          ),
      ],
    );
  }
}
