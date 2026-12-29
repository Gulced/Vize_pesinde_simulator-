import 'package:flutter/material.dart';

import '../engine/documents.dart';
import '../engine/game.dart';
import '../engine/routes.dart';
import '../l10n/app_localizations.dart';
import 'charts.dart';
import 'route_flag.dart';
import 'theme.dart';
import 'view_context.dart';

/// Everything the game knows about one destination. All of it is invented.
class CountryScreen extends StatelessWidget {
  const CountryScreen({super.key, required this.game, required this.route});
  final GameEngine game;
  final RouteDefinition route;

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
                    fontSize: 24,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '${l.fee}: ${trend.last.$2} · ${l.wait}: ${trend.last.$3} ${l.days}',
          ),
          sectionTitle(l.papersNeeded),
          for (final id in route.papers)
            Text('• ${DocumentDefinition.find(id)!.name.of(turkish)}'),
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
