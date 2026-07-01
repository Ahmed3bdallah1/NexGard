import 'scan_history_purchase_detail_entity.dart';
import 'scan_product_summary_entity.dart';

class ScanHistoryItemEntity {
  const ScanHistoryItemEntity({
    required this.id,
    required this.status,
    this.scannedAt,
    this.approvedAt,
    required this.earnedPoints,
    this.product,
    this.purchaseDetail,
  });

  final String id;
  final String status;
  final String? scannedAt;
  final String? approvedAt;
  final int earnedPoints;
  final ScanProductSummaryEntity? product;
  final ScanHistoryPurchaseDetailEntity? purchaseDetail;

  String? get displayDate => scannedAt ?? approvedAt;

  String? get displaySourceName {
    final doctor = purchaseDetail?.doctorName?.trim();
    if (doctor != null && doctor.isNotEmpty) return doctor;

    final clinic = purchaseDetail?.clinicName?.trim();
    if (clinic != null && clinic.isNotEmpty) return clinic;

    final store = purchaseDetail?.storeName?.trim();
    if (store != null && store.isNotEmpty) return store;

    return null;
  }

  factory ScanHistoryItemEntity.fromJson(Map<String, dynamic> json) {
    return ScanHistoryItemEntity(
      id: json['id']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      scannedAt: json['scannedAt']?.toString(),
      approvedAt: json['approvedAt']?.toString(),
      earnedPoints: _parseInt(json['earnedPoints']) ?? 0,
      product: json['product'] == null
          ? null
          : ScanProductSummaryEntity.fromJson(
              Map<String, dynamic>.from(json['product']),
            ),
      purchaseDetail: json['purchaseDetail'] == null
          ? null
          : ScanHistoryPurchaseDetailEntity.fromJson(
              Map<String, dynamic>.from(json['purchaseDetail']),
            ),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'status': status,
        'scannedAt': scannedAt,
        'approvedAt': approvedAt,
        'earnedPoints': earnedPoints,
        'product': product?.toJson(),
        'purchaseDetail': purchaseDetail?.toJson(),
      };

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }
}
