import 'package:flutter/material.dart';

import '../engine/events.dart';
import '../l10n/app_localizations.dart';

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
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xff111d2a),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xffd6ac62)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.eventTag,
            style: const TextStyle(
              color: Color(0xffd6ac62),
              letterSpacing: 2,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            event.title.of(turkish),
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(event.text.of(turkish)),
          const SizedBox(height: 10),
          for (final choice in event.choices)
            Card(
              color: const Color(0xff182638),
              child: ListTile(
                title: Text(choice.label.of(turkish)),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(describe(l, choice.effects)),
                    if (choice.later != null)
                      Text(
                        l.followUpHint,
                        style: const TextStyle(color: Color(0xffe5a24a)),
                      ),
                  ],
                ),
                enabled: canChoose(choice.id),
                onTap: canChoose(choice.id) ? () => onChoose(choice.id) : null,
              ),
            ),
          Text(
            l.eventWaiting,
            style: const TextStyle(color: Color(0xffa5b1c2), fontSize: 12),
          ),
        ],
      ),
    );
  }
}
