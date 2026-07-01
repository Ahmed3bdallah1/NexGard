import 'next_reward_entity.dart';

class PointsWalletEntity {
  const PointsWalletEntity({
    required this.id,
    required this.totalPoints,
    required this.availablePoints,
    required this.redeemedPoints,
    required this.expiredPoints,
    this.nextReward,
    required this.nextRewardPoints,
    required this.pointsToNext,
    required this.progressPercent,
  });

  final String id;
  final int totalPoints;
  final int availablePoints;
  final int redeemedPoints;
  final int expiredPoints;
  final NextRewardEntity? nextReward;
  final int nextRewardPoints;
  final int pointsToNext;
  final int progressPercent;

  double get progressValue =>
      (progressPercent / 100).clamp(0.0, 1.0).toDouble();

  factory PointsWalletEntity.fromJson(Map<String, dynamic> json) {
    final nextRewardJson = json['nextReward'];
    return PointsWalletEntity(
      id: json['id']?.toString() ?? '',
      totalPoints: _parseInt(json['totalPoints']) ?? 0,
      availablePoints: _parseInt(json['availablePoints']) ?? 0,
      redeemedPoints: _parseInt(json['redeemedPoints']) ?? 0,
      expiredPoints: _parseInt(json['expiredPoints']) ?? 0,
      nextReward: nextRewardJson is Map<String, dynamic>
          ? NextRewardEntity.fromJson(nextRewardJson)
          : nextRewardJson != null
              ? NextRewardEntity.fromJson(
                  Map<String, dynamic>.from(nextRewardJson),
                )
              : null,
      nextRewardPoints: _parseInt(json['nextRewardPoints']) ?? 0,
      pointsToNext: _parseInt(json['pointsToNext']) ?? 0,
      progressPercent: _parseInt(json['progressPercent']) ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'totalPoints': totalPoints,
        'availablePoints': availablePoints,
        'redeemedPoints': redeemedPoints,
        'expiredPoints': expiredPoints,
        'nextReward': nextReward?.toJson(),
        'nextRewardPoints': nextRewardPoints,
        'pointsToNext': pointsToNext,
        'progressPercent': progressPercent,
      };

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }
}
