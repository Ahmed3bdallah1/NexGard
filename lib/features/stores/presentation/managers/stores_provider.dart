import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../main.dart';
import '../../domain/entities/fetch_stores_params.dart';
import '../../domain/entities/stores_page_entity.dart';
import '../../domain/use_case/stores_use_cases.dart';

final storesProvider =
    FutureProvider.autoDispose<StoresPageEntity>((ref) async {
  final result = await getIt<FetchStoresUseCase>().call(
    const FetchStoresParams(),
  );
  return result.fold((failure) => throw failure, (data) => data);
});
