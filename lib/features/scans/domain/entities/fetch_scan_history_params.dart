class FetchScanHistoryParams {
  const FetchScanHistoryParams({
    this.page = 1,
    this.limit = 20,
  });

  final int page;
  final int limit;
}
