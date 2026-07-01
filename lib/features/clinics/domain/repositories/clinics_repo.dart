import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/clinics_page_entity.dart';
import '../entities/doctors_page_entity.dart';

abstract class ClinicsRepo {
  Future<Either<Failure, ClinicsPageEntity>> getClinics({
    int page = 1,
    int limit = 50,
  });

  Future<Either<Failure, DoctorsPageEntity>> getDoctors({
    required String clinicId,
    int page = 1,
    int limit = 50,
  });
}
