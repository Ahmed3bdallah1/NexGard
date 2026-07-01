class RedeemedRewardSummaryEntity {
  const RedeemedRewardSummaryEntity({
    required this.id,
    required this.title,
    required this.requiredPoints,
  });

  final String id;
  final String title;
  final int requiredPoints;

  factory RedeemedRewardSummaryEntity.fromJson(Map<String, dynamic> json) {
    return RedeemedRewardSummaryEntity(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      requiredPoints: _parseInt(json['requiredPoints']) ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'requiredPoints': requiredPoints,
      };

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }
}
