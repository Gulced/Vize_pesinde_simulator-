import 'package:flutter/material.dart';

/// Small vector flags so browsers without emoji fonts still render destinations.
class RouteFlag extends StatelessWidget {
  const RouteFlag(this.id, {super.key});
  final String id;
  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(2),
    child: CustomPaint(size: const Size(30, 20), painter: _FlagPainter(id)),
  );
}

class _FlagPainter extends CustomPainter {
  _FlagPainter(this.id);
  final String id;
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    void rect(Color c, double x, double y, double w, double h) {
      canvas.drawRect(
        Rect.fromLTWH(
          x * size.width,
          y * size.height,
          w * size.width,
          h * size.height,
        ),
        paint..color = c,
      );
    }

    if (id == 'germany') {
      rect(const Color(0xff111111), 0, 0, 1, 1 / 3);
      rect(const Color(0xffd12c32), 0, 1 / 3, 1, 1 / 3);
      rect(const Color(0xffffce42), 0, 2 / 3, 1, 1 / 3);
    } else if (id == 'japan') {
      rect(Colors.white, 0, 0, 1, 1);
      canvas.drawCircle(
        Offset(size.width / 2, size.height / 2),
        size.height * .3,
        paint..color = const Color(0xffbc2341),
      );
    } else if (id == 'canada') {
      rect(Colors.white, 0, 0, 1, 1);
      rect(const Color(0xffd42c34), 0, 0, .25, 1);
      rect(const Color(0xffd42c34), .75, 0, .25, 1);
      final path = Path()
        ..moveTo(.5 * size.width, .15 * size.height)
        ..lineTo(.56 * size.width, .38 * size.height)
        ..lineTo(.67 * size.width, .31 * size.height)
        ..lineTo(.62 * size.width, .52 * size.height)
        ..lineTo(.68 * size.width, .57 * size.height)
        ..lineTo(.53 * size.width, .72 * size.height)
        ..lineTo(.53 * size.width, .86 * size.height)
        ..lineTo(.47 * size.width, .86 * size.height)
        ..lineTo(.47 * size.width, .72 * size.height)
        ..lineTo(.32 * size.width, .57 * size.height)
        ..lineTo(.38 * size.width, .52 * size.height)
        ..lineTo(.33 * size.width, .31 * size.height)
        ..lineTo(.44 * size.width, .38 * size.height)
        ..close();
      canvas.drawPath(path, paint..color = const Color(0xffd42c34));
    } else {
      final left = id == 'france'
          ? const Color(0xff244a9a)
          : const Color(0xff159259);
      rect(left, 0, 0, 1 / 3, 1);
      rect(Colors.white, 1 / 3, 0, 1 / 3, 1);
      rect(const Color(0xffe63a49), 2 / 3, 0, 1 / 3, 1);
    }
  }

  @override
  bool shouldRepaint(covariant _FlagPainter oldDelegate) =>
      oldDelegate.id != id;
}
