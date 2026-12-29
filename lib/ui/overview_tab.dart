import 'package:flutter/material.dart';

import '../engine/documents.dart';
import '../engine/game.dart';
import '../engine/news.dart';
import 'game/action_grid.dart';
import 'game/hud.dart';
import 'game/stage.dart';
import 'doodle_icon.dart';
import 'mascot.dart';
import 'chance.dart';
import 'route_flag.dart';
import 'theme.dart';
import 'verdict.dart';
import 'view_context.dart';

class OverviewContent {
  /// The hint that keeps a player from wondering what to do next.
  static String advice(ViewContext v) {
    final next = v.game.nextPaper;
    return switch (v.game.advice) {
      Advice.noLeave => v.l.adviceNoLeave(v.game.nextLeaveDay),
      Advice.travel => v.l.adviceTravel,
      Advice.event => v.l.adviceEvent,
      Advice.attend => v.l.adviceAttend,
      Advice.plan => v.game.canPlanTrip ? v.l.adviceTrip : v.l.advicePlan,
      Advice.rest => v.l.adviceRest,
      Advice.earn => v.l.adviceEarn,
      Advice.prepare =>
        next == null
            ? v.l.adviceTomorrow
            : v.l.advicePrepare(
                DocumentDefinition.find(next)!.name.of(v.turkish),
              ),
      Advice.book => v.l.adviceBook,
      Advice.wait => v.l.adviceWait,
      Advice.review => v.l.adviceReview,
    };
  }

