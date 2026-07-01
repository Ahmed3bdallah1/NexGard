import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../main.dart';
import '../../domain/entities/fetch_products_params.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/entities/products_page_entity.dart';
import '../../domain/use_case/products_use_cases.dart';

final productsProvider =
    FutureProvider.autoDispose<ProductsPageEntity>((ref) async {
  final result = await getIt<FetchProductsUseCase>().call(
    const FetchProductsParams(),
  );
  return result.fold((failure) => throw failure, (data) => data);
});

final productDetailProvider = FutureProvider.autoDispose
    .family<ProductEntity, String>((ref, productId) async {
  final result = await getIt<FetchProductDetailUseCase>().call(productId);
  return result.fold((failure) => throw failure, (data) => data);
});
