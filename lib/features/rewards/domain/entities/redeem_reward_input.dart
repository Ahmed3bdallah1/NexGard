class RedeemRewardInput {
  const RedeemRewardInput({
    required this.rewardId,
    this.clinicId,
  });

  final String rewardId;
  final String? clinicId;

  Map<String, dynamic> toBody() {
    final id = clinicId?.trim();
    if (id != null && id.isNotEmpty) {
      return {'clinicId': id};
    }
    return {};
  }
}
