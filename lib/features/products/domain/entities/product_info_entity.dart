class ProductInfoEntity {
  const ProductInfoEntity({
    required this.id,
    required this.productId,
    required this.infoKey,
    required this.infoValue,
    required this.sortOrder,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String productId;
  final String infoKey;
  final String infoValue;
  final int sortOrder;
  final String? createdAt;
  final String? updatedAt;

  factory ProductInfoEntity.fromJson(Map<String, dynamic> json) {
    return ProductInfoEntity(
      id: json['id']?.toString() ?? '',
      productId: json['productId']?.toString() ?? '',
      infoKey: json['infoKey']?.toString() ?? '',
      infoValue: json['infoValue']?.toString() ?? '',
      sortOrder: _parseInt(json['sortOrder']) ?? 0,
      createdAt: json['createdAt']?.toString(),
      updatedAt: json['updatedAt']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'productId': productId,
        'infoKey': infoKey,
        'infoValue': infoValue,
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
