import 'scan_product_summary_entity.dart';

class ScanValidateEntity {
  const ScanValidateEntity({
    required this.code,
    required this.qrStatus,
    required this.pointsValue,
    required this.canScan,
    this.reason,
    this.product,
  });

  final String code;
  final String qrStatus;
  final int pointsValue;
  final bool canScan;
  final String? reason;
  final ScanProductSummaryEntity? product;

  bool get isUsed => qrStatus == 'USED' || !canScan;

  factory ScanValidateEntity.fromJson(Map<String, dynamic> json) {
    final productJson = json['product'];
    return ScanValidateEntity(
      code: json['code']?.toString() ?? '',
      qrStatus: json['qrStatus']?.toString() ?? '',
      pointsValue: _parseInt(json['pointsValue']) ?? 0,
      canScan: json['canScan'] as bool? ?? false,
      reason: json['reason']?.toString(),
      product: productJson is Map<String, dynamic>
          ? ScanProductSummaryEntity.fromJson(productJson)
          : productJson != null
              ? ScanProductSummaryEntity.fromJson(
                  Map<String, dynamic>.from(productJson),
                )
              : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'code': code,
        'qrStatus': qrStatus,
        'pointsValue': pointsValue,
        'canScan': canScan,
        'reason': reason,
        'product': product?.toJson(),
      };

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }
}
