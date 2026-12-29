import 'package:flutter/material.dart';

import 'difficulty_text.dart';
import 'portrait.dart';
import 'about.dart';
import 'theme.dart';
import 'view_context.dart';

/// The person behind the applications: skills, work, ties and milestones.
class LifeTab extends StatelessWidget {
  const LifeTab(this.v, {super.key});
  final ViewContext v;

  static const goalApprovals = 3;

  @override
  Widget build(BuildContext context) {
    final l = v.l;
    final s = v.game.state;
    final person = v.characters.find(s.characterId);
    bool logged(String key) => s.history.any((e) => e.key == key);
    final milestones = [
      (l.goalFirstPaper, s.history.any((e) => e.key.startsWith('paper:'))),
      (l.goalFullFile, v.game.readiness >= 100),
      (l.goalFirstApproval, logged('approved')),
      (l.firstTrip, v.game.trips > 0),
      (l.goalRaise, logged('raise')),
      (l.goalTies, s.family >= 80 && s.friend >= 80),
      (l.goalTraveller(goalApprovals), v.game.approvals >= goalApprovals),
    ];
    return TabList(
      children: [
        Row(
          children: [
            Portrait(s.look, mood: v.mood, size: 110, label: s.characterName),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.characterName,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    '${person.profession(v.turkish)} · ${person.home(v.turkish)}',
                    style: const TextStyle(color: muted),
                  ),
                  Text('${l.incomeLabel}: ${s.monthlyIncome}'),
                  Text('${l.expensesLabel}: ${v.game.expenses}'),
                  Text('${l.difficulty}: ${difficultyName(l, s.difficulty)}'),
                  Text('${l.approvalsCount}: ${v.game.approvals}'),
                ],
              ),
            ),
          ],
        ),
        sectionTitle(l.skills),
        Text(
          '${l.organisation} ${s.traits['organisation']} · ${l.communication} ${s.traits['communication']} · ${l.stamina} ${s.traits['stamina']}',
        ),
        sectionTitle(l.workAndTies),
        meter(l.performance, s.performance, hint: l.performanceHint),
        meter(l.relationship, s.relationship, hint: l.relationshipHint),
        meter(l.familyTie, s.family, color: gold, hint: l.familyHint),
        meter(l.friendTie, s.friend, color: gold, hint: l.friendHint),
        sectionTitle(l.career(v.game.year)),
        Text(l.cityGoal(v.game.cities.length, v.game.cityTarget)),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: (v.game.cities.length / v.game.cityTarget).clamp(0, 1),
          color: teal,
        ),
        const SizedBox(height: 6),
        Text(l.careerNote, style: const TextStyle(color: muted, fontSize: 12)),
        Card(
          color: panel,
          child: ListTile(
            leading: const Icon(Icons.help_outline, color: teal),
            title: Text(l.helpTitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const AboutScreen()),
            ),
          ),
        ),
        sectionTitle(l.milestones),
        for (final (text, done) in milestones)
          ListTile(
            dense: true,
            leading: Icon(
              done ? Icons.emoji_events : Icons.radio_button_unchecked,
              color: done ? gold : muted,
            ),
            title: Text(text),
          ),
        sectionTitle(l.history),
        if (s.history.isEmpty) Text(l.none),
        for (final e in s.history.reversed.take(60))
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text('${l.day} ${e.day}  ·  ${v.history(e)}'),
          ),
      ],
    );
  }
}
