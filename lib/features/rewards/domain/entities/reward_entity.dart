import '../../../../core/utils/media_url.dart';
import 'reward_clinic_entity.dart';

class RewardEntity {
  const RewardEntity({
    required this.id,
    required this.title,
    this.description,
    this.image,
    required this.requiredPoints,
    this.termsAndConditions,
    this.startsAt,
    this.endsAt,
    required this.status,
    this.rewardClinics = const [],
  });

  final String id;
  final String title;
  final String? description;
  final String? image;
  final int requiredPoints;
  final String? termsAndConditions;
  final String? startsAt;
  final String? endsAt;
  final String status;
  final List<RewardClinicLinkEntity> rewardClinics;

  String? get displayImageUrl => resolveMediaUrl(image);

  String? get primaryClinicName {
    if (rewardClinics.isEmpty) return null;
    return rewardClinics.first.clinic?.name;
  }

  bool isLockedForPoints(int availablePoints) =>
      availablePoints < requiredPoints;

  bool get requiresClinic => rewardClinics.isNotEmpty;

  List<String> get termsLines {
    final raw = termsAndConditions?.trim();
    if (raw == null || raw.isEmpty) return [];

    return raw
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .map((line) {
          if (line.startsWith('- ')) return line.substring(2).trim();
          if (line.startsWith('• ')) return line.substring(2).trim();
          return line;
        })
        .toList();
  }

  factory RewardEntity.fromJson(Map<String, dynamic> json) {
    return RewardEntity(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString(),
      image: json['image']?.toString(),
      requiredPoints: _parseInt(json['requiredPoints']) ?? 0,
      termsAndConditions: json['termsAndConditions']?.toString(),
      startsAt: json['startsAt']?.toString(),
      endsAt: json['endsAt']?.toString(),
      status: json['status']?.toString() ?? '',
      rewardClinics: (json['rewardClinics'] as List? ?? [])
          .map(
            (e) => RewardClinicLinkEntity.fromJson(
              Map<String, dynamic>.from(e),
            ),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'image': image,
        'requiredPoints': requiredPoints,
        'termsAndConditions': termsAndConditions,
        'startsAt': startsAt,
        'endsAt': endsAt,
        'status': status,
        'rewardClinics': rewardClinics.map((e) => e.toJson()).toList(),
      };

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }
}
