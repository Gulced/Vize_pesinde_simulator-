import 'package:flutter/material.dart';

import 'doodle_icon.dart';
import 'paper.dart';
import 'paths.dart';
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
    final short = MediaQuery.sizeOf(context).height < 650;
    return TabList(
      children: [
        PageBanner(
          title: l.tabFiles,
          art: BannerArt.folder,
          color: const Color(0xff9a7437),
        ),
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
        if (!short)
          VisaTypeCard(game, onChoose: v.locked ? null : v.chooseVisa),
        if (game.state.appealDay != null)
          Text(l.appealPending(game.state.appealDay!)),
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
            final mark = lapses
                ? (l.stampDue, warn)
                : valid
                ? (l.stampReady, good)
                : expiry == null
                ? (l.stampMissing, muted)
                : (l.stampExpired, bad);
            return Card(
              color: panel,
              clipBehavior: Clip.antiAlias,
              child: Container(
                // The coloured spine of a filed sheet.
                decoration: BoxDecoration(
                  border: Border(left: BorderSide(color: mark.$2, width: 6)),
                ),
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        DoodleIcon(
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
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            paper.name.of(v.turkish),
                            style: const TextStyle(
                              fontFamily: displayFont,
                              fontWeight: FontWeight.w700,
                              fontSize: 19,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        // A sheet to prepare offers the button; a filed one
                        // carries its stamp.
                        if (renew)
                          FilledButton(
                            onPressed: open ? () => v.prepare(paper.id) : null,
                            child: Text(l.prepareShort),
                          )
                        else
                          InkStamp(mark.$1, color: mark.$2),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      status,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: mark.$2,
                      ),
                    ),
                    Text(
                      '${l.costLine(game.paperCost(paper), game.paperEnergy(paper))} · ${l.validFor(game.validDays(paper))}',
                      style: const TextStyle(color: muted, fontSize: 13.5),
                    ),
                  ],
                ),
              ),
            );
          }(),
        if (short) VisaTypeCard(game, onChoose: v.locked ? null : v.chooseVisa),
        if (game.state.actedToday)
          Text(l.actedToday, style: const TextStyle(color: muted)),
      ],
    );
  }
}
