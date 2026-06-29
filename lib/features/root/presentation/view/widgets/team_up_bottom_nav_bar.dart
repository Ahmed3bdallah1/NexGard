import 'package:PetsZone/config/app_font.dart';
import 'package:flutter/material.dart';

import 'nav_bar_painter.dart';

class NavBarItemData {
  const NavBarItemData({
    required this.label,
    required this.icon,
    required this.iconSelected,
  });

  final String label;
  final IconData icon;
  final IconData iconSelected;
}

class TeamUpBottomNavBar extends StatefulWidget {
  const TeamUpBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
    required this.items,
    this.barHeight = 92,
    this.barTopOffset = 17,
    this.backgroundColor = const Color(0xFFFFFCFE),
    this.activeColor = const Color(0xFF0E123E),
    this.inactiveColor = const Color(0xFF999999),
    this.barTopRadius = 12,
    this.dotRadius = 6.5,
    this.dotContainerSize = 34,
    this.horizontalPadding = 16,
    this.itemPadding = const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    this.iconSize = 24,
    this.labelTextStyle,
    this.animationDuration = const Duration(milliseconds: 250),
    this.animationCurve = Curves.easeInOut,
  });

  final int selectedIndex;
  final ValueChanged<int> onTap;
  final List<NavBarItemData> items;

  final double barHeight;
  final double barTopOffset;
  final Color backgroundColor;
  final Color activeColor;
  final Color inactiveColor;
  final double barTopRadius;
  final double dotRadius;
  final double dotContainerSize;
  final double horizontalPadding;
  final EdgeInsetsGeometry itemPadding;
  final double iconSize;
  final TextStyle? labelTextStyle;
  final Duration animationDuration;
  final Curve animationCurve;

  @override
  State<TeamUpBottomNavBar> createState() => _TeamUpBottomNavBarState();
}

class _TeamUpBottomNavBarState extends State<TeamUpBottomNavBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  int _previousIndex = 0;

  @override
  void initState() {
    super.initState();
    _previousIndex = widget.selectedIndex;
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );
    _animation = Tween<double>(
      begin: _previousIndex.toDouble(),
      end: widget.selectedIndex.toDouble(),
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: widget.animationCurve,
    ));
  }

  @override
  void didUpdateWidget(covariant TeamUpBottomNavBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex != widget.selectedIndex) {
      _previousIndex = oldWidget.selectedIndex;
      _animation = Tween<double>(
        begin: _previousIndex.toDouble(),
        end: widget.selectedIndex.toDouble(),
      ).animate(CurvedAnimation(
        parent: _controller,
        curve: widget.animationCurve,
      ));
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double _dotCenterXForIndex(
    double index,
    double width,
    TextDirection direction,
  ) {
    final contentWidth = width - widget.horizontalPadding * 2;
    final itemWidth = contentWidth / widget.items.length;
    final centerX =
        widget.horizontalPadding + itemWidth * index + itemWidth / 2;
    if (direction == TextDirection.rtl) {
      return width - centerX;
    }
    return centerX;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final bottomSafe = MediaQuery.paddingOf(context).bottom;
    final totalHeight = widget.barHeight + bottomSafe;
    final textDirection = Directionality.of(context);
    return SizedBox(
      height: totalHeight,
      width: double.infinity,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, _) {
          final animatedCenterX =
              _dotCenterXForIndex(_animation.value, width, textDirection);
          return Stack(
            clipBehavior: Clip.none,
            children: [
              CustomPaint(
                size: Size(width, totalHeight),
                painter: NavBarPainter(
                  selectedIndex: widget.selectedIndex,
                  itemCount: widget.items.length,
                  backgroundColor: widget.backgroundColor,
                  dotColor: widget.activeColor,
                  barTopRadius: widget.barTopRadius,
                  barTopOffset: widget.barTopOffset,
                  barHeight: widget.barHeight,
                  dotRadius: widget.dotRadius,
                  dotContainerSize: widget.dotContainerSize,
                  horizontalPadding: widget.horizontalPadding,
                  animatedDotCenterX: animatedCenterX,
                  dotCenterY: 17.0,
                  textDirection: textDirection,
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                bottom: bottomSafe,
                child: Padding(
                  padding: EdgeInsets.only(
                    left: widget.horizontalPadding,
                    right: widget.horizontalPadding,
                    top: 14,
                  ),
                  child: Row(
                    children: List.generate(
                      widget.items.length,
                      (index) => _NavItem(
                        item: widget.items[index],
                        isSelected: widget.selectedIndex == index,
                        onTap: () => widget.onTap(index),
                        activeColor: widget.activeColor,
                        inactiveColor: widget.inactiveColor,
                        padding: widget.itemPadding,
                        iconSize: widget.iconSize,
                        labelTextStyle: widget.labelTextStyle,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.item,
    required this.isSelected,
    required this.onTap,
    required this.activeColor,
    required this.inactiveColor,
    required this.padding,
    required this.iconSize,
    this.labelTextStyle,
  });

  static TextStyle _defaultLabelStyle({
    required bool isSelected,
    required Color activeColor,
    required Color inactiveColor,
  }) =>
      AppFont.font14W500Black.copyWith(
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
        color: isSelected ? activeColor : inactiveColor,
        letterSpacing: -0.32,
        height: 19 / 14,
      );

  final NavBarItemData item;
  final bool isSelected;
  final VoidCallback onTap;
  final Color activeColor;
  final Color inactiveColor;
  final EdgeInsetsGeometry padding;
  final double iconSize;
  final TextStyle? labelTextStyle;

  @override
  Widget build(BuildContext context) {
    final baseStyle = labelTextStyle ??
        _defaultLabelStyle(
          isSelected: isSelected,
          activeColor: activeColor,
          inactiveColor: inactiveColor,
        );
    final style = labelTextStyle != null
        ? baseStyle.copyWith(
            color: isSelected ? activeColor : inactiveColor,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          )
        : baseStyle;

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          splashFactory: InkRipple.splashFactory,
          splashColor: inactiveColor.withAlpha(15),
          highlightColor: inactiveColor.withAlpha(10),
          child: Padding(
            padding: padding,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: ScaleTransition(
                        scale: Tween<double>(begin: 0.8, end: 1).animate(
                          CurvedAnimation(
                            parent: animation,
                            curve: Curves.easeOut,
                          ),
                        ),
                        child: child,
                      ),
                    );
                  },
                  child: Icon(
                    key: ValueKey<bool>(isSelected),
                    isSelected ? item.iconSelected : item.icon,
                    size: iconSize,
                    color: isSelected ? activeColor : inactiveColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  item.label,
                  style: style,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
