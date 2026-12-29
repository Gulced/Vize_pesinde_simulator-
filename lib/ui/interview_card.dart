import 'package:flutter/material.dart';

import 'chance.dart';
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
                const SizedBox(height: 8),
                // The officer's words, in a speech bubble.
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: const BoxDecoration(
                    color: Color(0xffe8eef2),
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(16),
                      bottomLeft: Radius.circular(16),
                      bottomRight: Radius.circular(16),
                    ),
                  ),
                  child: Text(
                    game.question!.text.of(v.turkish),
                    style: const TextStyle(
                      fontFamily: displayFont,
                      fontSize: 21,
                      height: 1.3,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                for (final (i, answer) in game.offeredAnswers.indexed)
                  Card(
                    color: panel,
                    child: ListTile(
                      leading: ExcludeSemantics(
                        child: CircleAvatar(
                          radius: 15,
                          backgroundColor: navy,
                          foregroundColor: panel,
                          child: Text(String.fromCharCode(65 + i)),
                        ),
                      ),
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
                const SizedBox(height: 10),
                ChancePanel(game),
                const SizedBox(height: 10),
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
