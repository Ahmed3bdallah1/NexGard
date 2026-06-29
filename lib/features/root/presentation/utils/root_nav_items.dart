import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../view/widgets/team_up_bottom_nav_bar.dart';

List<NavBarItemData> buildRootNavBarItems() {
  return [
    NavBarItemData(
      label: 'Home'.tr,
      icon: Icons.home_outlined,
      iconSelected: Icons.home_rounded,
    ),
    NavBarItemData(
      label: 'Bookings'.tr,
      icon: Icons.event_available_outlined,
      iconSelected: Icons.event_available,
    ),
    NavBarItemData(
      label: 'My records'.tr,
      icon: Icons.folder_outlined,
      iconSelected: Icons.folder_rounded,
    ),
    NavBarItemData(
      label: 'Profile'.tr,
      icon: Icons.person_outline_rounded,
      iconSelected: Icons.person_rounded,
    ),
  ];
}
