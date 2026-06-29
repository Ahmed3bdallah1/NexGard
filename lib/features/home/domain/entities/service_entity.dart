class ServiceEntity {
  final int id;
  final String type;
  final bool isActive;
  final int sortOrder;
  final String name;
  final String description;
  final String? createdAt;
  final String? updatedAt;

  const ServiceEntity({
    required this.id,
    required this.type,
    required this.isActive,
    required this.sortOrder,
    required this.name,
    required this.description,
    this.createdAt,
    this.updatedAt,
  });

  factory ServiceEntity.fromJson(Map<String, dynamic> json) {
    return ServiceEntity(
      id: json['id'] is int ? json['id'] as int : int.parse('${json['id']}'),
      type: json['type']?.toString() ?? '',
      isActive: json['isActive'] as bool? ?? true,
      sortOrder: json['sortOrder'] is int
          ? json['sortOrder'] as int
          : int.tryParse('${json['sortOrder']}') ?? 0,
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      createdAt: json['createdAt']?.toString(),
      updatedAt: json['updatedAt']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type,
        'isActive': isActive,
        'sortOrder': sortOrder,
        'name': name,
        'description': description,
        if (createdAt != null) 'createdAt': createdAt,
        if (updatedAt != null) 'updatedAt': updatedAt,
      };
}
