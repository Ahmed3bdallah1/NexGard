import 'pet_option_entity.dart';

class PetTypesEntity {
  const PetTypesEntity({
    required this.types,
    required this.genders,
  });

  final List<PetOptionEntity> types;
  final List<PetOptionEntity> genders;

  /// Pet types shown in the add-pet form (excludes "other"/"others").
  List<PetOptionEntity> get selectableTypes => types
      .where((type) => !_matchesOption(type, const {'other', 'others'}))
      .toList();

  /// Genders shown in the add-pet form (excludes "unknown").
  List<PetOptionEntity> get selectableGenders =>
      genders.where((gender) => !_matchesOption(gender, const {'unknown'})).toList();

  static bool _matchesOption(PetOptionEntity option, Set<String> excluded) {
    final value = option.value.toLowerCase().trim();
    final label = option.label.toLowerCase().trim();
    return excluded.contains(value) || excluded.contains(label);
  }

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
