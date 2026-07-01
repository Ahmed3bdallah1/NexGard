import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/complete_scan_input.dart';
import '../../domain/entities/fetch_scan_history_params.dart';
import '../../domain/entities/scan_complete_entity.dart';
import '../../domain/entities/scan_history_page_entity.dart';
import '../../domain/entities/scan_validate_entity.dart';
import '../../domain/repositories/scans_repo.dart';
import '../data_source/scans_data_source.dart';

class ScansRepoImpl implements ScansRepo {
  ScansRepoImpl(this.dataSource);

  final ScansDataSource dataSource;

  @override
  Future<Either<Failure, ScanValidateEntity>> validateScan(String code) async {
    try {
      final res = await dataSource.validateScan(code);
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, ScanCompleteEntity>> completeScan(
    CompleteScanInput input,
  ) async {
    try {
      final res = await dataSource.completeScan(input);
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, ScanHistoryPageEntity>> getScanHistory(
    FetchScanHistoryParams params,
  ) async {
    try {
      final res = await dataSource.getScanHistory(
        page: params.page,
        limit: params.limit,
      );
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  Failure _mapError(Object e) {
    if (e is DioException) return ServerFailure.fromDioError(e);
    return GeneralError(e);
  }
}
