import 'package:flutter/material.dart';

import '../engine/documents.dart';
import '../engine/game.dart';
import '../engine/news.dart';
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
    Widget action(String title, String detail, IconData icon, ActionId id) {
      final open = !v.locked && v.game.canDo(id);
      return Card(
        color: panel,
        child: ListTile(
          leading: Icon(icon, color: teal),
          title: Text(title),
          subtitle: Text(detail),
          trailing: const Icon(Icons.chevron_right),
          enabled: open,
          onTap: open ? () => v.decide(id) : null,
        ),
      );
    }

    Widget metric(String label, String value) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: panel,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: const TextStyle(fontSize: 11, color: muted)),
          Text(
            value,
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );

    return [
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          metric(l.day, '${s.day}'),
          metric(l.balance, '${s.balance}'),
          metric(l.energy, '${s.energy}'),
          metric(l.stress, '${s.stress}'),
          metric(l.leave, '${s.leave}'),
        ],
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
      const SizedBox(height: 10),
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [Color(0xff254b55), panel, Color(0xff473d36)],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                'assets/art/travel_desk.png',
                height: 90,
                width: double.infinity,
                fit: BoxFit.cover,
                excludeFromSemantics: true,
              ),
            ),
            const SizedBox(height: 10),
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
      sectionTitle(l.actions),
      action(
        l.prepare,
        paper == null
            ? l.nothingToPrepare
            : '${paper.name.of(v.turkish)} · ${l.costLine(v.game.paperCost(paper), v.game.paperEnergy(paper))}',
        Icons.folder_copy_outlined,
        ActionId.prepare,
      ),
      action(
        l.appointment,
        l.appointmentDynamic(v.game.fee, v.game.waitDays),
        Icons.event_available_outlined,
        ActionId.earlyAppointment,
      ),
      action(
        l.overtime,
        l.overtimeDetail(v.game.overtimePay),
        Icons.work_outline,
        ActionId.overtime,
      ),
      action(l.focus, l.focusDetail, Icons.trending_up, ActionId.focus),
      action(
        l.rest,
        l.restDetail(v.game.restGain),
        Icons.coffee_outlined,
        ActionId.rest,
      ),
      action(
        l.familyTime,
        l.familyDetail,
        Icons.home_outlined,
        ActionId.family,
      ),
      action(
        l.friendTime,
        l.friendDetail,
        Icons.people_outline,
        ActionId.friends,
      ),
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
