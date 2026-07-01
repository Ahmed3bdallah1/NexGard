import '../../../../core/utils/media_url.dart';
import 'product_benefit_entity.dart';
import 'product_image_entity.dart';
import 'product_info_entity.dart';

class ProductEntity {
  const ProductEntity({
    required this.id,
    required this.name,
    required this.slug,
    this.shortDescription,
    this.description,
    this.strength,
    this.suitableFor,
    this.packContains,
    this.activeIngredient,
    this.pointValue,
    this.mainImage,
    this.images = const [],
    this.benefits = const [],
    this.productInfo = const [],
  });

  final String id;
  final String name;
  final String slug;
  final String? shortDescription;
  final String? description;
  final String? strength;
  final String? suitableFor;
  final String? packContains;
  final String? activeIngredient;
  final int? pointValue;
  final String? mainImage;
  final List<ProductImageEntity> images;
  final List<ProductBenefitEntity> benefits;
  final List<ProductInfoEntity> productInfo;

  String? get displayImageUrl {
    final raw = mainImage ??
        images.where((image) => image.isPrimary).map((e) => e.imageUrl).firstOrNull ??
        images.firstOrNull?.imageUrl;
    return resolveMediaUrl(raw);
  }

  List<ProductBenefitEntity> get sortedBenefits {
    final items = [...benefits];
    items.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    return items;
  }

  factory ProductEntity.fromJson(Map<String, dynamic> json) {
    return ProductEntity(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      slug: json['slug']?.toString() ?? '',
      shortDescription: json['shortDescription']?.toString(),
      description: json['description']?.toString(),
      strength: json['strength']?.toString(),
      suitableFor: json['suitableFor']?.toString(),
      packContains: json['packContains']?.toString(),
      activeIngredient: json['activeIngredient']?.toString(),
      pointValue: _parseInt(json['pointValue']),
      mainImage: json['mainImage']?.toString(),
      images: (json['images'] as List? ?? [])
          .map((e) => ProductImageEntity.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      benefits: (json['benefits'] as List? ?? [])
          .map((e) => ProductBenefitEntity.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      productInfo: (json['productInfo'] as List? ?? [])
          .map((e) => ProductInfoEntity.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'slug': slug,
        'shortDescription': shortDescription,
        'description': description,
        'strength': strength,
        'suitableFor': suitableFor,
        'packContains': packContains,
        'activeIngredient': activeIngredient,
        'pointValue': pointValue,
        'mainImage': mainImage,
        'images': images.map((e) => e.toJson()).toList(),
        'benefits': benefits.map((e) => e.toJson()).toList(),
        'productInfo': productInfo.map((e) => e.toJson()).toList(),
      };

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }
}
