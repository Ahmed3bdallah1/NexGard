import 'pet_option_entity.dart';
import 'pet_range_option_entity.dart';

class PetTypesEntity {
  const PetTypesEntity({
    required this.types,
    required this.genders,
    this.weightRanges = const [],
    this.ageRanges = const [],
  });

  final List<PetOptionEntity> types;
  final List<PetOptionEntity> genders;
  final List<PetRangeOptionEntity> weightRanges;
  final List<PetRangeOptionEntity> ageRanges;

  /// Pet types shown in the add-pet form (excludes "other"/"others").
  List<PetOptionEntity> get selectableTypes => types
      .where((type) => !_matchesOption(type, const {'other', 'others'}))
      .toList();

  /// Genders shown in the add-pet form (excludes "unknown").
  List<PetOptionEntity> get selectableGenders => genders
      .where((gender) => !_matchesOption(gender, const {'unknown'}))
      .toList();

  List<PetRangeOptionEntity> get selectableWeightRanges {
    final ranges = List<PetRangeOptionEntity>.from(weightRanges)
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    return ranges;
  }

  List<PetRangeOptionEntity> get selectableAgeRanges {
    final ranges = List<PetRangeOptionEntity>.from(ageRanges)
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    return ranges;
  }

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
      weightRanges: (json['weightRanges'] as List? ?? [])
          .map(
            (e) =>
                PetRangeOptionEntity.fromJson(Map<String, dynamic>.from(e)),
          )
          .toList(),
      ageRanges: (json['ageRanges'] as List? ?? [])
          .map(
            (e) =>
                PetRangeOptionEntity.fromJson(Map<String, dynamic>.from(e)),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'types': types.map((e) => e.toJson()).toList(),
        'genders': genders.map((e) => e.toJson()).toList(),
        'weightRanges': weightRanges.map((e) => e.toJson()).toList(),
        'ageRanges': ageRanges.map((e) => e.toJson()).toList(),
      };
}
