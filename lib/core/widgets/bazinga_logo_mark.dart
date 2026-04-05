import 'package:flutter/material.dart';

/// The Bazinga "B" logo mark — two D-shapes forming a stylised monogram.
/// Fully vector-based; renders crisp at any [size].
class BazingaLogoMark extends StatelessWidget {
  final double size;
  final Color color;

  const BazingaLogoMark({
    super.key,
    this.size = 100,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _LogoPainter(color: color),
    );
  }
}

class _LogoPainter extends CustomPainter {
  final Color color;
  const _LogoPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final w = size.width;
    final h = size.height;

    // Top shape: D facing right — rounded on the right side, square-ish on left
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(0, 0, w * 0.71, h * 0.44),
        topLeft: Radius.circular(h * 0.055),
        bottomLeft: Radius.circular(h * 0.055),
        topRight: Radius.circular(h * 0.22),
        bottomRight: Radius.circular(h * 0.22),
      ),
      paint,
    );

    // Bottom shape: D facing left — rounded on the left side, offset to lower-right
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(w * 0.29, h * 0.56, w * 0.71, h * 0.44),
        topLeft: Radius.circular(h * 0.22),
        bottomLeft: Radius.circular(h * 0.22),
        topRight: Radius.circular(h * 0.055),
        bottomRight: Radius.circular(h * 0.055),
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(_LogoPainter old) => old.color != color;
}
