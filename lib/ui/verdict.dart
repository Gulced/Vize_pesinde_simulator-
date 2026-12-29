import 'package:flutter/material.dart';

import '../engine/game.dart';
import '../l10n/app_localizations.dart';
import 'chance.dart';
import 'game/stamp.dart';
import 'theme.dart';

/// Where the application stands, from the first paper to the trip.
class ProcessSteps extends StatelessWidget {
  const ProcessSteps(this.game, {super.key});
  final GameEngine game;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final s = game.state;
    final now = s.applied
        ? 4
        : s.review != null
        ? 3
        : s.interview != null || s.appointmentDay == s.day
        ? 2
        : s.appointmentDay != null
        ? 1
        : 0;
    final names = [
      l.stepPapers,
      l.stepBooked,
      l.stepInterview,
      l.stepDecision,
      l.stepTrip,
    ];
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
      decoration: card(panel),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (i, name) in names.indexed)
            Expanded(
              child: Semantics(
                selected: i == now,
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 14,
                      backgroundColor: i < now
                          ? good
                          : i == now
                          ? burgundy
                          : panelDark,
                      foregroundColor: i <= now ? panel : muted,
                      child: i < now
                          ? const Icon(Icons.check, size: 18)
                          : Text(
                              '${i + 1}',
                              textScaler: TextScaler.noScaling,
                              style: const TextStyle(fontFamily: displayFont),
                            ),
                    ),
                    const SizedBox(height: 4),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        name,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: i == now
                              ? FontWeight.w800
                              : FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// The answer coming back: a sealed envelope first, then the stamp, the
/// letter, the odds it was drawn from and what to fix.
class VerdictScreen extends StatefulWidget {
  const VerdictScreen({
    super.key,
    required this.result,
    required this.name,
    required this.chance,
    required this.weaknesses,
    required this.condition,
    required this.breakdown,
    required this.onOpen,
  });
  final String result, name, breakdown;
  final int chance;
  final List<Weakness> weaknesses;

  /// The route's demand in words, for when it was not met.
  final String condition;
  final VoidCallback onOpen;

  @override
  State<VerdictScreen> createState() => _VerdictScreenState();
}

class _VerdictScreenState extends State<VerdictScreen> {
  bool open = false;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final approved = widget.result == 'approved';
    final (headline, letter, stamp, color) = switch (widget.result) {
      'approved' => (
        l.verdictApproved,
        l.letterApproved,
        l.stampApproved,
        mint,
      ),
      'moreDocuments' => (l.verdictMore, l.letterMore, l.stampMore, butter),
      _ => (l.verdictRejected, l.letterRejected, l.stampRejected, coral),
    };
    const title = TextStyle(
      fontFamily: displayFont,
      fontWeight: FontWeight.w700,
      fontSize: 28,
      color: ink,
    );
    return Dialog.fullscreen(
      backgroundColor: open ? color : sky,
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: open
                  ? Column(
                      children: [
                        Text(
                          headline,
                          textAlign: TextAlign.center,
                          style: title,
                        ),
                        ResultStamp(widget.result, word: stamp),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(18),
                          decoration: card(panel),
                          child: Text(
                            '${l.letterGreeting(widget.name)}\n\n$letter',
                            style: const TextStyle(
                              fontFamily: typeFont,
                              fontSize: 16,
                              height: 1.5,
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          l.chanceAtDecision(widget.chance),
                          style: TextStyle(
                            fontFamily: displayFont,
                            fontWeight: FontWeight.w700,
                            fontSize: 18,
                            color: chanceColor(widget.chance) == good
                                ? ink
                                : chanceColor(widget.chance),
                          ),
                        ),
                        if (!approved) ...[
                          const SizedBox(height: 14),
                          _Fixes(widget.weaknesses, widget.condition),
                        ],
                        const SizedBox(height: 10),
                        Text(
                          widget.breakdown,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 13),
                        ),
                        const SizedBox(height: 14),
                        FilledButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(l.continueLabel),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        const Icon(Icons.mail, size: 140, color: accent),
                        const SizedBox(height: 16),
                        Text(
                          l.envelopeArrived,
                          textAlign: TextAlign.center,
                          style: title,
                        ),
                        const SizedBox(height: 24),
                        FilledButton(
                          onPressed: () {
                            widget.onOpen();
                            setState(() => open = true);
                          },
                          child: Text(l.openEnvelope),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Fixes extends StatelessWidget {
  const _Fixes(this.weaknesses, this.condition);
  final List<Weakness> weaknesses;
  final String condition;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final lines = [
      for (final w in weaknesses)
        switch (w) {
          Weakness.papers => l.weakPapers,
          Weakness.contradiction => l.weakContradiction,
          Weakness.savings => l.weakSavings,
          Weakness.condition => '${l.routeCondition}: $condition',
          Weakness.work => l.weakWork,
          Weakness.purpose => l.weakPurpose,
        },
    ];
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: card(panel),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.toImprove,
            style: const TextStyle(
              fontFamily: displayFont,
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 8),
          if (lines.isEmpty) Text(l.noWeakness),
          for (final line in lines)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.arrow_forward, size: 18, color: burgundy),
                  const SizedBox(width: 8),
                  Expanded(child: Text(line)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
