import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../helper/responsive.dart';

abstract class ShimmerColors {
  static const Color base = Color(0xFF142038);
  static const Color highlight = Color(0xFF2A4166);
  static const Color placeholder = Color(0xFF1A2B4A);

  static const LinearGradient gradient = LinearGradient(
    colors: [
      base,
      highlight,
      base,
    ],
    stops: [
      0.35,
      0.5,
      0.65,
    ],
  );
}

class ShimmerEffect extends StatelessWidget {
  const ShimmerEffect({super.key, required this.child, required this.enable});

  final Widget child;
  final bool enable;

  @override
  Widget build(BuildContext context) {
    responsiveInit(context);
    if (!enable) return child;
    return Shimmer(
      gradient: ShimmerColors.gradient,
      child: child,
    );
  }
}
