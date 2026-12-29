import 'package:flutter/material.dart';

/// A film grade over a drawn scene: a warm lamp from the upper left, night
/// gathering at the edges and a darker foot.
class CinemaLight extends StatelessWidget {
  const CinemaLight({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.passthrough,
    children: [
      child,
      for (final gradient in const <Gradient>[
        RadialGradient(
          center: Alignment(-.55, -.35),
          radius: 1.15,
          colors: [Color(0x22ffb46b), Color(0x33142046), Color(0xb3070a18)],
          stops: [0, .55, 1],
        ),
        LinearGradient(
          begin: Alignment.center,
          end: Alignment.bottomCenter,
          colors: [Color(0x00000000), Color(0x66000000)],
        ),
      ])
        Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(decoration: BoxDecoration(gradient: gradient)),
          ),
        ),
    ],
  );
}
