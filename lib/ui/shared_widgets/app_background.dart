import 'package:flutter/material.dart';

class AppBackground extends StatelessWidget {
  const AppBackground({super.key, required this.child});

  static const _backgroundAsset = 'assets/base/app_background.png';

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(_backgroundAsset),
              fit: BoxFit.cover,
            ),
          ),
        ),
        child,
      ],
    );
  }
}
