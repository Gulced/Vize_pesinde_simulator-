import 'package:flutter/material.dart';

import '../engine/game.dart';
import '../l10n/app_localizations.dart';
import 'route_flag.dart';
import 'theme.dart';
import 'view_context.dart';

String visaName(AppLocalizations l, VisaType type) => switch (type) {
  VisaType.tourist => l.visaTourist,
  VisaType.business => l.visaBusiness,
  VisaType.family => l.visaFamily,
  VisaType.study => l.visaStudy,
};

/// Picks why the applicant is going; the list of papers follows.
class VisaTypeCard extends StatelessWidget {
  const VisaTypeCard(this.game, {super.key, required this.onChoose});
  final GameEngine game;

  /// Null while nothing may change.
  final ValueChanged<VisaType>? onChoose;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final s = game.state;
    final fixed = s.appointmentDay != null || s.applied || s.appealDay != null;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: card(panel),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.visaType,
            style: const TextStyle(
              fontFamily: displayFont,
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final type in VisaType.values)
                ChoiceChip(
                  label: Text(visaName(l, type)),
                  selected: s.visaType == type,
                  onSelected: fixed || onChoose == null
                      ? null
                      : (_) => onChoose!(type),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(switch (s.visaType) {
            VisaType.tourist => l.visaTouristHint,
            VisaType.business => l.visaBusinessHint,
            VisaType.family => l.visaFamilyHint,
            VisaType.study => l.visaStudyHint,
          }, style: const TextStyle(fontSize: 13)),
          if (fixed)
            Text(
              l.visaLocked,
              style: const TextStyle(color: muted, fontSize: 12),
            ),
        ],
      ),
    );
  }
}

/// The ways on after a refusal. Each leads somewhere different.
class CrossroadsCard extends StatelessWidget {
  const CrossroadsCard(
    this.game, {
    super.key,
    required this.onAppeal,
    required this.onRetry,
    required this.onCountry,
  });
  final GameEngine game;
  final VoidCallback? onAppeal, onRetry, onCountry;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    Widget path(
      IconData icon,
      String title,
      String hint,
      VoidCallback? onTap,
    ) => Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Material(
        type: MaterialType.transparency,
        child: Ink(
          decoration: card(onTap == null ? panel : panelDark, by: 2),
          child: ListTile(
            enabled: onTap != null,
            leading: Icon(icon, color: onTap == null ? muted : accent),
            title: Text(title),
            subtitle: Text(hint),
            trailing: const Icon(Icons.chevron_right),
            onTap: onTap,
          ),
        ),
      ),
    );
    final last = game.state.history.lastWhere(
      (e) => e.key == 'rejected',
      orElse: () => game.state.history.last,
    );
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: card(panel, radius: 16, by: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.crossroads,
            style: const TextStyle(
              fontFamily: displayFont,
              fontWeight: FontWeight.w700,
              fontSize: 22,
            ),
          ),
          Text(l.crossroadsBody, style: const TextStyle(color: muted)),
          path(
            Icons.gavel,
            l.pathAppeal,
            l.pathAppealHint(
              game.appealFee,
              GameEngine.appealDays,
              game.chanceFor(score: last.amount.clamp(0, 100)),
            ),
            game.canAppeal ? onAppeal : null,
          ),
          path(Icons.folder_open, l.pathRetry, l.pathRetryHint, onRetry),
          path(Icons.public, l.pathCountry, l.pathCountryHint, onCountry),
        ],
      ),
    );
  }
}

const _milestones = {
  'approved',
  'rejected',
  'moreDocuments',
  'appeal',
  'appealLost',
};

/// The big decisions so far, as one line down the page.
class CareerPath extends StatelessWidget {
  const CareerPath(this.v, {super.key});
  final ViewContext v;

  @override
  Widget build(BuildContext context) {
    final l = v.l;
    final steps = [
      for (final e in v.game.state.history)
        if (_milestones.contains(e.key) ||
            e.key.startsWith('journey:') ||
            e.key.startsWith('trip:') ||
            e.key.startsWith('visa:') ||
            e.key == 'event:job_offer:move')
          e,
    ];
    if (steps.isEmpty) {
      return Text(l.careerPathEmpty, style: const TextStyle(color: muted));
    }
    return Column(
      children: [
        for (final (i, e) in steps.reversed.take(12).indexed)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Column(
                  children: [
                    Icon(
                      Icons.circle,
                      size: 14,
                      color: e.key == 'approved'
                          ? good
                          : e.key == 'rejected' || e.key == 'appealLost'
                          ? bad
                          : accent,
                    ),
                    if (i < steps.length - 1 && i < 11)
                      Expanded(child: Container(width: 2, color: panelDark)),
                  ],
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text('${l.day} ${e.day} · ${v.history(e)}'),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// The passport's visa pages: a round stamp for each visa and entry.
class PassportStamps extends StatelessWidget {
  const PassportStamps(this.v, {super.key});
  final ViewContext v;

  @override
  Widget build(BuildContext context) {
    final l = v.l;
    final stamps = v.game.stamps;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: card(const Color(0xfff3ead2), radius: 14),
      child: stamps.isEmpty
          ? Text(
              l.passportEmpty,
              style: const TextStyle(color: line, fontFamily: typeFont),
            )
          : Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final (i, (id, day, entry)) in stamps.indexed)
                  Transform.rotate(
                    // Stamps never land quite straight.
                    angle: ((i * 37) % 9 - 4) * .04,
                    child: Container(
                      width: 104,
                      height: 104,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: entry
                              ? const Color(0xff1f4e8c)
                              : const Color(0xff9a2f2a),
                          width: 3,
                        ),
                      ),
                      child: FittedBox(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            children: [
                              RouteFlag(id),
                              Text(
                                '${entry ? l.stampEntry : l.stampVisa}\n'
                                '${v.routes.find(id).city(v.turkish)}\n'
                                '${l.day} $day',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: line,
                                  fontFamily: typeFont,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}
