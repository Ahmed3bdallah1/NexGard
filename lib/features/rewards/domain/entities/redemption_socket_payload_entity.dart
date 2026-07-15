class RedemptionSocketPayloadEntity {
  const RedemptionSocketPayloadEntity({
    this.userId,
    this.clinicId,
    this.code,
    this.status,
    this.pointsDeducted,
    this.pointsCharged,
    this.pointsPending,
    this.walletBalance,
    this.redemptionId,
    this.redeemCode,
  });

  final String? userId;
  final String? clinicId;
  final String? code;
  final String? status;
  final bool? pointsDeducted;
  final int? pointsCharged;
  final int? pointsPending;
  final int? walletBalance;
  final String? redemptionId;
  final String? redeemCode;

  String? get effectiveCode {
    final c = code?.trim();
    if (c != null && c.isNotEmpty) return c;
    final rc = redeemCode?.trim();
    if (rc != null && rc.isNotEmpty) return rc;
    return null;
  }

  factory RedemptionSocketPayloadEntity.fromJson(Map<String, dynamic> json) {
    final redeemCodeJson = json['redeemCode'];
    final redemptionJson = json['redemption'];

    String? nestedCode;
    if (redeemCodeJson is Map) {
      nestedCode = redeemCodeJson['code']?.toString();
    }

    String? nestedRedemptionId;
    if (redemptionJson is Map) {
      nestedRedemptionId = redemptionJson['id']?.toString();
    }

    return RedemptionSocketPayloadEntity(
      userId: json['userId']?.toString(),
      clinicId: json['clinicId']?.toString(),
      code: json['code']?.toString() ?? nestedCode,
      status: json['status']?.toString() ??
          (redeemCodeJson is Map
              ? redeemCodeJson['status']?.toString()
              : null) ??
          (redemptionJson is Map
              ? redemptionJson['status']?.toString()
              : null),
      pointsDeducted: json['pointsDeducted'] is bool
          ? json['pointsDeducted'] as bool
          : null,
      pointsCharged: _parseInt(json['pointsCharged']),
      pointsPending: _parseInt(json['pointsPending']),
      walletBalance: _parseInt(json['walletBalance']),
      redemptionId:
          json['redemptionId']?.toString() ?? nestedRedemptionId,
      redeemCode: nestedCode,
    );
  }

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }
}
