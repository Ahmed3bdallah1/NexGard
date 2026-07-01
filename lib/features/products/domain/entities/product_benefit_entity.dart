class ProductBenefitEntity {
  const ProductBenefitEntity({
    required this.id,
    required this.productId,
    required this.title,
    required this.description,
    required this.sortOrder,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String productId;
  final String title;
  final String description;
  final int sortOrder;
  final String? createdAt;
  final String? updatedAt;

  factory ProductBenefitEntity.fromJson(Map<String, dynamic> json) {
    return ProductBenefitEntity(
      id: json['id']?.toString() ?? '',
      productId: json['productId']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      sortOrder: _parseInt(json['sortOrder']) ?? 0,
      createdAt: json['createdAt']?.toString(),
      updatedAt: json['updatedAt']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'productId': productId,
        'title': title,
        'description': description,
        'sortOrder': sortOrder,
        if (createdAt != null) 'createdAt': createdAt,
        if (updatedAt != null) 'updatedAt': updatedAt,
      };

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }
}
