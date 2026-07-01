class ScanHistoryPurchaseDetailEntity {
  const ScanHistoryPurchaseDetailEntity({
    required this.id,
    this.sourceType,
    this.clinicId,
    this.clinicName,
    this.doctorId,
    this.doctorName,
    this.storeId,
    this.storeName,
    this.location,
    this.latitude,
    this.longitude,
    this.purchaseDate,
    this.invoiceImage,
    this.invoiceNumber,
    this.notes,
  });

  final String id;
  final String? sourceType;
  final String? clinicId;
  final String? clinicName;
  final String? doctorId;
  final String? doctorName;
  final String? storeId;
  final String? storeName;
  final String? location;
  final double? latitude;
  final double? longitude;
  final String? purchaseDate;
  final String? invoiceImage;
  final String? invoiceNumber;
  final String? notes;

  factory ScanHistoryPurchaseDetailEntity.fromJson(Map<String, dynamic> json) {
    return ScanHistoryPurchaseDetailEntity(
      id: json['id']?.toString() ?? '',
      sourceType: json['sourceType']?.toString(),
      clinicId: json['clinicId']?.toString(),
      clinicName: json['clinicName']?.toString(),
      doctorId: json['doctorId']?.toString(),
      doctorName: json['doctorName']?.toString(),
      storeId: json['storeId']?.toString(),
      storeName: json['storeName']?.toString(),
      location: json['location']?.toString(),
      latitude: _parseDouble(json['latitude']),
      longitude: _parseDouble(json['longitude']),
      purchaseDate: json['purchaseDate']?.toString(),
      invoiceImage: json['invoiceImage']?.toString(),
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
        'latitude': latitude,
        'longitude': longitude,
        'purchaseDate': purchaseDate,
        'invoiceImage': invoiceImage,
        'invoiceNumber': invoiceNumber,
        'notes': notes,
      };

  static double? _parseDouble(dynamic value) {
    if (value == null) return null;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString());
  }
}
