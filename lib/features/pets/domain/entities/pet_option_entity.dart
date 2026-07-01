class PetOptionEntity {
  const PetOptionEntity({
    required this.value,
    required this.label,
  });

  final String value;
  final String label;

  factory PetOptionEntity.fromJson(Map<String, dynamic> json) {
    return PetOptionEntity(
      value: json['value']?.toString() ?? '',
      label: json['label']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'value': value,
        'label': label,
      };
}