  static List<Widget> build(ViewContext v, {required VoidCallback routeInfo}) {
    final l = v.l;
    final s = v.game.state;
    final route = v.game.route;
    final next = v.game.nextPaper;
    final paper = next == null ? null : DocumentDefinition.find(next)!;
    GameAction action(
      String title,
      String detail,
      Doodle icon,
      Color color,
      ActionId id,
    ) => GameAction(
      title: title,
      detail: detail,
      icon: icon,
      color: color,
      onTap: !v.locked && v.game.canDo(id) ? () => v.decide(id) : null,
    );

    final counters = [
      StatChip(
        label: l.day,
        value: s.day,
        icon: Doodle.sun,
        color: sky,
        note: l.noteDay,
      ),
      StatChip(
        label: l.balance,
        value: s.balance,
        money: true,
        icon: Doodle.coin,
        color: butter,
        note: s.balance < 500
            ? l.noteMoneyLow
            : s.balance < 3000
            ? l.noteMoneyMid
            : l.noteMoneyHigh,
      ),
      StatChip(
        label: l.energy,
        value: s.energy,
        icon: Doodle.bolt,
        color: mint,
        gauge: true,
        note: s.energy < 25
            ? l.noteEnergyLow
            : s.energy < 60
            ? l.noteEnergyMid
            : l.noteEnergyHigh,
      ),
      StatChip(
        label: l.stress,
        value: s.stress,
        icon: Doodle.heart,
        color: coral,
        gauge: true,
        risingIsBad: true,
        note: s.stress > 70
            ? l.noteStressHigh
            : s.stress > 40
            ? l.noteStressMid
            : l.noteStressLow,
      ),
      StatChip(
        label: l.leave,
        value: s.leave,
        icon: Doodle.parasol,
        color: lilac,
        note: s.leave == 0
            ? l.noteLeaveNone
            : s.leave < 5
            ? l.noteLeaveFew
            : l.noteLeaveMany,
      ),
    ];
    Widget row(List<Widget> tiles) => IntrinsicHeight(
      child: Row(
        spacing: 8,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [for (final tile in tiles) Expanded(child: tile)],
      ),
    );

    return [
      // Two rows on a phone, so every counter is large enough to read.
      LayoutBuilder(
        builder: (context, box) => box.maxWidth >= 700
            ? row(counters)
            : Column(
                spacing: 8,
                children: [
                  row(counters.sublist(0, 2)),
                  row(counters.sublist(2)),
                ],
              ),
      ),
      const SizedBox(height: 14),
      ProcessSteps(v.game),
      const SizedBox(height: 12),
      // The interview draws its own, with the answers counted in.
      if (v.game.state.interview == null) ...[
        ChancePanel(v.game),
        const SizedBox(height: 14),
      ],
      Container(
        padding: const EdgeInsets.all(12),
        decoration: card(panel),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                RouteFlag(route.id),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '${route.name(v.turkish)} · ${route.city(v.turkish)}',
                    style: const TextStyle(
                      fontFamily: displayFont,
                      fontWeight: FontWeight.w700,
                      fontSize: 26,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: l.routeDetails,
                  onPressed: routeInfo,
                  icon: const DoodleIcon(Doodle.help, fill: panel),
                ),
              ],
            ),
            const SizedBox(height: 4),
            GameStage(
              look: s.look,
              mood: v.mood,
              label: s.characterName,
              citySeed: v.routes.routes.indexWhere((r) => r.id == route.id) + 1,
              evening: s.actedToday,
              papers: v.game.papers.where(v.game.isValid).length,
              passport: v.game.isValid('passport'),
              appointmentIn: s.appointmentDay == null || s.applied
                  ? null
                  : s.appointmentDay! - s.day,
            ),
            const SizedBox(height: 6),
            meter(l.documents, v.game.readiness),
            if (s.appointmentDay != null && !s.applied)
              Text(
                '${l.appointmentOn} ${s.appointmentDay}',
                style: const TextStyle(color: ink, fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
      const SizedBox(height: 10),
      SuitcaseSays(advice(v), mood: v.mood),
      if (v.game.news != NewsItem.quiet)
        Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Row(
            children: [
              const DoodleIcon(Doodle.news, size: 22, fill: sky),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '${v.game.news.title.of(v.turkish)}: '
                  '${v.game.news.body.of(v.turkish)}',
                  style: const TextStyle(color: muted),
                ),
              ),
            ],
          ),
        ),
      if (s.history.isEmpty)
        Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Text(l.howToPlay, style: const TextStyle(color: muted)),
        ),
      sectionTitle(l.actions),
      ActionGrid([
        action(
          l.prepare,
          paper == null
              ? l.nothingToPrepare
              : '${paper.name.of(v.turkish)} · ${l.costLine(v.game.paperCost(paper), v.game.paperEnergy(paper))}',
          Doodle.folder,
          sky,
          ActionId.prepare,
        ),
        action(
          l.appointment,
          l.appointmentDynamic(v.game.fee, v.game.waitDays),
          Doodle.calendar,
          butter,
          ActionId.earlyAppointment,
        ),
        action(
          l.overtime,
          l.overtimeDetail(v.game.overtimePay),
          Doodle.briefcase,
          peach,
          ActionId.overtime,
        ),
        action(l.focus, l.focusDetail, Doodle.target, lilac, ActionId.focus),
        action(
          l.rest,
          l.restDetail(v.game.restGain),
          Doodle.cup,
          mint,
          ActionId.rest,
        ),
        action(
          l.familyTime,
          l.familyDetail,
          Doodle.house,
          coral,
          ActionId.family,
        ),
        action(
          l.friendTime,
          l.friendDetail,
          Doodle.people,
          lime,
          ActionId.friends,
        ),
      ]),
      if (s.history.isNotEmpty) ...[
        sectionTitle(l.history),
        for (final e in s.history.reversed.take(5))
          _Development(e.key, '${l.day} ${e.day}', v.history(e)),
      ],
      const SizedBox(height: 20),
      Text(l.fiction, style: const TextStyle(color: muted, fontSize: 12)),
    ];
  }
}

/// One line of the story so far, marked by what kind of thing happened.
class _Development extends StatelessWidget {
  const _Development(this.kind, this.day, this.text);
  final String kind, day, text;

  @override
  Widget build(BuildContext context) {
    final (doodle, color) = switch (kind.split(':').first) {
      'approved' => (Doodle.trophy, mint),
      'rejected' => (Doodle.target, coral),
      'moreDocuments' || 'paper' || 'prepare' => (Doodle.folder, sky),
      'earlyAppointment' || 'booking' || 'newYear' => (Doodle.calendar, butter),
      'overtime' ||
      'manager' ||
      'raise' ||
      'warning' => (Doodle.briefcase, peach),
      'rest' || 'focus' => (Doodle.cup, lilac),
      'family' || 'support' => (Doodle.house, coral),
      'friends' || 'talk' || 'answer' => (Doodle.chat, lime),
      _ => (Doodle.sun, butter),
    };
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: card(panel),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: card(panelDark, radius: 20),
            child: DoodleIcon(doodle, size: 24, fill: panel),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  day,
                  style: const TextStyle(
                    fontFamily: displayFont,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                    color: burgundy,
                  ),
                ),
                Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
