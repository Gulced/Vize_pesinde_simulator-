import 'package:flutter/material.dart';

import '../engine/documents.dart';
import '../engine/game.dart';
import '../engine/news.dart';
import 'game/action_grid.dart';
import 'game/hud.dart';
import 'game/stage.dart';
import 'route_flag.dart';
import 'theme.dart';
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
      IconData icon,
      Color color,
      ActionId id,
    ) => GameAction(
      title: title,
      detail: detail,
      icon: icon,
      color: color,
      onTap: !v.locked && v.game.canDo(id) ? () => v.decide(id) : null,
    );

    return [
      Row(
        spacing: 6,
        children: [
          Expanded(
            child: StatChip(
              label: l.day,
              value: s.day,
              icon: Icons.wb_sunny,
              color: const Color(0xff8fb4ff),
            ),
          ),
          Expanded(
            child: StatChip(
              label: l.balance,
              value: s.balance,
              icon: Icons.paid,
              color: gold,
            ),
          ),
          Expanded(
            child: StatChip(
              label: l.energy,
              value: s.energy,
              icon: Icons.bolt,
              color: good,
              gauge: true,
            ),
          ),
          Expanded(
            child: StatChip(
              label: l.stress,
              value: s.stress,
              icon: Icons.favorite,
              color: bad,
              gauge: true,
              risingIsBad: true,
            ),
          ),
          Expanded(
            child: StatChip(
              label: l.leave,
              value: s.leave,
              icon: Icons.beach_access,
              color: teal,
            ),
          ),
        ],
      ),
      const SizedBox(height: 10),
      const SizedBox(height: 10),
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [Color(0xff254b55), panel, Color(0xff473d36)],
          ),
        ),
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
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: l.routeDetails,
                  onPressed: routeInfo,
                  icon: const Icon(Icons.info_outline),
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
              papers: route.papers.where(v.game.isValid).length,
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
                style: const TextStyle(
                  color: gold,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ),
      const SizedBox(height: 10),
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xff173238),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            const Icon(Icons.lightbulb_outline, color: gold),
            const SizedBox(width: 10),
            Expanded(child: Text(advice(v))),
          ],
        ),
      ),
      if (v.game.news != NewsItem.quiet)
        Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Row(
            children: [
              const Icon(Icons.newspaper, color: muted, size: 18),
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
          Icons.folder_copy,
          teal,
          ActionId.prepare,
        ),
        action(
          l.appointment,
          l.appointmentDynamic(v.game.fee, v.game.waitDays),
          Icons.event_available,
          gold,
          ActionId.earlyAppointment,
        ),
        action(
          l.overtime,
          l.overtimeDetail(v.game.overtimePay),
          Icons.work,
          const Color(0xff8fb4ff),
          ActionId.overtime,
        ),
        action(
          l.focus,
          l.focusDetail,
          Icons.trending_up,
          const Color(0xffb79cff),
          ActionId.focus,
        ),
        action(
          l.rest,
          l.restDetail(v.game.restGain),
          Icons.coffee,
          good,
          ActionId.rest,
        ),
        action(l.familyTime, l.familyDetail, Icons.home, warn, ActionId.family),
        action(
          l.friendTime,
          l.friendDetail,
          Icons.people,
          bad,
          ActionId.friends,
        ),
      ]),
      if (s.history.isNotEmpty) ...[
        sectionTitle(l.history),
        for (final e in s.history.reversed.take(5))
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text('${l.day} ${e.day}  ·  ${v.history(e)}'),
          ),
      ],
      const SizedBox(height: 20),
      Text(l.fiction, style: const TextStyle(color: muted, fontSize: 12)),
    ];
  }
}
