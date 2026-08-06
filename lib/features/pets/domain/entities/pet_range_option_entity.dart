class PetRangeOptionEntity {
  const PetRangeOptionEntity({
    required this.id,
    required this.value,
    required this.label,
    this.labelAr,
    this.min,
    this.max,
    this.sortOrder = 0,
  });

  final String id;
  final String value;
  final String label;
  final String? labelAr;
  final num? min;
  final num? max;
  final int sortOrder;

  String displayLabel({required bool isArabic}) {
    if (isArabic) {
      final ar = labelAr?.trim();
      if (ar != null && ar.isNotEmpty) return ar;
    }
    return label;
  }

  factory PetRangeOptionEntity.fromJson(Map<String, dynamic> json) {
    return PetRangeOptionEntity(
      id: json['id']?.toString() ?? json['value']?.toString() ?? '',
      value: json['value']?.toString() ?? json['id']?.toString() ?? '',
      label: json['label']?.toString() ?? '',
      labelAr: json['labelAr']?.toString(),
      min: _parseNum(json['minKg'] ?? json['minMonths'] ?? json['min']),
      max: _parseNum(json['maxKg'] ?? json['maxMonths'] ?? json['max']),
      sortOrder: _parseInt(json['sortOrder']) ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'value': value,
        'label': label,
        'labelAr': labelAr,
        'min': min,
        'max': max,
        'sortOrder': sortOrder,
      };

  static num? _parseNum(dynamic value) {
    if (value == null) return null;
    if (value is num) return value;
    return num.tryParse(value.toString());
  }

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }
}
