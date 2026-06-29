class AdEntity {
  final int id;
  final String image;
  final String createdAt;
  final String updatedAt;
  final String imageUrl;

  AdEntity({
    required this.id,
    required this.image,
    required this.createdAt,
    required this.updatedAt,
    required this.imageUrl,
  });

  factory AdEntity.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return AdEntity(
        id: 0,
        image: "",
        createdAt: "",
        updatedAt: "",
        imageUrl: "",
      );
    }

    return AdEntity(
      id: json['id'] ?? 0,
      image: json['image'] ?? "",
      createdAt: json['created_at'] ?? "",
      updatedAt: json['updated_at'] ?? "",
      imageUrl: json['image_url'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'image_url': imageUrl,
    };
  }
}
