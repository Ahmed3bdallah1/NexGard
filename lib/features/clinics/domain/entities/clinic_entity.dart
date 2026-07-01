class ClinicEntity {
  const ClinicEntity({
    required this.id,
    required this.name,
    this.address,
    this.city,
    this.country,
    this.location,
    this.latitude,
    this.longitude,
    this.phone,
    this.email,
  });

  final String id;
  final String name;
  final String? address;
  final String? city;
  final String? country;
  final String? location;
  final double? latitude;
  final double? longitude;
  final String? phone;
  final String? email;

  String get displayLabel {
    final cityLabel = city?.trim();
    if (cityLabel != null && cityLabel.isNotEmpty) {
      return '$name ($cityLabel)';
    }
    return name;
  }

  factory ClinicEntity.fromJson(Map<String, dynamic> json) {
    return ClinicEntity(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      address: json['address']?.toString(),
      city: json['city']?.toString(),
      country: json['country']?.toString(),
      location: json['location']?.toString(),
      latitude: _parseDouble(json['latitude']),
      longitude: _parseDouble(json['longitude']),
      phone: json['phone']?.toString(),
      email: json['email']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'address': address,
        'city': city,
        'country': country,
        'location': location,
        'latitude': latitude,
        'longitude': longitude,
        'phone': phone,
        'email': email,
      };

  static double? _parseDouble(dynamic value) {
    if (value == null) return null;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString());
  }
}
