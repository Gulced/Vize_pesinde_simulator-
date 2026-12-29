import 'package:flutter/material.dart';

import 'doodle_icon.dart';
import 'theme.dart';
import 'view_context.dart';

/// The document room: what the route asks for and how long each paper lasts.
class FilesTab extends StatelessWidget {
  const FilesTab(this.v, {super.key});
  final ViewContext v;

  @override
  Widget build(BuildContext context) {
    final l = v.l;
    final game = v.game;
    final appointment = game.state.applied ? null : game.state.appointmentDay;
    return TabList(
      children: [
        meter(
          l.fileStrength,
          game.readiness,
          color: game.readiness >= game.rules.approvedAt
              ? good
              : game.readiness >= game.rules.retryAt
              ? warn
              : bad,
          hint: l.thresholds(game.rules.approvedAt, game.rules.retryAt),
        ),
        if (game.state.fileNote != 0)
          Text(
            l.fileNote(game.state.fileNote),
            style: const TextStyle(color: muted),
          ),
        if (appointment != null)
          Text(
            l.onAppointmentDay(game.readinessOn(appointment)),
            style: const TextStyle(color: gold),
          ),
        const SizedBox(height: 10),
        for (final paper in game.requiredPapers)
          () {
            final expiry = game.expiresOn(paper.id);
            final valid = game.isValid(paper.id);
            final lapses =
                valid &&
                appointment != null &&
                !game.isValid(paper.id, appointment);
            final status = expiry == null
                ? l.paperMissing
                : !valid
                ? l.paperExpired
                : lapses
                ? l.paperLapses(expiry)
                : l.paperValid(expiry);
            final open = !v.locked && game.canPrepare(paper.id);
            final renew = game.needsPaper(paper.id);
            return Card(
              color: panel,
              child: ListTile(
                leading: DoodleIcon(
                  lapses
                      ? Doodle.alert
                      : valid
                      ? Doodle.tick
                      : Doodle.paper,
                  size: 30,
                  fill: lapses
                      ? butter
                      : valid
                      ? mint
                      : panelDark,
                ),
                title: Text(paper.name.of(v.turkish)),
                subtitle: Text(
                  '$status\n${l.costLine(game.paperCost(paper), game.paperEnergy(paper))} · ${l.validFor(game.validDays(paper))}',
                ),
                isThreeLine: true,
                trailing: !renew
                    ? null
                    : FilledButton(
                        onPressed: open ? () => v.prepare(paper.id) : null,
                        child: Text(l.prepareShort),
                      ),
              ),
            );
          }(),
        if (game.state.actedToday)
          Text(l.actedToday, style: const TextStyle(color: muted)),
      ],
    );
  }
}
