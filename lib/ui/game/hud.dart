import 'package:flutter/material.dart';

import '../doodle_icon.dart';
import '../stitched.dart';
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
    this.note,
  });

  /// A plain or wry word on what the number means right now.
  final String? note;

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
        Stitched(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(10, 12, 10, 12),
            decoration: card(widget.color, radius: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DoodleIcon(widget.icon, size: 22, fill: panel),
                      const SizedBox(width: 5),
                      Text(
                        widget.label,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    widget.money
                        ? euro(AppLocalizations.of(context)!, widget.value)
                        : '${widget.value}',
                    style: const TextStyle(
                      fontFamily: numberFont,
                      fontSize: 34,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (widget.gauge)
                  Container(
                    height: 10,
                    margin: const EdgeInsets.only(bottom: 4),
                    decoration: BoxDecoration(
                      color: panel,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.centerLeft,
                    child: FractionallySizedBox(
                      widthFactor: (widget.value / 100).clamp(0, 1),
                      heightFactor: 1,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: accent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                if (widget.note case final note?)
                  Text(
                    note,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 13, height: 1.25),
                  ),
              ],
            ),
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
