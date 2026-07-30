class HowItWorksSectionEntity {
  const HowItWorksSectionEntity({
    required this.titleKey,
    required this.bodyKey,
  });

  final String titleKey;
  final String bodyKey;

  Map<String, dynamic> toJson() => {
        'titleKey': titleKey,
        'bodyKey': bodyKey,
      };

  factory HowItWorksSectionEntity.fromJson(Map<String, dynamic> json) {
    return HowItWorksSectionEntity(
      titleKey: json['titleKey']?.toString() ?? '',
      bodyKey: json['bodyKey']?.toString() ?? '',
    );
  }
}

const kHowItWorksSections = [
  HowItWorksSectionEntity(
    titleKey: 'hiw_section_account_title',
    bodyKey: 'hiw_section_account_body',
  ),
  HowItWorksSectionEntity(
    titleKey: 'hiw_section_profile_title',
    bodyKey: 'hiw_section_profile_body',
  ),
  HowItWorksSectionEntity(
    titleKey: 'hiw_section_pets_title',
    bodyKey: 'hiw_section_pets_body',
  ),
  HowItWorksSectionEntity(
    titleKey: 'hiw_section_home_title',
    bodyKey: 'hiw_section_home_body',
  ),
  HowItWorksSectionEntity(
    titleKey: 'hiw_section_scan_title',
    bodyKey: 'hiw_section_scan_body',
  ),
  HowItWorksSectionEntity(
    titleKey: 'hiw_section_points_title',
    bodyKey: 'hiw_section_points_body',
  ),
  HowItWorksSectionEntity(
    titleKey: 'hiw_section_rewards_title',
    bodyKey: 'hiw_section_rewards_body',
  ),
  HowItWorksSectionEntity(
    titleKey: 'hiw_section_products_title',
    bodyKey: 'hiw_section_products_body',
  ),
  HowItWorksSectionEntity(
    titleKey: 'hiw_section_more_title',
    bodyKey: 'hiw_section_more_body',
  ),
  HowItWorksSectionEntity(
    titleKey: 'hiw_section_support_title',
    bodyKey: 'hiw_section_support_body',
  ),
];
