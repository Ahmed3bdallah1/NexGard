import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/products/presentation/managers/products_provider.dart';
import 'package:NexGard/features/products/presentation/managers/products_screen_actions_mixin.dart';
import 'package:NexGard/features/products/presentation/view/widgets/product_list_item_card.dart';
import 'package:NexGard/features/products/presentation/view/widgets/products_screen_header.dart';
import 'package:NexGard/helper/riverpod.dart';
import 'package:NexGard/ui/shared_widgets/chat_fab.dart';
import 'package:NexGard/ui/shared_widgets/shimmer_effect.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ProductsScreen extends ConsumerStatefulWidget {
  const ProductsScreen({super.key});

  @override
  ConsumerState<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends ConsumerState<ProductsScreen>
    with ProductsScreenActionsMixin<ProductsScreen> {
  @override
  Widget build(BuildContext context) {
    final productsAsync = ref.watch(productsProvider);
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
              title: 'Products',
              onBack: onBack,
            ),
            Expanded(
              child: productsAsync.customWhen(
                ref: ref,
                refreshable: productsProvider.future,
                loading: () => const _ProductsListShimmer(),
                data: (page) {
                  if (page.products.isEmpty) {
                    return Center(
                      child: Text(
                        'No products found'.tr,
                        style: AppFont.font14W500Grey2.copyWith(
                          color: Colors.white.withAlpha(179),
                        ),
                      ),
                    );
                  }

                  return RefreshIndicator(
                    color: AppColor.primary,
                    backgroundColor: const Color(0xFF1A2B4A),
                    onRefresh: () async => ref.invalidate(productsProvider),
                    child: ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding:
                          EdgeInsets.fromLTRB(20, 24, 20, bottomInset + 88),
                      itemCount: page.products.length,
                      separatorBuilder: (_, __) => const Gap(12),
                      itemBuilder: (context, index) {
                        final product = page.products[index];
                        return ProductListItemCard(
                          product: product,
                          onTap: () => onProductTap(product),
                        );
                      },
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

class _ProductsListShimmer extends StatelessWidget {
  const _ProductsListShimmer();

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return ListView.separated(
      padding: EdgeInsets.fromLTRB(20, 24, 20, bottomInset + 88),
      itemCount: 4,
      separatorBuilder: (_, __) => const Gap(12),
      itemBuilder: (context, index) {
        return ShimmerEffect(
          enable: true,
          child: Container(
            height: 96,
            decoration: BoxDecoration(
              color: const Color(0xFF1A2B4A),
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        );
      },
    );
  }
}
