import 'package:NexGard/config/app_assets.dart';
import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/products/presentation/managers/product_detail_screen_actions_mixin.dart';
import 'package:NexGard/features/products/presentation/managers/products_provider.dart';
import 'package:NexGard/features/products/presentation/view/widgets/product_benefits_card.dart';
import 'package:NexGard/features/products/presentation/view/widgets/product_profile_info_card.dart';
import 'package:NexGard/features/products/presentation/view/widgets/products_screen_header.dart';
import 'package:NexGard/helper/riverpod.dart';
import 'package:NexGard/ui/shared_widgets/chat_fab.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:NexGard/ui/shared_widgets/product_image.dart';
import 'package:NexGard/ui/shared_widgets/shimmer_effect.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ProductDetailScreen extends ConsumerStatefulWidget {
  const ProductDetailScreen({
    super.key,
    required this.productId,
  });

  final String productId;

  @override
  ConsumerState<ProductDetailScreen> createState() =>
      _ProductDetailScreenState();
}

class _ProductDetailScreenState extends ConsumerState<ProductDetailScreen>
    with ProductDetailScreenActionsMixin<ProductDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final productAsync = ref.watch(productDetailProvider(widget.productId));
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: bottomInset + 12),
        child: ChatFab(onTap: () {}),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: SafeArea(
        child: Column(
          children: [
            ProductsScreenHeader(
              title: 'Product Details',
              onBack: onBack,
            ),
            Expanded(
              child: productAsync.customWhen(
                ref: ref,
                refreshable: productDetailProvider(widget.productId).future,
                loading: () => const _ProductDetailShimmer(),
                data: (product) {
                  final imageUrl = product.displayImageUrl;

                  return RefreshIndicator(
                    color: AppColor.primary,
                    backgroundColor: const Color(0xFF1A2B4A),
                    onRefresh: () async => ref.invalidate(
                      productDetailProvider(widget.productId),
                    ),
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding:
                          EdgeInsets.fromLTRB(20, 24, 20, bottomInset + 88),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          ProductImage(
                            imageUrl: imageUrl,
                            height: 220,
                            width: double.infinity,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          const Gap(20),
                          CustomFilledButton(
                            height: 54,
                            radius: 12,
                            isValid: true,
                            onPressed: onScanPack,
                            widget: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SvgPicture.asset(
                                  AppAssets.scan,
                                  width: 22,
                                  height: 22,
                                  colorFilter: const ColorFilter.mode(
                                    Colors.white,
                                    BlendMode.srcIn,
                                  ),
                                ),
                                const Gap(10),
                                Text(
                                  'Scan Pack'.tr,
                                  style: AppFont.font16W600NearlyWhite.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Gap(20),
                          ProductProfileInfoCard(product: product),
                          const Gap(16),
                          ProductBenefitsCard(
                            benefits: product.sortedBenefits,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductDetailShimmer extends StatelessWidget {
  const _ProductDetailShimmer();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 88),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ShimmerEffect(
            enable: true,
            child: Container(
              height: 220,
              decoration: BoxDecoration(
                color: const Color(0xFF1A2B4A),
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          const Gap(20),
          ShimmerEffect(
            enable: true,
            child: Container(
              height: 54,
              decoration: BoxDecoration(
                color: const Color(0xFF1A2B4A),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const Gap(20),
          ShimmerEffect(
            enable: true,
            child: Container(
              height: 220,
              decoration: BoxDecoration(
                color: const Color(0xFF1A2B4A),
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
