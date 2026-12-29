import 'package:flutter/material.dart';

import 'theme.dart';

import '../engine/events.dart';
import '../l10n/app_localizations.dart';
import 'paper.dart';

/// The open world event with each choice's immediate effects shown up front.
class EventCard extends StatelessWidget {
  const EventCard({
    super.key,
    required this.event,
    required this.canChoose,
    required this.onChoose,
  });
  final EventDefinition event;
  final bool Function(String choiceId) canChoose;
  final void Function(String choiceId) onChoose;

  static String describe(AppLocalizations l, Effects effects) {
    final labels = {
      'balance': l.balance,
      'energy': l.energy,
      'stress': l.stress,
      'documents': l.documents,
      'relationship': l.relationship,
      'leave': l.leave,
      'appointment': l.appointmentShift,
      'family': l.familyEffect,
      'friend': l.friendEffect,
      'performance': l.performance,
    };
    if (effects.isEmpty) return l.noImmediateEffect;
    return [
      for (final MapEntry(:key, :value) in effects.entries)
        '${labels[key]} ${value > 0 ? '+' : '−'}${value.abs()}',
    ].join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final turkish = Localizations.localeOf(context).languageCode == 'tr';
    return Pinned(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
        decoration: card(const Color(0xfff4e2a8), radius: 6, by: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkStamp(l.eventTag, color: bad),
            const SizedBox(height: 12),
            Text(
              event.title.of(turkish),
              style: const TextStyle(
                fontFamily: displayFont,
                fontSize: 24,
                height: 1.2,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              event.text.of(turkish),
              style: const TextStyle(fontSize: 16.5, height: 1.5),
            ),
            const SizedBox(height: 10),
            for (final choice in event.choices)
              Card(
                color: panel,
                child: ListTile(
                  title: Text(choice.label.of(turkish)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      EffectTags(choice.effects),
                      if (choice.later != null)
                        Text(
                          l.followUpHint,
                          style: const TextStyle(color: warn),
                        ),
                    ],
                  ),
                  enabled: canChoose(choice.id),
                  onTap: canChoose(choice.id)
                      ? () => onChoose(choice.id)
                      : null,
                ),
              ),
            Text(
              l.eventWaiting,
              style: const TextStyle(color: muted, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
