import 'package:NexGard/features/products/domain/entities/pagination_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../main.dart';
import '../../domain/entities/clinics_page_entity.dart';
import '../../domain/entities/doctors_page_entity.dart';
import '../../domain/use_case/clinics_use_cases.dart';

final clinicsProvider =
    FutureProvider.autoDispose<ClinicsPageEntity>((ref) async {
  final result = await getIt<FetchClinicsUseCase>().call();
  return result.fold((failure) => throw failure, (data) => data);
});

final doctorsProvider = FutureProvider.autoDispose
    .family<DoctorsPageEntity, String>((ref, clinicId) async {
  if (clinicId.trim().isEmpty) {
    return const DoctorsPageEntity(
      doctors: [],
      pagination: PaginationEntity(page: 1, limit: 50, total: 0, totalPages: 1),
    );
  }
  final result = await getIt<FetchDoctorsUseCase>().call(clinicId);
  return result.fold((failure) => throw failure, (data) => data);
});
