class DoctorEntity {
  const DoctorEntity({
    required this.id,
    required this.name,
    required this.clinicId,
    this.phone,
    this.email,
    this.specialization,
  });

  final String id;
  final String name;
  final String clinicId;
  final String? phone;
  final String? email;
  final String? specialization;

  String get displayLabel {
    final spec = specialization?.trim();
    if (spec != null && spec.isNotEmpty) {
      return '$name — $spec';
    }
    return name;
  }

  factory DoctorEntity.fromJson(Map<String, dynamic> json) {
    return DoctorEntity(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      clinicId: json['clinicId']?.toString() ?? '',
      phone: json['phone']?.toString(),
      email: json['email']?.toString(),
      specialization: json['specialization']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'clinicId': clinicId,
        'phone': phone,
        'email': email,
        'specialization': specialization,
      };
}
