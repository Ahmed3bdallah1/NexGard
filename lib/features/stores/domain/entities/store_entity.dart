class StoreEntity {
  const StoreEntity({
    required this.id,
    required this.name,
    this.address,
    this.city,
    this.location,
    this.phone,
    this.email,
    this.clinicId,
  });

  final String id;
  final String name;
  final String? address;
  final String? city;
  final String? location;
  final String? phone;
  final String? email;
  final String? clinicId;

  String get displayLabel {
    final cityLabel = city?.trim();
    if (cityLabel != null && cityLabel.isNotEmpty) {
      return '$name ($cityLabel)';
    }
    return name;
  }

  factory StoreEntity.fromJson(Map<String, dynamic> json) {
    return StoreEntity(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      address: json['address']?.toString(),
      city: json['city']?.toString(),
      location: json['location']?.toString(),
      phone: json['phone']?.toString(),
      email: json['email']?.toString(),
      clinicId: json['clinicId']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'address': address,
        'city': city,
        'location': location,
        'phone': phone,
        'email': email,
        'clinicId': clinicId,
      };
}
