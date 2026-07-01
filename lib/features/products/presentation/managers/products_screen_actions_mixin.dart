import 'package:NexGard/features/products/domain/entities/product_entity.dart';
import 'package:NexGard/features/products/presentation/view/product_detail_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

mixin ProductsScreenActionsMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  void onBack() => Get.back();

  void onProductTap(ProductEntity product) {
    Get.to(() => ProductDetailScreen(productId: product.id));
  }
}
