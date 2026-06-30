import 'package:NexGard/config/app_font.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class MoreMenuItem extends StatelessWidget {
  const MoreMenuItem({
    super.key,
    required this.title,
    required this.leading,
    required this.onTap,
    this.subtitle,
    this.showDivider = true,
    this.titleColor,
  });

  final String title;
  final String? subtitle;
  final Widget leading;
  final VoidCallback onTap;
  final bool showDivider;
  final Color? titleColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            splashFactory: InkRipple.splashFactory,
            splashColor: Colors.white.withAlpha(20),
            highlightColor: Colors.white.withAlpha(13),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              child: Row(
                children: [
                  leading,
                  const Gap(12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: AppFont.font14W500Grey2.copyWith(
                            color: titleColor ?? Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (subtitle != null) ...[
                          const Gap(4),
                          Text(
                            subtitle!,
                            style: AppFont.font12w500Grey2.copyWith(
                              color: const Color(0xFF9098B4),
                              fontWeight: FontWeight.w400,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 22,
                    color: Colors.white.withAlpha(128),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (showDivider)
          Divider(
            height: 1,
            thickness: 1,
            color: Colors.white.withAlpha(20),
            indent: 66,
          ),
      ],
    );
  }
}

class MoreMenuIcon extends StatelessWidget {
  const MoreMenuIcon({
    super.key,
    required this.child,
    this.backgroundColor,
  });

  final Widget child;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColor.primary.withAlpha(51),
        shape: BoxShape.circle,
      ),
      child: child,
    );
  }
}
