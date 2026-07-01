class ProductImageEntity {
  const ProductImageEntity({
    required this.id,
    required this.productId,
    required this.imageUrl,
    required this.sortOrder,
    required this.isPrimary,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String productId;
  final String imageUrl;
  final int sortOrder;
  final bool isPrimary;
  final String? createdAt;
  final String? updatedAt;

  factory ProductImageEntity.fromJson(Map<String, dynamic> json) {
    return ProductImageEntity(
      id: json['id']?.toString() ?? '',
      productId: json['productId']?.toString() ?? '',
      imageUrl: json['imageUrl']?.toString() ?? '',
      sortOrder: _parseInt(json['sortOrder']) ?? 0,
      isPrimary: json['isPrimary'] as bool? ?? false,
      createdAt: json['createdAt']?.toString(),
      updatedAt: json['updatedAt']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'productId': productId,
        'imageUrl': imageUrl,
        'sortOrder': sortOrder,
        'isPrimary': isPrimary,
        if (createdAt != null) 'createdAt': createdAt,
        if (updatedAt != null) 'updatedAt': updatedAt,
      };

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }
}
