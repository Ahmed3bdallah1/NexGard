import 'redeem_code_entity.dart';
import 'redemption_socket_entity.dart';

class RedeemRewardResultEntity {
  const RedeemRewardResultEntity({
    required this.redemptionId,
    required this.redeemCode,
    required this.walletBalance,
    required this.pointsDeducted,
    required this.pointsPending,
    this.socket,
  });

  final String redemptionId;
  final RedeemCodeEntity redeemCode;
  final int walletBalance;
  final bool pointsDeducted;
  final int pointsPending;
  final RedemptionSocketEntity? socket;

  factory RedeemRewardResultEntity.fromJson(Map<String, dynamic> json) {
    final socketJson = json['socket'];
    return RedeemRewardResultEntity(
      redemptionId: json['redemptionId']?.toString() ?? '',
      redeemCode: RedeemCodeEntity.fromJson(
        Map<String, dynamic>.from(json['redeemCode'] as Map? ?? {}),
      ),
      walletBalance: _parseInt(json['walletBalance']) ?? 0,
      pointsDeducted: json['pointsDeducted'] == true,
      pointsPending: _parseInt(json['pointsPending']) ?? 0,
      socket: socketJson is Map
          ? RedemptionSocketEntity.fromJson(
              Map<String, dynamic>.from(socketJson),
            )
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'redemptionId': redemptionId,
        'redeemCode': redeemCode.toJson(),
        'walletBalance': walletBalance,
        'pointsDeducted': pointsDeducted,
        'pointsPending': pointsPending,
        if (socket != null) 'socket': socket!.toJson(),
      };

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }
}
