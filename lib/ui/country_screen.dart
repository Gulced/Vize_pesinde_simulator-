import 'package:flutter/material.dart';

import '../engine/documents.dart';
import '../engine/game.dart';
import '../engine/routes.dart';
import '../l10n/app_localizations.dart';
import 'charts.dart';
import 'chance.dart';
import 'doodle_icon.dart';
import 'paper.dart';
import 'route_flag.dart';
import 'theme.dart';
import 'view_context.dart';
import 'money.dart';

/// Everything the game knows about one destination. All of it is invented.
class CountryScreen extends StatelessWidget {
  const CountryScreen({super.key, required this.game, required this.route});
  final GameEngine game;
  final RouteDefinition route;

  Widget _stub(String label, String value) => Expanded(
    child: Column(
      children: [
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(color: muted, fontSize: 12),
        ),
        Text(
          value,
          style: const TextStyle(
            fontFamily: numberFont,
            fontSize: 30,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final turkish = Localizations.localeOf(context).languageCode == 'tr';
    final trend = game.quoteTrend(route);
    final applications = game.applicationsTo(route.id);
    final labels = [
      l.density,
      l.complexity,
      l.costPressure,
      l.access,
      l.predictability,
      l.variability,
      l.capacity,
      l.options,
      l.seasonality,
      l.stability,
    ];
    return Scaffold(
      appBar: AppBar(backgroundColor: paper, title: Text(l.routeDetails)),
      body: TabList(
        children: [
          CityView(route.id),
          const SizedBox(height: 14),
          Row(
            children: [
              RouteFlag(route.id),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '${route.name(turkish)} · ${route.city(turkish)}',
                  style: const TextStyle(
                    fontFamily: displayFont,
                    fontWeight: FontWeight.w700,
                    fontSize: 30,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: card(panel, radius: 12, by: 3),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  _stub(l.fee, euro(l, trend.last.$2)),
                  const VerticalDivider(color: Color(0x553a2a14)),
                  _stub(l.wait, '${trend.last.$3} ${l.days}'),
                ],
              ),
            ),
          ),
          sectionTitle(l.visaChance),
          // This route is judged on the file in hand; another on a full one.
          ChancePanel(
            game.toward(route),
            score: route.id == game.route.id ? null : 100,
          ),
          // For the current route the panel above already says it.
          if (route.id != game.route.id) ...[
            const SizedBox(height: 10),
            ConditionCard(game.toward(route)),
          ],
          if (route.id != game.route.id)
            Text(
              l.chanceByCountryNote,
              style: const TextStyle(color: muted, fontSize: 12),
            ),
          sectionTitle(l.papersNeeded),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: card(panel, radius: 12, by: 2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final id in route.papers)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      children: [
                        const DoodleIcon(Doodle.paper, size: 20, fill: manila),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            DocumentDefinition.find(id)!.name.of(turkish),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          sectionTitle(l.yourRecord),
          if (game.cities.contains(route.id)) Text(l.visitedCity),
          if (applications.isEmpty) Text(l.noApplications),
          for (final e in applications)
            Text(
              '${l.day} ${e.day} · ${switch (e.key) {
                'approved' => l.approved,
                'rejected' => l.rejected,
                _ => l.moreDocuments,
              }} (${l.fileScore(e.amount)})',
            ),
          const SizedBox(height: 14),
          TrendChart(
            title: l.feeTrend,
            money: true,
            points: [for (final q in trend) (q.$1, q.$2)],
          ),
          TrendChart(
            title: l.waitTrend,
            points: [for (final q in trend) (q.$1, q.$3)],
          ),
          sectionTitle(l.routeInfo),
          for (var i = 0; i < RouteDefinition.keys.length; i++)
            meter(labels[i], route.metrics[RouteDefinition.keys[i]] ?? 0),
          const SizedBox(height: 10),
          Text(
            l.routeNotice,
            style: const TextStyle(color: muted, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
