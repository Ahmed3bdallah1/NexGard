import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Slides new routes in from [TextDirection] start (left in LTR, right in RTL).
class SlideFromStartTransition extends CustomTransition {
  @override
  Widget buildTransition(
    BuildContext context,
    Curve? curve,
    Alignment? alignment,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final effectiveCurve = curve ?? Curves.easeOutQuad;
    final primary = CurvedAnimation(parent: animation, curve: effectiveCurve);
    final secondary =
        CurvedAnimation(parent: secondaryAnimation, curve: effectiveCurve);

    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final enterBegin =
        isRtl ? const Offset(1.0, 0.0) : const Offset(-1.0, 0.0);
    final exitEnd =
        isRtl ? const Offset(-1.0, 0.0) : const Offset(1.0, 0.0);

    return SlideTransition(
      position: Tween<Offset>(
        begin: enterBegin,
        end: Offset.zero,
      ).animate(primary),
      child: SlideTransition(
        position: Tween<Offset>(
          begin: Offset.zero,
          end: exitEnd,
        ).animate(secondary),
        child: child,
      ),
    );
  }
}
