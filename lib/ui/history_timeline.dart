import 'package:flutter/material.dart';

import '../engine/game.dart';
import 'theme.dart';
import 'view_context.dart';

/// What happened lately, newest first, as stops along a line.
class HistoryTimeline extends StatefulWidget {
  const HistoryTimeline(this.v, {super.key});
  final ViewContext v;

  static const short = 8, most = 60;

  @override
  State<HistoryTimeline> createState() => _HistoryTimelineState();
}

class _HistoryTimelineState extends State<HistoryTimeline> {
  bool all = false;

  @override
  Widget build(BuildContext context) {
    final v = widget.v;
    final entries = v.game.state.history.reversed
        .take(HistoryTimeline.most)
        .toList();
    if (entries.isEmpty) return Text(v.l.none);
    final shown = all ? entries : entries.take(HistoryTimeline.short).toList();
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 6),
      decoration: card(panel, radius: 18),
      child: Column(
        children: [
          for (final (i, e) in shown.indexed)
            TimelineRow(
              e,
              day: '${v.l.day} ${e.day}',
              text: v.history(e),
              last: i == shown.length - 1,
            ),
          if (shown.length < entries.length)
            TextButton(
              onPressed: () => setState(() => all = true),
              child: Text(v.l.showAll(entries.length)),
            ),
        ],
      ),
    );
  }
}

const _air = Color(0xff3f6fc4), _rose = Color(0xffa4506b);
const _violet = Color(0xff7457c9);

/// The picture and colour that tell an entry's kind at a glance. A key is the
/// kind, sometimes followed by details after a colon.
(IconData, Color) _kind(String key) => switch (key.split(':').first) {
  'approved' => (Icons.verified_rounded, good),
  'rejected' || 'appealLost' => (Icons.close_rounded, bad),
  'moreDocuments' => (Icons.note_add_rounded, warn),
  'appeal' => (Icons.gavel_rounded, warn),
  'paper' => (Icons.description_rounded, teal),
  'visa' => (Icons.badge_rounded, teal),
  'trip' || 'moment' || 'journey' || 'booking' => (Icons.flight_rounded, _air),
  'overtime' || 'manager' || 'warning' => (Icons.work_rounded, _violet),
  'raise' => (Icons.trending_up_rounded, good),
  'income' || 'support' => (Icons.savings_rounded, accent),
  'rest' => (Icons.bedtime_rounded, _air),
  'talk' => (Icons.chat_bubble_rounded, _rose),
  'event' || 'followup' => (Icons.bolt_rounded, _rose),
  _ => (Icons.star_rounded, accent),
};

class TimelineRow extends StatelessWidget {
  const TimelineRow(
    this.entry, {
    super.key,
    required this.day,
    required this.text,
    required this.last,
  });
  final HistoryEntry entry;
  final String day, text;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = _kind(entry.key);
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: color.withValues(alpha: .18),
                ),
                child: Icon(icon, size: 19, color: color),
              ),
              if (!last) Expanded(child: Container(width: 2, color: panelDark)),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(text, style: const TextStyle(height: 1.3)),
                  Text(day, style: const TextStyle(color: muted, fontSize: 12)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
