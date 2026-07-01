import '../../../../core/utils/media_url.dart';

class ScanProductSummaryEntity {
  const ScanProductSummaryEntity({
    required this.id,
    required this.name,
    this.slug,
    this.shortDescription,
    this.description,
    this.mainImage,
    this.pointValue,
  });

  final String id;
  final String name;
  final String? slug;
  final String? shortDescription;
  final String? description;
  final String? mainImage;
  final int? pointValue;

  String? get displayImageUrl => resolveMediaUrl(mainImage);

  factory ScanProductSummaryEntity.fromJson(Map<String, dynamic> json) {
    return ScanProductSummaryEntity(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      slug: json['slug']?.toString(),
      shortDescription: json['shortDescription']?.toString(),
      description: json['description']?.toString(),
      mainImage: json['mainImage']?.toString(),
      pointValue: _parseInt(json['pointValue']),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'slug': slug,
        'shortDescription': shortDescription,
        'description': description,
        'mainImage': mainImage,
        'pointValue': pointValue,
      };

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }
}
