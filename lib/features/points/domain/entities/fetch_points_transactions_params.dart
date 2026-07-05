class FetchPointsTransactionsParams {
  const FetchPointsTransactionsParams({
    this.page = 1,
    this.limit = 20,
    this.type,
    this.order = 'desc',
  });

  final int page;
  final int limit;
  final String? type;
  final String order;

  Map<String, dynamic> toQuery() {
    final query = <String, dynamic>{
      'page': page,
      'limit': limit,
      'order': order,
    };
    if (type != null && type!.trim().isNotEmpty) {
      query['type'] = type;
    }
    return query;
  }
}
