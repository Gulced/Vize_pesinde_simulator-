import 'package:flutter/material.dart';

import '../engine/difficulty.dart';
import '../l10n/app_localizations.dart';
import 'difficulty_text.dart';
import 'portrait.dart';
import 'theme.dart';

typedef CreatorResult = ({
  String name,
  Map<String, int> look,
  Map<String, int> traits,
  Difficulty difficulty,
});

const traitPoints = 6;
const traitMax = 4;

/// Optional customisation; the start button works immediately.
class CharacterCreator extends StatefulWidget {
  const CharacterCreator({
    super.key,
    required this.name,
    required this.look,
    required this.traits,
  });
  final String name;
  final Map<String, int> look, traits;

  @override
  State<CharacterCreator> createState() => _CharacterCreatorState();
}

class _CharacterCreatorState extends State<CharacterCreator> {
  late final name = TextEditingController(text: widget.name);
  late final look = Map.of(widget.look);
  late final traits = Map.of(widget.traits);
  Difficulty difficulty = Difficulty.balanced;

  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }

  Widget _stepper(
    String label,
    String value,
    VoidCallback? less,
    VoidCallback? more,
  ) => Row(
    children: [
      Expanded(child: Text(label)),
      IconButton(
        tooltip: '$label −',
        onPressed: less,
        icon: const Icon(Icons.chevron_left),
      ),
      SizedBox(width: 36, child: Text(value, textAlign: TextAlign.center)),
      IconButton(
        tooltip: '$label +',
        onPressed: more,
        icon: const Icon(Icons.chevron_right),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final spent = traits.values.fold(0, (a, b) => a + b);
    final labels = {
      'skin': l.lookSkin,
      'hair': l.lookHair,
      'hairColor': l.lookHairColor,
      'facial': l.lookFacial,
      'eyes': l.lookEyes,
      'glasses': l.lookGlasses,
      'outfit': l.lookOutfit,
      'build': l.lookBuild,
    };
    final skills = {
      'organisation': (l.organisation, l.organisationHint),
      'communication': (l.communication, l.communicationHint),
      'stamina': (l.stamina, l.staminaHint),
    };
    return Scaffold(
      appBar: AppBar(title: Text(l.createCharacter)),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: FilledButton(
            onPressed: () {
              final typed = name.text.trim();
              Navigator.pop<CreatorResult>(context, (
                name: typed.isEmpty ? widget.name : typed,
                look: look,
                traits: traits,
                difficulty: difficulty,
              ));
            },
            child: Text(l.startCareer),
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Center(child: Portrait(look, size: 160, label: name.text)),
              const SizedBox(height: 12),
              TextField(
                controller: name,
                maxLength: 24,
                decoration: InputDecoration(labelText: l.characterName),
              ),
              sectionTitle(l.difficulty),
              SegmentedButton<Difficulty>(
                showSelectedIcon: false,
                segments: [
                  for (final d in Difficulty.values)
                    ButtonSegment(value: d, label: Text(difficultyName(l, d))),
                ],
                selected: {difficulty},
                onSelectionChanged: (picked) =>
                    setState(() => difficulty = picked.first),
              ),
              const SizedBox(height: 6),
              Text(
                difficultyHint(l, difficulty),
                style: const TextStyle(color: muted),
              ),
              sectionTitle(l.appearance),
              for (final MapEntry(:key, :value) in lookOptions.entries)
                _stepper(
                  labels[key]!,
                  '${look[key]! + 1}/$value',
                  () => setState(() => look[key] = (look[key]! - 1) % value),
                  () => setState(() => look[key] = (look[key]! + 1) % value),
                ),
              sectionTitle(
                '${l.skills} · ${l.pointsLeft(traitPoints - spent)}',
              ),
              for (final MapEntry(:key, :value) in skills.entries) ...[
                _stepper(
                  value.$1,
                  '${traits[key]}',
                  traits[key]! > 0
                      ? () => setState(() => traits[key] = traits[key]! - 1)
                      : null,
                  spent < traitPoints && traits[key]! < traitMax
                      ? () => setState(() => traits[key] = traits[key]! + 1)
                      : null,
                ),
                Text(value.$2, style: const TextStyle(color: muted)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
