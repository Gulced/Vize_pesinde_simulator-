import 'package:flutter/material.dart';

/// Drives looping scenery. Holds still when the system asks for less motion.
class Ambient extends StatefulWidget {
  const Ambient({
    super.key,
    required this.builder,
    this.period = const Duration(seconds: 24),
  });

  /// Called with a 0 to 1 phase that wraps around.
  final Widget Function(double phase) builder;
  final Duration period;

  @override
  State<Ambient> createState() => _AmbientState();
}

class _AmbientState extends State<Ambient> with SingleTickerProviderStateMixin {
  late final controller = AnimationController(
    vsync: this,
    duration: widget.period,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      controller
        ..stop()
        ..value = .3;
    } else if (!controller.isAnimating) {
      controller.repeat();
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: AnimatedBuilder(
      animation: controller,
      builder: (context, _) => widget.builder(controller.value),
    ),
  );
}
