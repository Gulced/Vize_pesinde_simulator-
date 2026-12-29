import 'dart:math';

import 'package:flutter/material.dart';

import '../engine/game.dart';
import '../engine/people.dart';
import '../l10n/app_localizations.dart';
import 'portrait.dart';
import 'theme.dart';

/// The first game, one thing at a time. It only points: nothing is locked.
enum TutorialStep { welcome, prepare, advance, files, book }

/// The first step from [from] that is still to be done, so that whatever the
/// player already did is not asked for again.
TutorialStep pendingStep(
  TutorialStep from,
  GameState state, {
  required bool sawFiles,
}) {
  var step = from;
  while (switch (step) {
    TutorialStep.prepare => state.papers.isNotEmpty,
    TutorialStep.advance => state.day > 1,
    TutorialStep.files => sawFiles,
    _ => false,
  }) {
    step = TutorialStep.values[step.index + 1];
  }
  return step;
}

/// Nur from the travel office says what to do next.
class CoachCard extends StatelessWidget {
  const CoachCard(
    this.step, {
    super.key,
    required this.onNext,
    required this.onSkip,
  });
  final TutorialStep step;

  /// For the steps that only need reading.
  final VoidCallback onNext, onSkip;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final (title, body, next) = switch (step) {
      TutorialStep.welcome => (
        l.tutorialWelcome,
        l.tutorialWelcomeBody,
        l.tutorialStart,
      ),
      TutorialStep.prepare => (l.tutorialPrepare, l.tutorialPrepareBody, null),
      TutorialStep.advance => (l.tutorialAdvance, l.tutorialAdvanceBody, null),
      TutorialStep.files => (l.tutorialFiles, l.tutorialFilesBody, null),
      TutorialStep.book => (l.tutorialBook, l.tutorialBookBody, l.tutorialDone),
    };
    const small = ButtonStyle(
      visualDensity: VisualDensity.compact,
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
    return Container(
      margin: const EdgeInsets.fromLTRB(10, 4, 12, 8),
      padding: const EdgeInsets.all(10),
      decoration: card(panelDark),
      // Short screens scroll the words; the buttons stay where they are.
      constraints: BoxConstraints(
        maxHeight: max(150, MediaQuery.sizeOf(context).height * .28),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: SingleChildScrollView(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Portrait(
                    Person.advisor.look,
                    size: 46,
                    label: Person.advisor.firstName,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontFamily: displayFont,
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                        Text(body, style: const TextStyle(fontSize: 12.5)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                '${step.index + 1}/${TutorialStep.values.length}',
                style: const TextStyle(fontSize: 11),
              ),
              Expanded(
                child: Wrap(
                  alignment: WrapAlignment.end,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 4,
                  children: [
                    TextButton(
                      style: small,
                      onPressed: onSkip,
                      child: Text(l.tutorialSkip),
                    ),
                    if (next != null)
                      FilledButton(
                        style: small,
                        onPressed: onNext,
                        child: Text(next),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
