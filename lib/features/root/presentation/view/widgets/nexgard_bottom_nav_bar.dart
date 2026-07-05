import 'package:NexGard/config/app_assets.dart';
import 'package:NexGard/config/app_font.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class NexGardNavItemData {
  const NexGardNavItemData({
    required this.label,
    required this.iconOutlined,
    required this.iconFilled,
    this.isCenterAction = false,
  });

  const NexGardNavItemData.centerScan()
      : label = '',
        iconOutlined = '',
        iconFilled = '',
        isCenterAction = true;

  final String label;
  final String iconOutlined;
  final String iconFilled;
  final bool isCenterAction;
}

class NexGardBottomNavBar extends StatelessWidget {
  const NexGardBottomNavBar({
    super.key,
    required this.selectedTabIndex,
    required this.onTabSelected,
    required this.onScanTap,
    required this.items,
    this.barHeight = 72,
    this.backgroundColor = const Color(0xFF0B1528),
    this.activeColor = AppColor.primary,
    this.inactiveColor = const Color(0xFF9098B4),
    this.barTopRadius = 24,
    this.centerButtonSize = 56,
    this.centerButtonLift = 22,
    this.iconSize = 24,
    this.horizontalPadding = 8,
  });

  final int selectedTabIndex;
  final ValueChanged<int> onTabSelected;
  final VoidCallback onScanTap;
  final List<NexGardNavItemData> items;

  final double barHeight;
  final Color backgroundColor;
  final Color activeColor;
  final Color inactiveColor;
  final double barTopRadius;
  final double centerButtonSize;
  final double centerButtonLift;
  final double iconSize;
  final double horizontalPadding;

  static const int _centerVisualIndex = 2;

  int? _tabIndexForVisualIndex(int visualIndex) {
    if (visualIndex == _centerVisualIndex) return null;
    if (visualIndex < _centerVisualIndex) return visualIndex;
    return visualIndex - 1;
  }

  bool _isSelected(int visualIndex) {
    final tabIndex = _tabIndexForVisualIndex(visualIndex);
    return tabIndex != null && tabIndex == selectedTabIndex;
  }

  @override
  Widget build(BuildContext context) {
    final bottomSafe = MediaQuery.paddingOf(context).bottom;
    final totalHeight = barHeight + bottomSafe + centerButtonLift;

    return SizedBox(
      height: totalHeight,
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: barHeight + bottomSafe,
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(barTopRadius),
                ),
              ),
              padding: EdgeInsets.only(
                left: horizontalPadding,
                right: horizontalPadding,
                top: 10,
                bottom: bottomSafe,
              ),
              child: Row(
                children: List.generate(items.length, (visualIndex) {
                  final item = items[visualIndex];
                  if (item.isCenterAction) {
                    return Expanded(
                      child: SizedBox(height: centerButtonSize),
                    );
                  }

                  return Expanded(
                    child: _NavTabItem(
                      item: item,
                      isSelected: _isSelected(visualIndex),
                      activeColor: activeColor,
                      inactiveColor: inactiveColor,
                      iconSize: iconSize,
                      onTap: () {
                        final tabIndex = _tabIndexForVisualIndex(visualIndex);
                        if (tabIndex != null) onTabSelected(tabIndex);
                      },
                    ),
                  );
                }),
              ),
            ),
          ),
          Positioned(
            top: 0,
            child: _ScanCenterButton(
              size: centerButtonSize,
              onTap: onScanTap,
            ),
          ),
        ],
      ),
    );
  }
}

class _NavTabItem extends StatelessWidget {
  const _NavTabItem({
    required this.item,
    required this.isSelected,
    required this.activeColor,
    required this.inactiveColor,
    required this.iconSize,
    required this.onTap,
  });

  final NexGardNavItemData item;
  final bool isSelected;
  final Color activeColor;
  final Color inactiveColor;
  final double iconSize;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final labelStyle = AppFont.font10w400White.copyWith(
      color: isSelected ? activeColor : inactiveColor,
      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
      height: 1.2,
    );

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        splashFactory: InkRipple.splashFactory,
        splashColor: inactiveColor.withAlpha(26),
        highlightColor: inactiveColor.withAlpha(13),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                transitionBuilder: (child, animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: ScaleTransition(
                      scale: Tween<double>(begin: 0.85, end: 1).animate(
                        CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeOut,
                        ),
                      ),
                      child: child,
                    ),
                  );
                },
                child: SvgPicture.asset(
                  isSelected ? item.iconFilled : item.iconOutlined,
                  key: ValueKey<bool>(isSelected),
                  width: iconSize,
                  height: iconSize,
                ),
              ),
              const Gap(6),
              Text(
                item.label,
                style: labelStyle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ScanCenterButton extends StatelessWidget {
  const _ScanCenterButton({
    required this.size,
    required this.onTap,
  });

  final double size;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          splashFactory: InkRipple.splashFactory,
          splashColor: Colors.white.withAlpha(51),
          highlightColor: Colors.white.withAlpha(26),
          child: Ink(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColor.primary,
              boxShadow: [
                BoxShadow(
                  color: AppColor.primary.withAlpha(51),
                  blurRadius: 3,
                  spreadRadius: 6,
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: SvgPicture.asset(
                AppAssets.scan,
                width: 20,
                height: 20,
                colorFilter: const ColorFilter.mode(
                  Colors.white,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
