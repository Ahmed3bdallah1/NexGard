import 'purchase_source_type.dart';

class CompleteScanInput {
  const CompleteScanInput({
    required this.code,
    required this.purchaseSourceType,
    this.clinicId,
    this.doctorId,
    this.petId,
    this.purchaseDate,
    this.invoiceNumber,
    this.notes,
    this.storeId,
  });

  final String code;
  final String purchaseSourceType;
  final String? clinicId;
  final String? doctorId;
  final String? petId;
  final String? purchaseDate;
  final String? invoiceNumber;
  final String? notes;
  final String? storeId;

  Map<String, dynamic> toBody() {
    final body = <String, dynamic>{
      'code': code,
      'purchaseSourceType': purchaseSourceType,
    };

    void addIfPresent(String key, String? value) {
      if (value != null && value.trim().isNotEmpty) {
        body[key] = value.trim();
      }
    }

    switch (purchaseSourceType) {
      case PurchaseSourceType.clinic:
        addIfPresent('clinicId', clinicId);
        addIfPresent('doctorId', doctorId);
        addIfPresent('petId', petId);
        addIfPresent('purchaseDate', purchaseDate);
        addIfPresent('invoiceNumber', invoiceNumber);
        addIfPresent('notes', notes);
      case PurchaseSourceType.store:
        addIfPresent('storeId', storeId);
        addIfPresent('purchaseDate', purchaseDate);
      case PurchaseSourceType.online:
        addIfPresent('invoiceNumber', invoiceNumber);
    }

    return body;
  }
}
