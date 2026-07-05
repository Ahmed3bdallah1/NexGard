import 'package:flutter/material.dart';

class ScannerOverlayPainter extends CustomPainter {
  const ScannerOverlayPainter({
    required this.rect,
    required this.borderColor,
    this.borderWidth = 2,
    this.borderRadius = 16,
    this.overlayColor,
  });

  final Rect rect;
  final Color borderColor;
  final double borderWidth;
  final double borderRadius;
  final Color? overlayColor;

  @override
  void paint(Canvas canvas, Size size) {
    final backgroundPath = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height));

    final cutoutRRect = RRect.fromRectAndRadius(
      rect,
      Radius.circular(borderRadius),
    );
    final cutoutPath = Path()..addRRect(cutoutRRect);

    final overlayPath = Path.combine(
      PathOperation.difference,
      backgroundPath,
      cutoutPath,
    );

    canvas.drawPath(
      overlayPath,
      Paint()..color = overlayColor ?? Colors.black.withAlpha(153),
    );

    canvas.drawRRect(
      cutoutRRect,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = borderWidth,
    );
  }

  @override
  bool shouldRepaint(covariant ScannerOverlayPainter oldDelegate) {
    return rect != oldDelegate.rect ||
        borderColor != oldDelegate.borderColor ||
        borderWidth != oldDelegate.borderWidth ||
        borderRadius != oldDelegate.borderRadius ||
        overlayColor != oldDelegate.overlayColor;
  }
}
