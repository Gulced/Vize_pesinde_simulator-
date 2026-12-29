import 'package:flutter/material.dart';

import 'portrait.dart';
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
    'outfit': 4,
  };

  @override
  Widget build(BuildContext context) {
    final l = v.l;
    final game = v.game;
    final interview = game.state.interview!;
    final guided = game.rules.index == 0;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: panelDark,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: teal),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xff274b57), Color(0xff172632)],
              ),
              border: Border(bottom: BorderSide(color: gold, width: 8)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Portrait(_officer, size: 96, label: l.officer),
                Portrait(
                  game.state.look,
                  mood: v.mood,
                  size: 80,
                  label: game.state.characterName,
                ),
              ],
            ),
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
