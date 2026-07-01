import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/use_cases/use_case.dart';
import '../entities/clinics_page_entity.dart';
import '../entities/doctors_page_entity.dart';
import '../repositories/clinics_repo.dart';

class FetchClinicsUseCase extends UseCaseNoParam<ClinicsPageEntity> {
  FetchClinicsUseCase(this.repo);

  final ClinicsRepo repo;

  @override
  Future<Either<Failure, ClinicsPageEntity>> call() {
    return repo.getClinics();
  }
}

class FetchDoctorsUseCase extends UseCaseParam<DoctorsPageEntity, String> {
  FetchDoctorsUseCase(this.repo);

  final ClinicsRepo repo;

  @override
  Future<Either<Failure, DoctorsPageEntity>> call(String clinicId) {
    return repo.getDoctors(clinicId: clinicId);
  }
}
