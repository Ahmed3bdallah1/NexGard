import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/gen/assets.gen.dart';
import 'package:NexGard/helper/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import '../../core/service/auth_service.dart';
import 'custom_image_circle.dart';

class ScaffoldBackGround extends StatelessWidget {
  final String title;
  final Widget child;
  final bool isRoot;
  final void Function()? onBackTap;

  const ScaffoldBackGround({
    super.key,
    required this.title,
    required this.child,
    this.isRoot = false,
    this.onBackTap,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
              top: -550,
              left: -280,
              child: Transform.rotate(
                angle: -.4,
                child: Container(
                  height: 800,
                  width: 800,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColor.primaryWhite2.withAlpha(40),
                  ),
                ),
              )),
          SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Padding(
              padding:
                  EdgeInsets.only(top: MediaQuery.of(context).padding.top + 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      spacing: 16,
                      children: [
                        isRoot
                            ? SizedBox(width: 40)
                            : IconButton(
                                icon: Icon(Icons.arrow_back),
                                color: AppColor.white,
                                onPressed: onBackTap ?? () => Get.back(),
                              ),
                        Text(title, style: AppFont.font20W600White),
                      ],
                    ),
                  ),
                  Expanded(child: child),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

class ScaffoldSliversBackGround extends StatelessWidget {
  final List<Widget> slivers;
  final Widget? appBar;
  final Widget? divider;
  final ScrollController? controller;
  final EdgeInsetsGeometry? padding;
  final bool enablePadding;
  final bool hideAppBar;
  final bool showAppBarSwitcher;
  final bool hideSearchBar;
  final Future<void> Function()? onRefresh;

  const ScaffoldSliversBackGround({
    super.key,
    required this.slivers,
    this.appBar,
    this.divider,
    this.padding,
    this.controller,
    this.hideAppBar = false,
    this.enablePadding = false,
    this.showAppBarSwitcher = false,
    this.hideSearchBar = false,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
              top: -550,
              left: -280,
              child: Transform.rotate(
                angle: -.4,
                child: Container(
                  height: 800,
                  width: 800,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColor.primaryWhite2.withAlpha(40),
                  ),
                ),
              )),
          SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Padding(
              padding: enablePadding == true
                  ? padding ?? EdgeInsetsGeometry.zero
                  : EdgeInsetsGeometry.zero,
              child: RefreshIndicator(
                onRefresh: onRefresh ?? () async {},
                color: AppColor.backGroundColor,
                child: CustomScrollView(
                  controller: controller,
                  slivers: [
                    if (!hideAppBar) appBar ?? GeneralAppBar(),
                    ...slivers,
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class GeneralAppBar extends ConsumerWidget {
  const GeneralAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userProvider);
    
    return SliverAppBar(
      backgroundColor: Colors.transparent,
      leadingWidth: 70,
      leading: Padding(
        padding: const EdgeInsetsDirectional.only(start: 14),
        child: CustomImageCircle(
          image: user?.avatarUrl ?? Assets.base.personal.path,
          radius: 24,
        ),
      ),
      title: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 3,
        children: [
          Text("Welcome back!".tr, style: AppFont.font16W600NearlyWhite),
          Text(
            user?.fullName ?? "Guest",
            style: AppFont.font12W600White.copyWith(
              fontSize: 14,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: Icon(
            Icons.notifications_active_outlined,
            size: 24.h,
            color: Colors.white,
          ),
          onPressed: () => Get.to((){}),
        ),
        IconButton(
          icon: Icon(
            Icons.support_agent,
            size: 24.h,
            color: Colors.white,
          ),
          onPressed: () {},
        ),
      ],
    );
  }
}
