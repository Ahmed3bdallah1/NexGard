class ConfirmRedeemInput {
  const ConfirmRedeemInput({
    required this.rewardId,
    this.redemptionId,
    this.code,
    this.clinicId,
  });

  final String rewardId;
  final String? redemptionId;
  final String? code;
  final String? clinicId;

  Map<String, dynamic> toBody() {
    final body = <String, dynamic>{};

    final redemption = redemptionId?.trim();
    if (redemption != null && redemption.isNotEmpty) {
      body['redemptionId'] = redemption;
    }

    final redeemCode = code?.trim();
    if (redeemCode != null && redeemCode.isNotEmpty) {
      body['code'] = redeemCode;
    }

    final clinic = clinicId?.trim();
    if (clinic != null && clinic.isNotEmpty) {
      body['clinicId'] = clinic;
    }

    return body;
  }
}
