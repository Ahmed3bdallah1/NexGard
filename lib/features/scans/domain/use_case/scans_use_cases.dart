import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/use_cases/use_case.dart';
import '../entities/complete_scan_input.dart';
import '../entities/fetch_scan_history_params.dart';
import '../entities/scan_complete_entity.dart';
import '../entities/scan_history_page_entity.dart';
import '../entities/scan_validate_entity.dart';
import '../repositories/scans_repo.dart';

class ValidateScanUseCase extends UseCaseParam<ScanValidateEntity, String> {
  ValidateScanUseCase(this.repo);

  final ScansRepo repo;

  @override
  Future<Either<Failure, ScanValidateEntity>> call(String code) {
    return repo.validateScan(code);
  }
}

class CompleteScanUseCase
    extends UseCaseParam<ScanCompleteEntity, CompleteScanInput> {
  CompleteScanUseCase(this.repo);

  final ScansRepo repo;

  @override
  Future<Either<Failure, ScanCompleteEntity>> call(CompleteScanInput param) {
    return repo.completeScan(param);
  }
}

class FetchScanHistoryUseCase
    extends UseCaseParam<ScanHistoryPageEntity, FetchScanHistoryParams> {
  FetchScanHistoryUseCase(this.repo);

  final ScansRepo repo;

  @override
  Future<Either<Failure, ScanHistoryPageEntity>> call(
    FetchScanHistoryParams param,
  ) {
    return repo.getScanHistory(param);
  }
}
