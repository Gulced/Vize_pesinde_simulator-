import 'dart:async';

import 'package:flutter/material.dart';

import '../ads.dart';
import '../engine/waits.dart';
import '../l10n/app_localizations.dart';
import 'theme.dart';

String clockText(Duration d) {
  final seconds = (d.inMilliseconds / 1000).ceil();
  String two(int n) => '$n'.padLeft(2, '0');
  return '${two(seconds ~/ 60)}:${two(seconds % 60)}';
}

/// A sealed decision: story time, real time and what a video would take off,
/// each on its own line.
class WaitingCard extends StatefulWidget {
  const WaitingCard(
    this.review, {
    super.key,
    required this.clock,
    required this.ads,
    required this.onBoost,
    this.onPremium,
    required this.onRemind,
    required this.onOpen,
  });
  final Review review;
  final DateTime Function() clock;
  final Ads ads;
  final VoidCallback? onPremium, onBoost, onRemind, onOpen;

  @override
  State<WaitingCard> createState() => _WaitingCardState();
}

class _WaitingCardState extends State<WaitingCard> {
  late final Timer timer;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 1), (_) => setState(() {}));
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final review = widget.review;
    final now = widget.clock();
    final ready = review.ready(now);
    Widget row(String label, String value) => Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: const TextStyle(color: muted)),
          ),
          Text(
            value,
            style: const TextStyle(
              fontFamily: numberFont,
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: card(panel),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            review.appeal ? l.reviewAppealTitle : l.reviewTitle,
            style: const TextStyle(
              fontFamily: displayFont,
              fontWeight: FontWeight.w700,
              fontSize: 22,
            ),
          ),
          if (ready) ...[
            const SizedBox(height: 8),
            Text(l.reviewReady),
            const SizedBox(height: 10),
            FilledButton(onPressed: widget.onOpen, child: Text(l.openEnvelope)),
          ] else ...[
            row(
              l.reviewStory,
              l.reviewStoryDays(
                review.appeal ? Waits.appealDays : Waits.decisionDays,
              ),
            ),
            row(l.reviewReal, clockText(review.remaining(now))),
            const SizedBox(height: 8),
            Text(
              l.reviewNote,
              style: const TextStyle(color: muted, fontSize: 12),
            ),
            if (widget.ads.available && review.canBoost(now)) ...[
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: widget.onBoost,
                icon: const Icon(Icons.play_circle_outline),
                label: Text(
                  widget.ads is PremiumAds
                      ? l.boostPremium(clockText(review.saving(now)))
                      : l.boostAd(clockText(review.saving(now))),
                ),
              ),
              Text(
                l.boostNote(Waits.maxBoosts - review.boosts),
                style: const TextStyle(color: muted, fontSize: 12),
              ),
            ],
            const SizedBox(height: 6),
            TextButton.icon(
              onPressed: review.remind ? null : widget.onRemind,
              icon: const Icon(Icons.notifications_none),
              label: Text(review.remind ? l.reminderSet : l.remindMe),
            ),
            if (widget.onPremium != null)
              TextButton(
                onPressed: widget.onPremium,
                child: Text(l.premiumLink),
              ),
          ],
        ],
      ),
    );
  }
}
