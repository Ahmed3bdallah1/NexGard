import 'scan_product_summary_entity.dart';

class ScanPurchaseDetailEntity {
  const ScanPurchaseDetailEntity({
    required this.id,
    required this.sourceType,
    this.clinicId,
    this.clinicName,
    this.doctorId,
    this.doctorName,
    this.storeId,
    this.storeName,
    this.location,
    this.purchaseDate,
    this.invoiceNumber,
    this.notes,
  });

  final String id;
  final String sourceType;
  final String? clinicId;
  final String? clinicName;
  final String? doctorId;
  final String? doctorName;
  final String? storeId;
  final String? storeName;
  final String? location;
  final String? purchaseDate;
  final String? invoiceNumber;
  final String? notes;

  factory ScanPurchaseDetailEntity.fromJson(Map<String, dynamic> json) {
    return ScanPurchaseDetailEntity(
      id: json['id']?.toString() ?? '',
      sourceType: json['sourceType']?.toString() ?? '',
      clinicId: json['clinicId']?.toString(),
      clinicName: json['clinicName']?.toString(),
      doctorId: json['doctorId']?.toString(),
      doctorName: json['doctorName']?.toString(),
      storeId: json['storeId']?.toString(),
      storeName: json['storeName']?.toString(),
      location: json['location']?.toString(),
      purchaseDate: json['purchaseDate']?.toString(),
      invoiceNumber: json['invoiceNumber']?.toString(),
      notes: json['notes']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'sourceType': sourceType,
        'clinicId': clinicId,
        'clinicName': clinicName,
        'doctorId': doctorId,
        'doctorName': doctorName,
        'storeId': storeId,
        'storeName': storeName,
        'location': location,
        'purchaseDate': purchaseDate,
        'invoiceNumber': invoiceNumber,
        'notes': notes,
      };
}

class ScanRecordEntity {
  const ScanRecordEntity({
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
  final ScanPurchaseDetailEntity? purchaseDetail;

  factory ScanRecordEntity.fromJson(Map<String, dynamic> json) {
    final productJson = json['product'];
    final purchaseJson = json['purchaseDetail'];
    return ScanRecordEntity(
      id: json['id']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      scannedAt: json['scannedAt']?.toString(),
      approvedAt: json['approvedAt']?.toString(),
      earnedPoints: _parseInt(json['earnedPoints']) ?? 0,
      product: productJson is Map<String, dynamic>
          ? ScanProductSummaryEntity.fromJson(productJson)
          : productJson != null
              ? ScanProductSummaryEntity.fromJson(
                  Map<String, dynamic>.from(productJson),
                )
              : null,
      purchaseDetail: purchaseJson is Map<String, dynamic>
          ? ScanPurchaseDetailEntity.fromJson(purchaseJson)
          : purchaseJson != null
              ? ScanPurchaseDetailEntity.fromJson(
                  Map<String, dynamic>.from(purchaseJson),
                )
              : null,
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

class ScanCompleteEntity {
  const ScanCompleteEntity({
    required this.earnedPoints,
    required this.walletBalance,
    this.product,
    this.scan,
  });

  final int earnedPoints;
  final int walletBalance;
  final ScanProductSummaryEntity? product;
  final ScanRecordEntity? scan;

  factory ScanCompleteEntity.fromJson(Map<String, dynamic> json) {
    final productJson = json['product'];
    final scanJson = json['scan'];
    return ScanCompleteEntity(
      earnedPoints: _parseInt(json['earnedPoints']) ?? 0,
      walletBalance: _parseInt(json['walletBalance']) ?? 0,
      product: productJson is Map<String, dynamic>
          ? ScanProductSummaryEntity.fromJson(productJson)
          : productJson != null
              ? ScanProductSummaryEntity.fromJson(
                  Map<String, dynamic>.from(productJson),
                )
              : null,
      scan: scanJson is Map<String, dynamic>
          ? ScanRecordEntity.fromJson(scanJson)
          : scanJson != null
              ? ScanRecordEntity.fromJson(
                  Map<String, dynamic>.from(scanJson),
                )
              : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'earnedPoints': earnedPoints,
        'walletBalance': walletBalance,
        'product': product?.toJson(),
        'scan': scan?.toJson(),
      };

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }
}
