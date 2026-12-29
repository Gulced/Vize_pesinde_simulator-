import 'package:flutter/material.dart';

import '../doodle_icon.dart';
import '../theme.dart';
import '../money.dart';
import '../../l10n/app_localizations.dart';

/// One game counter. A change floats up beside it and fades.
class StatChip extends StatefulWidget {
  const StatChip({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.color = sky,
    this.gauge = false,
    this.risingIsBad = false,
    this.money = false,
  });

  /// Whether the value is an amount of money.
  final bool money;
  final String label;
  final int value;
  final Doodle icon;
  final Color color;

  /// Draws a 0 to 100 bar under the number.
  final bool gauge, risingIsBad;

  @override
  State<StatChip> createState() => _StatChipState();
}

class _StatChipState extends State<StatChip>
    with SingleTickerProviderStateMixin {
  late final controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..value = 1;
  int delta = 0;

  @override
  void didUpdateWidget(StatChip old) {
    super.didUpdateWidget(old);
    if (old.value == widget.value) return;
    delta = widget.value - old.value;
    if (!MediaQuery.disableAnimationsOf(context)) controller.forward(from: 0);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final helpful = (delta > 0) != widget.risingIsBad;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(3, 6, 3, 6),
          decoration: card(widget.color, radius: 12, by: 2.5),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DoodleIcon(widget.icon, size: 22, fill: panel),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  widget.money
                      ? euro(AppLocalizations.of(context)!, widget.value)
                      : '${widget.value}',
                  style: const TextStyle(
                    fontFamily: numberFont,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(widget.label, style: const TextStyle(fontSize: 10)),
              ),
              const SizedBox(height: 3),
              // Every chip keeps room for a gauge, so the row stays level.
              Container(
                width: 40,
                height: 6,
                decoration: widget.gauge
                    ? BoxDecoration(
                        color: panel,
                        border: Border.all(color: ink, width: 1),
                      )
                    : null,
                alignment: Alignment.centerLeft,
                child: widget.gauge
                    ? FractionallySizedBox(
                        widthFactor: (widget.value / 100).clamp(0, 1),
                        heightFactor: 1,
                        child: const ColoredBox(color: ink),
                      )
                    : null,
              ),
            ],
          ),
        ),
        Positioned(
          right: -2,
          top: -10,
          child: AnimatedBuilder(
            animation: controller,
            builder: (context, _) => controller.isCompleted
                ? const SizedBox()
                : Transform.translate(
                    offset: Offset(0, -16 * controller.value),
                    child: Opacity(
                      opacity: 1 - controller.value * controller.value,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: card(panel, radius: 8, by: 1),
                        child: Text(
                          widget.money
                              ? euro(
                                  AppLocalizations.of(context)!,
                                  delta,
                                  signed: true,
                                )
                              : delta > 0
                              ? '+$delta'
                              : '−${-delta}',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w900,
                            color: helpful ? good : bad,
                          ),
                        ),
                      ),
                    ),
                  ),
          ),
        ),
      ],
    );
  }
}
