import 'package:flutter/material.dart';

import 'portrait.dart';
import 'scene.dart';
import 'theme.dart';
import 'view_context.dart';

/// The counter: a fictional officer, one question at a time.
class InterviewCard extends StatelessWidget {
  const InterviewCard(this.v, {super.key, required this.onAnswer});
  final ViewContext v;
  final void Function(String answerId) onAnswer;

  // A fixed, neutral figure; no look is tied to any country.
  static const _officer = {
    'skin': 2,
    'hair': 1,
    'hairColor': 5,
    'eyes': 1,
    'glasses': 2,
    'outfit': 8,
  };

  @override
  Widget build(BuildContext context) {
    final l = v.l;
    final game = v.game;
    final interview = game.state.interview!;
    final guided = game.rules.index == 0;
    return Container(
      width: double.infinity,
      decoration: card(panel, radius: 18, by: 4),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            alignment: Alignment.bottomCenter,
            children: [
              const SceneArt(SceneKind.counter, height: 170),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 9),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Portrait(_officer, size: 128, bare: true, label: l.officer),
                    Portrait(
                      game.state.look,
                      mood: v.mood == Mood.calm || v.mood == Mood.happy
                          ? Mood.thinking
                          : v.mood,
                      size: 112,
                      bare: true,
                      label: game.state.characterName,
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.questionNumber(
                    interview.answers.length + 1,
                    interview.questions.length,
                  ),
                  style: const TextStyle(color: teal, fontSize: 12),
                ),
                const SizedBox(height: 6),
                Text(
                  game.question!.text.of(v.turkish),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                for (final answer in game.offeredAnswers)
                  Card(
                    color: panel,
                    child: ListTile(
                      title: Text(answer.text.of(v.turkish)),
                      subtitle:
                          guided && answer.holds != null && !answer.holds!(game)
                          ? Text(
                              l.contradicts,
                              style: const TextStyle(color: warn),
                            )
                          : null,
                      enabled: !v.locked,
                      onTap: v.locked ? null : () => onAnswer(answer.id),
                    ),
                  ),
                Text(
                  l.interviewNote,
                  style: const TextStyle(color: muted, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
