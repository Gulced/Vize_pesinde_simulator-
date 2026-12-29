import 'package:flutter/material.dart';

import 'doodle_icon.dart';
import '../engine/trip.dart';
import 'paper.dart';
import 'scene.dart';
import 'theme.dart';
import 'view_context.dart';

/// Picks dates, length, flight and bed for the approved route.
class TripPlanner extends StatefulWidget {
  const TripPlanner(this.v, {super.key, required this.onBook});
  final ViewContext v;
  final void Function(TripPlan plan) onBook;

  @override
  State<TripPlanner> createState() => _TripPlannerState();
}

class _TripPlannerState extends State<TripPlanner> {
  var departure = Departure.mid;
  var length = 3;
  var flight = Flight.direct;
  var stay = Stay.hostel;

  Widget choice<T>(
    String label,
    List<(T, String)> options,
    T selected,
    void Function(T) pick,
  ) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: muted)),
        const SizedBox(height: 4),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final (value, text) in options)
              ChoiceChip(
                label: Text(text),
                selected: value == selected,
                onSelected: (_) => setState(() => pick(value)),
              ),
          ],
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final v = widget.v;
    final l = v.l;
    final game = v.game;
    final plan = TripPlan(
      departure: departure,
      length: length,
      flight: flight,
      stay: stay,
    );
    final String? problem = game.state.leave < length
        ? l.needLeave(length)
        : stay == Stay.friend && game.state.friend < 75
        ? l.needFriend
        : game.state.balance < game.tripPrice(plan)
        ? l.needMoney
        : null;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: card(panel, radius: 18, by: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: card(navy, radius: 12, by: 3),
            child: Row(
              children: [
                const DoodleIcon(Doodle.plane, size: 36, fill: butter),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l.planTrip(game.route.city(v.turkish)),
                    style: const TextStyle(
                      fontFamily: displayFont,
                      fontSize: 21,
                      fontWeight: FontWeight.w700,
                      color: ink,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          choice(
            l.departure,
            [for (final d in Departure.values) (d, l.inDays(d.inDays))],
            departure,
            (d) => departure = d,
          ),
          choice(
            l.tripLength,
            [for (final n in tripLengths) (n, l.dayCount(n))],
            length,
            (n) => length = n,
          ),
          choice(
            l.flight,
            [(Flight.direct, l.direct), (Flight.connecting, l.connecting)],
            flight,
            (f) => flight = f,
          ),
          choice(
            l.stay,
            [
              (Stay.hostel, l.hostel),
              (Stay.hotel, l.hotel),
              (Stay.friend, l.friendsHome),
            ],
            stay,
            (s) => stay = s,
          ),
          const Divider(color: Color(0x553a2a14)),
          Text(
            l.tripCost(game.tripPrice(plan), length),
            style: const TextStyle(
              fontFamily: typeFont,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (problem != null)
            Text(problem, style: const TextStyle(color: warn)),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: v.locked || !game.canBook(plan)
                ? null
                : () => widget.onBook(plan),
            icon: const DoodleIcon(Doodle.plane, color: Colors.white),
            label: Text(l.book),
          ),
          const SizedBox(height: 8),
          Text(l.tripNote, style: const TextStyle(color: muted, fontSize: 12)),
        ],
      ),
    );
  }
}

/// One moment of the trip and the ways to meet it.
class TripCard extends StatelessWidget {
  const TripCard(this.v, {super.key, required this.onTake});
  final ViewContext v;
  final void Function(String choiceId) onTake;

  @override
  Widget build(BuildContext context) {
    final l = v.l;
    final game = v.game;
    final moment = game.moment!;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: card(panel, radius: 18, by: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Pinned(
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: card(Colors.white, radius: 4, by: 4),
              child: SceneArt(
                const [
                  SceneKind.arrival,
                  SceneKind.day,
                  SceneKind.departure,
                ][game.state.trip!.moment],
                seed:
                    v.routes.routes.indexWhere((r) => r.id == game.route.id) +
                    1,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '${game.route.city(v.turkish)} · '
            '${l.momentNumber(game.state.trip!.moment + 1, 3)}',
            style: const TextStyle(color: teal, fontSize: 12),
          ),
          const SizedBox(height: 6),
          Text(
            moment.text.of(v.turkish),
            style: const TextStyle(
              fontFamily: displayFont,
              fontSize: 21,
              height: 1.3,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          for (final choice in moment.choices)
            Card(
              color: panel,
              child: ListTile(
                title: Text(choice.text.of(v.turkish)),
                subtitle: EffectTags(choice.effects),
                enabled: !v.locked && game.canTake(choice.id),
                onTap: !v.locked && game.canTake(choice.id)
                    ? () => onTake(choice.id)
                    : null,
              ),
            ),
        ],
      ),
    );
  }
}
