import 'package:flutter/material.dart';

/// Paints the bottom nav bar shape: white bar with rounded top corners
/// and a dot above the selected item. [animatedDotCenterX] allows animating the dot.
class NavBarPainter extends CustomPainter {
  NavBarPainter({
    required this.selectedIndex,
    required this.itemCount,
    required this.backgroundColor,
    required this.dotColor,
    this.barTopRadius = 12,
    this.barTopOffset = 17,
    this.barHeight = 90,
    this.dotRadius = 6.5,
    this.dotContainerSize = 34,
    this.horizontalPadding = 16,
    this.animatedDotCenterX,
    this.dotCenterY,
    this.textDirection = TextDirection.ltr,
  });

  final int selectedIndex;
  final int itemCount;
  final Color backgroundColor;
  final Color dotColor;
  final double barTopRadius;
  final double barTopOffset;
  final double? barHeight;
  final double dotRadius;
  final double dotContainerSize;
  final double horizontalPadding;
  final double? animatedDotCenterX;
  final double? dotCenterY;
  final TextDirection textDirection;

  double _computeDotCenterX(double width) {
    final contentWidth = width - horizontalPadding * 2;
    final itemWidth = contentWidth / itemCount;
    final centerX =
        horizontalPadding + itemWidth * selectedIndex + itemWidth / 2;
    if (textDirection == TextDirection.rtl) {
      return width - centerX;
    }
    return centerX;
  }

  double get _effectiveBarHeight => barHeight ?? 92;

  @override
  void paint(Canvas canvas, Size size) {
    final width = size.width;
    final height = size.height;
    final effectiveBar = _effectiveBarHeight;
    final roundedBarHeight = effectiveBar - barTopOffset;

    final barRect = RRect.fromRectAndCorners(
      Rect.fromLTWH(0, barTopOffset, width, roundedBarHeight),
      topLeft: Radius.circular(barTopRadius),
      topRight: Radius.circular(barTopRadius),
      bottomLeft: Radius.zero,
      bottomRight: Radius.zero,
    );
    canvas.drawRRect(barRect, Paint()..color = backgroundColor);

    if (height > effectiveBar) {
      canvas.drawRect(
        Rect.fromLTWH(0, effectiveBar, width, height - effectiveBar),
        Paint()..color = backgroundColor,
      );
    }

    if (selectedIndex >= 0 && selectedIndex < itemCount) {
      final centerX = animatedDotCenterX ?? _computeDotCenterX(width);
      final centerY = dotCenterY ?? 17.0;
      final dotCenter = Offset(centerX, centerY);

      canvas.drawCircle(
        dotCenter,
        dotRadius,
        Paint()..color = dotColor,
      );
    }
  }

  @override
  bool shouldRepaint(covariant NavBarPainter oldDelegate) {
    return oldDelegate.selectedIndex != selectedIndex ||
        oldDelegate.itemCount != itemCount ||
        oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.dotColor != dotColor ||
        oldDelegate._effectiveBarHeight != _effectiveBarHeight ||
        oldDelegate.animatedDotCenterX != animatedDotCenterX ||
        oldDelegate.dotCenterY != dotCenterY ||
        oldDelegate.horizontalPadding != horizontalPadding ||
        oldDelegate.textDirection != textDirection;
  }
}
