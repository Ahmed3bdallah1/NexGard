import 'package:NexGard/features/products/domain/entities/pagination_entity.dart';

import 'reward_entity.dart';

class RewardsPageEntity {
  const RewardsPageEntity({
    required this.rewards,
    required this.pagination,
  });

  final List<RewardEntity> rewards;
  final PaginationEntity pagination;

  factory RewardsPageEntity.fromJson(Map<String, dynamic> json) {
    return RewardsPageEntity(
      rewards: (json['data'] as List? ?? [])
          .map((e) => RewardEntity.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      pagination: PaginationEntity.fromJson(
        json['pagination'] as Map<String, dynamic>?,
      ),
    );
  }

  Map<String, dynamic> toJson() => {
        'data': rewards.map((e) => e.toJson()).toList(),
        'pagination': pagination.toJson(),
      };
}
