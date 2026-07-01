import 'redeem_code_entity.dart';
import 'redeemed_reward_summary_entity.dart';
import 'reward_redemption_entity.dart';

class RedeemRewardResultEntity {
  const RedeemRewardResultEntity({
    required this.reward,
    required this.redemption,
    required this.redeemCode,
    required this.walletBalance,
  });

  final RedeemedRewardSummaryEntity reward;
  final RewardRedemptionEntity redemption;
  final RedeemCodeEntity redeemCode;
  final int walletBalance;

  factory RedeemRewardResultEntity.fromJson(Map<String, dynamic> json) {
    return RedeemRewardResultEntity(
      reward: RedeemedRewardSummaryEntity.fromJson(
        Map<String, dynamic>.from(json['reward'] as Map? ?? {}),
      ),
      redemption: RewardRedemptionEntity.fromJson(
        Map<String, dynamic>.from(json['redemption'] as Map? ?? {}),
      ),
      redeemCode: RedeemCodeEntity.fromJson(
        Map<String, dynamic>.from(json['redeemCode'] as Map? ?? {}),
      ),
      walletBalance: _parseInt(json['walletBalance']) ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'reward': reward.toJson(),
        'redemption': redemption.toJson(),
        'redeemCode': redeemCode.toJson(),
        'walletBalance': walletBalance,
      };

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }
}
