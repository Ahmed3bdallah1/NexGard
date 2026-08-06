import '../../../../core/utils/media_url.dart';
import 'pet_range_option_entity.dart';

class PetEntity {
  const PetEntity({
    required this.id,
    required this.name,
    required this.type,
    this.breed,
    this.age,
    this.weight,
    this.ageRange,
    this.weightRange,
    this.gender,
    this.vetName,
    this.imageUrl,
  });

  final String id;
  final String name;
  final String type;
  final String? breed;
  final int? age;
  final double? weight;
  final PetRangeOptionEntity? ageRange;
  final PetRangeOptionEntity? weightRange;
  final String? gender;
  final String? vetName;
  final String? imageUrl;

  String? get displayImageUrl => resolveMediaUrl(imageUrl);

  String get displayTypeLabel {
    if (type.isEmpty) return '';
    final lower = type.toLowerCase();
    if (lower.isEmpty) return type;
    return lower[0].toUpperCase() + lower.substring(1);
  }

  String? get displayBreed => breed?.trim().isEmpty == true ? null : breed;

  String? displayAgeLabel({
    required String yearsLabel,
    required bool isArabic,
  }) {
    final rangeLabel = ageRange?.displayLabel(isArabic: isArabic).trim();
    if (rangeLabel != null && rangeLabel.isNotEmpty) return rangeLabel;
    if (age == null) return null;
    return '$age $yearsLabel';
  }

  String? displayWeightLabel({required bool isArabic}) {
    final rangeLabel = weightRange?.displayLabel(isArabic: isArabic).trim();
    if (rangeLabel != null && rangeLabel.isNotEmpty) return rangeLabel;
    if (weight == null) return null;
    final value = weight == weight!.roundToDouble()
        ? weight!.toInt().toString()
        : weight.toString();
    return '$value kg';
  }

  String? displayWeightKgLabel({required bool isArabic}) {
    final rangeLabel = weightRange?.displayLabel(isArabic: isArabic).trim();
    if (rangeLabel != null && rangeLabel.isNotEmpty) return rangeLabel;
    if (weight == null) return null;
    final value = weight == weight!.roundToDouble()
        ? weight!.toInt().toString()
        : weight.toString();
    return '$value Kg';
  }

  String? displayGenderLabel(String maleLabel, String femaleLabel) {
    if (gender == null || gender!.trim().isEmpty) return null;
    final lower = gender!.trim().toLowerCase();
    if (lower == 'male') return maleLabel;
    if (lower == 'female') return femaleLabel;
    final g = gender!.trim();
    if (g.isEmpty) return null;
    return g[0].toUpperCase() + g.substring(1);
  }

  factory PetEntity.fromJson(Map<String, dynamic> json) {
    return PetEntity(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      type: json['type']?.toString() ?? '',
      breed: json['breed']?.toString(),
      age: _parseInt(json['age']),
      weight: _parseDouble(json['weight']),
      ageRange: _parseRange(json['ageRange']),
      weightRange: _parseRange(json['weightRange']),
      gender: json['gender']?.toString(),
      vetName: json['vetName']?.toString(),
      imageUrl: json['photo']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'type': type,
        'breed': breed,
        'age': age,
        'weight': weight,
        'ageRange': ageRange?.toJson(),
        'weightRange': weightRange?.toJson(),
        'gender': gender,
        'vetName': vetName,
        'photo': imageUrl,
      };

  static PetRangeOptionEntity? _parseRange(dynamic value) {
    if (value is Map) {
      return PetRangeOptionEntity.fromJson(Map<String, dynamic>.from(value));
    }
    return null;
  }

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }

  static double? _parseDouble(dynamic value) {
    if (value == null) return null;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString());
  }
}
