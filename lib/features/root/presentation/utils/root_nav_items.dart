import 'package:NexGard/config/app_assets.dart';
import 'package:get/get.dart';

import '../view/widgets/nexgard_bottom_nav_bar.dart';

List<NexGardNavItemData> buildRootNavBarItems() {
  return [
    NexGardNavItemData(
      label: 'Home'.tr,
      iconOutlined: AppAssets.navHomeOutlined,
      iconFilled: AppAssets.navHomeFilled,
    ),
    NexGardNavItemData(
      label: 'My Pets'.tr,
      iconOutlined: AppAssets.navPetOutlined,
      iconFilled: AppAssets.navPetFilled,
    ),
    const NexGardNavItemData.centerScan(),
    NexGardNavItemData(
      label: 'Rewards'.tr,
      iconOutlined: AppAssets.navGiftOutlined,
      iconFilled: AppAssets.navGiftFilled,
    ),
    NexGardNavItemData(
      label: 'More'.tr,
      iconOutlined: AppAssets.navMoreOutlined,
      iconFilled: AppAssets.navMoreFilled,
    ),
  ];
}
