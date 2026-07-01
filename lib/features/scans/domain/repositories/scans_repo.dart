import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/complete_scan_input.dart';
import '../entities/fetch_scan_history_params.dart';
import '../entities/scan_complete_entity.dart';
import '../entities/scan_history_page_entity.dart';
import '../entities/scan_validate_entity.dart';

abstract class ScansRepo {
  Future<Either<Failure, ScanValidateEntity>> validateScan(String code);

  Future<Either<Failure, ScanCompleteEntity>> completeScan(
    CompleteScanInput input,
  );

  Future<Either<Failure, ScanHistoryPageEntity>> getScanHistory(
    FetchScanHistoryParams params,
  );
}
