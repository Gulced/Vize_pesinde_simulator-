import 'package:flutter/material.dart';

import '../theme.dart';

/// One game counter. A change floats up beside it and fades.
class StatChip extends StatefulWidget {
  const StatChip({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.color = teal,
    this.gauge = false,
    this.risingIsBad = false,
  });
  final String label;
  final int value;
  final IconData icon;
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
          padding: const EdgeInsets.fromLTRB(4, 7, 4, 7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color.lerp(panel, widget.color, .3)!, panelDark],
            ),
            border: Border.all(color: widget.color.withValues(alpha: .55)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 11,
                backgroundColor: widget.color,
                child: Icon(widget.icon, size: 14, color: panelDark),
              ),
              const SizedBox(height: 3),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  '${widget.value}',
                  style: const TextStyle(
                    fontSize: 18,
                    height: 1.15,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  widget.label,
                  style: const TextStyle(fontSize: 10, color: muted),
                ),
              ),
              const SizedBox(height: 3),
              // Every chip keeps room for a gauge, so the row stays level.
              SizedBox(
                width: 40,
                height: 4,
                child: widget.gauge
                    ? LinearProgressIndicator(
                        value: widget.value / 100,
                        color: widget.color,
                        backgroundColor: const Color(0x33ffffff),
                        borderRadius: BorderRadius.circular(3),
                      )
                    : null,
              ),
            ],
          ),
        ),
        Positioned(
          right: 2,
          top: -8,
          child: AnimatedBuilder(
            animation: controller,
            builder: (context, _) => controller.isCompleted
                ? const SizedBox()
                : Transform.translate(
                    offset: Offset(0, -16 * controller.value),
                    child: Opacity(
                      opacity: 1 - controller.value * controller.value,
                      child: Text(
                        delta > 0 ? '+$delta' : '−${-delta}',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                          color: helpful ? good : bad,
                          shadows: const [Shadow(blurRadius: 4)],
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
