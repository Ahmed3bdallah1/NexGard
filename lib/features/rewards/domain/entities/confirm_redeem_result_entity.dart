import 'redeem_code_entity.dart';
import 'redemption_socket_entity.dart';

class ConfirmRedeemResultEntity {
  const ConfirmRedeemResultEntity({
    required this.redemptionId,
    required this.redeemCode,
    required this.walletBalance,
    required this.pointsDeducted,
    this.pointsCharged,
    this.socket,
  });

  final String redemptionId;
  final RedeemCodeEntity redeemCode;
  final int walletBalance;
  final bool pointsDeducted;
  final int? pointsCharged;
  final RedemptionSocketEntity? socket;

  factory ConfirmRedeemResultEntity.fromJson(Map<String, dynamic> json) {
    final socketJson = json['socket'];
    return ConfirmRedeemResultEntity(
      redemptionId: json['redemptionId']?.toString() ?? '',
      redeemCode: RedeemCodeEntity.fromJson(
        Map<String, dynamic>.from(json['redeemCode'] as Map? ?? {}),
      ),
      walletBalance: _parseInt(json['walletBalance']) ?? 0,
      pointsDeducted: json['pointsDeducted'] == true,
      pointsCharged: _parseInt(json['pointsCharged']),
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
        'pointsCharged': pointsCharged,
        if (socket != null) 'socket': socket!.toJson(),
      };

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }
}
