class RewardRedemptionEntity {
  const RewardRedemptionEntity({
    required this.id,
    required this.rewardId,
    this.clinicId,
    required this.status,
    required this.pointsSpent,
    this.expiresAt,
    this.requestedAt,
  });

  final String id;
  final String rewardId;
  final String? clinicId;
  final String status;
  final int pointsSpent;
  final String? expiresAt;
  final String? requestedAt;

  factory RewardRedemptionEntity.fromJson(Map<String, dynamic> json) {
    return RewardRedemptionEntity(
      id: json['id']?.toString() ?? '',
      rewardId: json['rewardId']?.toString() ?? '',
      clinicId: json['clinicId']?.toString(),
      status: json['status']?.toString() ?? '',
      pointsSpent: _parseInt(json['pointsSpent']) ?? 0,
      expiresAt: json['expiresAt']?.toString(),
      requestedAt: json['requestedAt']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'rewardId': rewardId,
        'clinicId': clinicId,
        'status': status,
        'pointsSpent': pointsSpent,
        'expiresAt': expiresAt,
        'requestedAt': requestedAt,
      };

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }
}
