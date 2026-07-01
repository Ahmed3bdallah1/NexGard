class RedeemCodeEntity {
  const RedeemCodeEntity({
    required this.id,
    required this.code,
    required this.qrValue,
    required this.status,
    this.expiresAt,
  });

  final String id;
  final String code;
  final String qrValue;
  final String status;
  final String? expiresAt;

  factory RedeemCodeEntity.fromJson(Map<String, dynamic> json) {
    return RedeemCodeEntity(
      id: json['id']?.toString() ?? '',
      code: json['code']?.toString() ?? '',
      qrValue: json['qrValue']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      expiresAt: json['expiresAt']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'code': code,
        'qrValue': qrValue,
        'status': status,
        'expiresAt': expiresAt,
      };
}
