import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../main.dart';
import '../../domain/entities/fetch_scan_history_params.dart';
import '../../domain/entities/scan_history_page_entity.dart';
import '../../domain/use_case/scans_use_cases.dart';

final scanHistoryProvider =
    FutureProvider.autoDispose<ScanHistoryPageEntity>((ref) async {
  final result = await getIt<FetchScanHistoryUseCase>().call(
    const FetchScanHistoryParams(),
  );
  return result.fold((failure) => throw failure, (data) => data);
});
