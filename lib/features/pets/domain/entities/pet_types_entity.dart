import 'pet_option_entity.dart';

class PetTypesEntity {
  const PetTypesEntity({
    required this.types,
    required this.genders,
  });

  final List<PetOptionEntity> types;
  final List<PetOptionEntity> genders;

  factory PetTypesEntity.fromJson(Map<String, dynamic> json) {
    return PetTypesEntity(
      types: (json['types'] as List? ?? [])
          .map((e) => PetOptionEntity.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      genders: (json['genders'] as List? ?? [])
          .map((e) => PetOptionEntity.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'types': types.map((e) => e.toJson()).toList(),
        'genders': genders.map((e) => e.toJson()).toList(),
      };
}
