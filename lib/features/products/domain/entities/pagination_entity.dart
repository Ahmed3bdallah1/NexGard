class PaginationEntity {
  const PaginationEntity({
    required this.page,
    required this.limit,
    required this.total,
    required this.totalPages,
  });

  final int page;
  final int limit;
  final int total;
  final int totalPages;

  factory PaginationEntity.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return const PaginationEntity(
        page: 1,
        limit: 20,
        total: 0,
        totalPages: 1,
      );
    }
    return PaginationEntity(
      page: _parseInt(json['page']) ?? 1,
      limit: _parseInt(json['limit']) ?? 20,
      total: _parseInt(json['total']) ?? 0,
      totalPages: _parseInt(json['totalPages']) ?? 1,
    );
  }

  Map<String, dynamic> toJson() => {
        'page': page,
        'limit': limit,
        'total': total,
        'totalPages': totalPages,
      };

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }
}
