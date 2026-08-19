import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../config/app_color.dart';

class ReloadButton extends StatelessWidget {
  const ReloadButton({
    super.key,
    this.onTap,
    this.size = 18,
    this.color = AppColor.backGroundColor,
    this.icon = FontAwesomeIcons.rotateRight,
  });

  final Function()? onTap;
  final double size;
  final FaIconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final buttonSize = size + 22;
    return Material(
      color: AppColor.primary,
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: buttonSize,
          height: buttonSize,
          child: FaIcon(
            icon,
            size: size,
            color: color,
          ),
        ),
      ),
    );
  }
}
