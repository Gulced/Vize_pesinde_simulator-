import 'dart:math';

import 'package:flutter/material.dart';

import '../engine/characters.dart';
import '../engine/game.dart';
import '../engine/routes.dart';
import '../l10n/app_localizations.dart';
import 'theme.dart';

Color chanceColor(int percent) => percent >= 75
    ? good
    : percent >= 45
    ? warn
    : bad;

/// A half-circle gauge with the figure inside it.
class ChanceDial extends StatelessWidget {
  const ChanceDial(this.percent, {super.key, this.width = 120});
  final int percent;
  final double width;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return SizedBox(
      width: width,
      height: width * .62,
      child: CustomPaint(
        painter: _DialPainter(percent),
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Text(
            l.chancePercent(percent),
            style: TextStyle(
              fontFamily: numberFont,
              fontWeight: FontWeight.w700,
              fontSize: width * .27,
              height: 1,
              color: chanceColor(percent),
            ),
          ),
        ),
      ),
    );
  }
}

class _DialPainter extends CustomPainter {
  _DialPainter(this.percent);
  final int percent;

  @override
  void paint(Canvas canvas, Size size) {
    final thick = size.width * .09;
    final center = Offset(size.width / 2, size.height - 2);
    final arc = Rect.fromCircle(
      center: center,
      radius: min(size.width / 2, size.height) - thick / 2 - 1,
    );
    Paint band(Color color, double width) => Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..color = color;
    canvas.drawArc(arc, pi, pi, false, band(panelDark, thick));
    if (percent > 0) {
      canvas.drawArc(
        arc,
        pi,
        pi * percent / 100,
        false,
        band(chanceColor(percent), thick),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DialPainter old) => old.percent != percent;
}

String factorName(AppLocalizations l, Factor factor) => switch (factor) {
  Factor.purpose => l.factorPurpose,
  Factor.file => l.fileStrength,
  Factor.country => l.factorCountry,
  Factor.condition => l.factorCondition,
  Factor.profession => l.factorProfession,
  Factor.seniority => l.factorSeniority,
  Factor.savings => l.factorSavings,
  Factor.surplus => l.factorSurplus,
  Factor.work => l.factorWork,
  Factor.record => l.factorRecord,
};

/// The chance and what it is made of.
class ChancePanel extends StatelessWidget {
  const ChancePanel(this.game, {super.key, this.score});
  final GameEngine game;

  /// The file to judge; the one held now when null.
  final int? score;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final at = score ?? game.interviewScore;
    final percent = game.chanceFor(score: at);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: card(panel, radius: 16, by: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ChanceDial(percent),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  l.visaChance,
                  style: const TextStyle(
                    fontFamily: displayFont,
                    fontWeight: FontWeight.w700,
                    fontSize: 22,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Each factor's weight at a glance, the way a scout report reads.
          for (final (factor, points) in game.factors(score: at))
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                children: [
                  Expanded(
                    flex: 5,
                    child: Text(
                      factorName(l, factor),
                      style: const TextStyle(fontSize: 13, color: muted),
                    ),
                  ),
                  Expanded(
                    flex: 4,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(3),
                      child: LinearProgressIndicator(
                        value:
                            (points.abs() / (factor == Factor.file ? 90 : 12))
                                .clamp(0, 1)
                                .toDouble(),
                        minHeight: 6,
                        backgroundColor: panelDark,
                        color: points < 0 ? bad : good,
                        semanticsLabel: factorName(l, factor),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 44,
                    child: Text(
                      '${points < 0 ? '−' : '+'}${points.abs()}',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        fontFamily: numberFont,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: points < 0 ? bad : good,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          if (score == null && game.route.condition != null) ...[
            const SizedBox(height: 8),
            // The route's own demand, ticked or crossed.
            Text(
              '${game.conditionMet ? '✓' : '✗'} '
              '${conditionText(l, game.route.condition!)}',
              style: TextStyle(
                fontSize: 13,
                color: game.conditionMet ? good : bad,
              ),
            ),
          ],
          const SizedBox(height: 8),
          Text(
            l.chanceNote,
            style: const TextStyle(color: muted, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

String employmentName(AppLocalizations l, Employment e) => switch (e) {
  Employment.salaried => l.employmentSalaried,
  Employment.owner => l.employmentOwner,
  Employment.student => l.employmentStudent,
};

String employmentHint(AppLocalizations l, Employment e) => switch (e) {
  Employment.salaried => l.professionSalaried,
  Employment.owner => l.professionOwner,
  Employment.student => l.professionStudent,
};

String conditionText(AppLocalizations l, RouteCondition c) => switch (c) {
  RouteCondition.cushion => l.conditionCushion,
  RouteCondition.steady => l.conditionSteady,
  RouteCondition.freshBank => l.conditionFreshBank,
  RouteCondition.cleanRecord => l.conditionCleanRecord,
  RouteCondition.homeTies => l.conditionHomeTies,
  RouteCondition.rested => l.conditionRested,
  RouteCondition.travelled => l.conditionTravelled,
};

/// The route's own condition and whether the player meets it today.
class ConditionCard extends StatelessWidget {
  const ConditionCard(this.game, {super.key});
  final GameEngine game;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final condition = game.route.condition;
    if (condition == null) return const SizedBox();
    final met = game.conditionMet;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: card(panel, radius: 12, by: 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.routeCondition,
            style: const TextStyle(
              fontFamily: displayFont,
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 4),
          Text(conditionText(l, condition)),
          const SizedBox(height: 6),
          Text(
            met ? l.conditionMet : l.conditionMissed,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: met ? good : bad,
            ),
          ),
        ],
      ),
    );
  }
}
