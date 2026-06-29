import 'package:NexGard/features/home/domain/entities/service_entity.dart';
import 'package:NexGard/features/home/domain/use_case/fetch_services_use_case.dart';
import 'package:NexGard/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final servicesProvider =
    FutureProvider.autoDispose<List<ServiceEntity>>((ref) async {
  final result = await getIt<FetchServicesUseCase>().call();
  return result.fold((l) => throw l, (r) => r);
});
