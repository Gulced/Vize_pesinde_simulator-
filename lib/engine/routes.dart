import 'dart:convert';

import 'documents.dart';

/// One thing a route looks for beyond the papers. Invented for the game.
enum RouteCondition {
  cushion,
  steady,
  freshBank,
  cleanRecord,
  homeTies,
  rested,
  travelled,
}

/// Fictional gameplay route parameters, never real visa statistics.
class RouteDefinition {
  const RouteDefinition({
    required this.id,
    required this.tr,
    required this.en,
    required this.cityTr,
    required this.cityEn,
    required this.flag,
    required this.fee,
    required this.waitDays,
    required this.metrics,
    this.papers = basicPapers,
    this.condition,
  });
  final RouteCondition? condition;
  final List<String> papers;
  static const basicPapers = [
    'passport',
    'photo',
    'form',
    'work',
    'bank',
    'insurance',
  ];
  final String id, tr, en, cityTr, cityEn, flag;
  final int fee, waitDays;
  final Map<String, int> metrics;
  String name(bool turkish) => turkish ? tr : en;
  String city(bool turkish) => turkish ? cityTr : cityEn;
  static const keys = [
    'density',
    'complexity',
    'costPressure',
    'access',
    'predictability',
    'variability',
    'capacity',
    'options',
    'seasonality',
    'stability',
  ];
  static const defaultItaly = RouteDefinition(
    id: 'italy',
    tr: 'İtalya',
    en: 'Italy',
    cityTr: 'Roma',
    cityEn: 'Rome',
    flag: '🇮🇹',
    fee: 250,
    waitDays: 14,
    metrics: {},
  );
  factory RouteDefinition.fromJson(Map<String, dynamic> json) {
    String string(String k) {
      final v = json[k];
      if (v is! String || v.isEmpty) throw FormatException('Invalid $k');
      return v;
    }

    int integer(String k, int min, int max) {
      final v = json[k];
      if (v is! int || v < min || v > max) throw FormatException('Invalid $k');
      return v;
    }

    final papers = json['papers'];
    if (papers is! List ||
        papers.isEmpty ||
        papers.any((p) => p is! String || DocumentDefinition.find(p) == null)) {
      throw const FormatException('Invalid papers');
    }

    final condition = RouteCondition.values.asNameMap()[json['condition']];
    if (condition == null) throw const FormatException('Invalid condition');

    return RouteDefinition(
      condition: condition,
      papers: List.unmodifiable(papers.cast<String>()),
      id: string('id'),
      tr: string('tr'),
      en: string('en'),
      cityTr: string('cityTr'),
      cityEn: string('cityEn'),
      flag: string('flag'),
      fee: integer('fee', 1, 10000),
      waitDays: integer('waitDays', 1, 365),
      metrics: Map.unmodifiable({
        for (final key in keys) key: integer(key, 0, 100),
      }),
    );
  }
}

class RouteCatalog {
  RouteCatalog(this.routes);
  final List<RouteDefinition> routes;
  factory RouteCatalog.fromJson(String source) {
    final decoded = jsonDecode(source);
    if (decoded is! List || decoded.isEmpty) {
      throw const FormatException('Empty routes');
    }
    final routes = decoded.map((v) {
      if (v is! Map<String, dynamic>) {
        throw const FormatException('Invalid route');
      }
      return RouteDefinition.fromJson(v);
    }).toList();
    if (routes.map((r) => r.id).toSet().length != routes.length) {
      throw const FormatException('Duplicate route');
    }
    return RouteCatalog(List.unmodifiable(routes));
  }
  RouteDefinition find(String id) => routes.firstWhere(
    (route) => route.id == id,
    orElse: () => throw FormatException('Unknown route: $id'),
  );
}
