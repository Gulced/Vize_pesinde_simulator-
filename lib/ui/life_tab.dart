import 'package:flutter/material.dart';

import '../engine/game.dart';
import 'charts.dart';
import 'chance.dart';
import 'route_flag.dart';
import 'doodle_icon.dart';
import 'paper.dart';
import 'paths.dart';
import 'difficulty_text.dart';
import 'portrait.dart';
import 'theme.dart';
import 'view_context.dart';
import 'money.dart';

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
        PageBanner(title: l.tabLife),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: card(panel, radius: 14, by: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Portrait(
                    s.look,
                    mood: v.mood,
                    size: 108,
                    label: s.characterName,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.characterName,
                          style: const TextStyle(
                            fontFamily: displayFont,
                            fontSize: 28,
                            height: 1.1,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          '${person.profession(v.turkish)} · ${person.home(v.turkish)}',
                          style: const TextStyle(color: muted),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(height: 22, color: Color(0x553a2a14)),
              for (final field in [
                l.tenureLine(
                  employmentName(l, s.employment),
                  v.game.tenureMonths,
                ),
                '${l.incomeLabel}: ${euro(l, s.monthlyIncome)}',
                '${l.expensesLabel}: ${euro(l, v.game.expenses)}',
                '${l.difficulty}: ${difficultyName(l, s.difficulty)}',
                '${l.approvalsCount}: ${v.game.approvals}',
              ])
                Text(
                  field,
                  style: const TextStyle(fontFamily: typeFont, height: 1.6),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          employmentHint(l, s.employment),
          style: const TextStyle(color: muted),
        ),
        sectionTitle(l.passportPages),
        PassportStamps(v),
        sectionTitle(l.careerPath),
        CareerPath(v),
        sectionTitle(l.chanceByCountry),
        Text(l.chanceByCountryNote, style: const TextStyle(color: muted)),
        for (final route in v.routes.routes)
          () {
            final percent = v.game.toward(route).chanceFor(score: 100);
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  RouteFlag(route.id),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(route.name(v.turkish)),
                        const SizedBox(height: 4),
                        LinearProgressIndicator(
                          value: percent / 100,
                          minHeight: 9,
                          borderRadius: BorderRadius.circular(6),
                          backgroundColor: panelDark,
                          color: chanceColor(percent),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    l.chancePercent(percent),
                    style: const TextStyle(
                      fontFamily: numberFont,
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
            );
          }(),
        sectionTitle(l.skills),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (name, key) in [
              (l.organisation, 'organisation'),
              (l.communication, 'communication'),
              (l.stamina, 'stamina'),
            ])
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: card(panel),
                child: Text(
                  '$name ${s.traits[key]}',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
          ],
        ),
        sectionTitle(l.workAndTies),
        meter(l.performance, s.performance, hint: l.performanceHint),
        meter(l.relationship, s.relationship, hint: l.relationshipHint),
        meter(l.familyTie, s.family, color: gold, hint: l.familyHint),
        meter(l.friendTie, s.friend, color: gold, hint: l.friendHint),
        sectionTitle(l.historyCharts),
        for (final (title, value) in <(String, int Function(Sample))>[
          (l.balance, (s) => s.balance),
          (l.stress, (s) => s.stress),
          (l.documents, (s) => s.readiness),
        ])
          TrendChart(
            title: title,
            money: title == l.balance,
            points: [
              for (final sample in [
                ...s.samples.where((e) => e.day < s.day),
                v.game.today,
              ])
                (sample.day, value(sample)),
            ],
          ),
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
            leading: const DoodleIcon(Doodle.help, fill: mint),
            title: Text(l.helpTitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: v.help,
          ),
        ),
        Card(
          color: panel,
          child: ListTile(
            leading: const Icon(Icons.auto_awesome_outlined, color: gold),
            title: Text(l.whatsNew),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => showDialog<void>(
              context: context,
              builder: (dialog) => AlertDialog(
                title: Text(l.whatsNew),
                content: SingleChildScrollView(child: Text(l.whatsNewBody)),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(dialog),
                    child: Text(l.continueLabel),
                  ),
                ],
              ),
            ),
          ),
        ),
        sectionTitle(l.milestones),
        for (final (text, done) in milestones)
          ListTile(
            dense: true,
            trailing: done ? InkStamp(l.stampReady, color: good) : null,
            leading: DoodleIcon(
              Doodle.trophy,
              fill: done ? butter : null,
              color: done ? ink : muted,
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
