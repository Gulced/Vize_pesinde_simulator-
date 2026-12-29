import 'package:flutter/material.dart';

import '../engine/characters.dart';
import '../engine/difficulty.dart';
import '../engine/game.dart';
import '../engine/routes.dart';
import 'chance.dart';
import '../l10n/app_localizations.dart';
import 'portrait.dart';
import 'theme.dart';
import 'money.dart';

/// Five people to choose from, each on their own colour of card.
class CharacterPicker extends StatelessWidget {
  const CharacterPicker(
    this.people, {
    super.key,
    required this.turkish,
    required this.route,
  });
  final RouteDefinition route;

  /// The chance with a complete file at the start, on the balanced level.
  int startChance(CharacterDefinition person) => GameEngine(
    GameState()
      ..balance = Difficulty.balanced.startingBalance(person.balance)
      ..monthlyIncome = person.income
      ..monthlyExpenses = person.expenses
      ..employment = person.employment
      ..startJob(person.years * 12),
    route,
  ).chanceFor(score: 100);
  final List<CharacterDefinition> people;
  final bool turkish;

  static const colors = [lime, coral, sky, butter, lilac];

  /// How tight the start is, judged only by savings.
  static int strain(CharacterDefinition p) => p.balance >= 2000
      ? 1
      : p.balance >= 1600
      ? 2
      : 3;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Dialog(
      insetPadding: const EdgeInsets.all(14),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l.characterSelect,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: displayFont,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 14),
              LayoutBuilder(
                builder: (context, box) {
                  final columns = box.maxWidth >= 460 ? 3 : 2;
                  final width = (box.maxWidth - (columns - 1) * 12) / columns;
                  return Wrap(
                    spacing: 12,
                    runSpacing: 14,
                    children: [
                      for (final (i, person) in people.indexed)
                        SizedBox(
                          width: width,
                          child: _card(context, l, person, colors[i % 5]),
                        ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(l.cancel),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _card(
    BuildContext context,
    AppLocalizations l,
    CharacterDefinition person,
    Color color,
  ) => GestureDetector(
    onTap: () => Navigator.pop(context, person),
    child: Container(
      decoration: card(panel),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  person.name,
                  style: const TextStyle(
                    fontFamily: displayFont,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '${person.profession(turkish)} · ${person.home(turkish)}',
                  maxLines: 2,
                  style: const TextStyle(fontSize: 13),
                ),
              ],
            ),
          ),
          LayoutBuilder(
            builder: (context, box) => Portrait(
              person.look,
              size: box.maxWidth,
              bare: true,
              label: person.name,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            // No fill of its own, so the card keeps its rounded edge.
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: panelDark, width: 1.6)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${l.visaChance}: ${l.withFullFile(startChance(person))}',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: chanceColor(startChance(person)),
                  ),
                ),
                Text(
                  '${l.startStrain} ${'◆' * strain(person)}${'◇' * (3 - strain(person))}',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '${l.incomeLabel}: ${euro(l, person.income)} · ${l.expensesLabel}: ${euro(l, person.expenses)}',
                  style: const TextStyle(fontSize: 12, color: muted),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
