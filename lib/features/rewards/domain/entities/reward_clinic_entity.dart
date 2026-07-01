class RewardClinicSummaryEntity {
  const RewardClinicSummaryEntity({
    required this.id,
    required this.name,
    this.address,
    this.city,
    this.phone,
  });

  final String id;
  final String name;
  final String? address;
  final String? city;
  final String? phone;

  factory RewardClinicSummaryEntity.fromJson(Map<String, dynamic> json) {
    return RewardClinicSummaryEntity(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      address: json['address']?.toString(),
      city: json['city']?.toString(),
      phone: json['phone']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'address': address,
        'city': city,
        'phone': phone,
      };
}

class RewardClinicLinkEntity {
  const RewardClinicLinkEntity({
    required this.id,
    required this.clinicId,
    this.clinic,
  });

  final String id;
  final String clinicId;
  final RewardClinicSummaryEntity? clinic;

  factory RewardClinicLinkEntity.fromJson(Map<String, dynamic> json) {
    final clinicJson = json['clinic'];
    return RewardClinicLinkEntity(
      id: json['id']?.toString() ?? '',
      clinicId: json['clinicId']?.toString() ?? '',
      clinic: clinicJson is Map<String, dynamic>
          ? RewardClinicSummaryEntity.fromJson(clinicJson)
          : clinicJson != null
              ? RewardClinicSummaryEntity.fromJson(
                  Map<String, dynamic>.from(clinicJson),
                )
              : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'clinicId': clinicId,
        'clinic': clinic?.toJson(),
      };
}
